using System.Collections.Generic;
using DesingerTables;
using ShineEngine;


/// <summary>
/// 技能释放
/// </summary>
public partial class ChaState
{
    // 可释放的技能
    private readonly List<SkillObj> _canSkillList = new List<SkillObj>();

    /// <summary>
    /// 手动释放的技能
    /// </summary>
    public SkillObj manualSkillObj = null;

    /// <summary>
    /// 学习技能
    /// </summary>
    /// <param name="skillId">技能Id</param>
    public void learnSkill(int skillId, int skillIndex)
    {
        GBattleSkillConfig skillConfig = GBattleSkillConfig.getG(skillId);
        if (skillConfig == null)
        {
            Ctrl.errorLog("找不到 GBattleSkillConfig 配置 key:" + skillId);
        }

        if (skillConfig == null) return;

        // 技能buff
        if (skillConfig.buffId.Length != 0)
        {
            for (int i = 0; i < skillConfig.buffId.Length; ++i)
            {
                if (skillConfig.buffId[i] > 0)
                {
                    GBuffModelConfig buffConfig = GBuffModelConfig.getG(skillConfig.buffId[i]);
                    if (buffConfig == null)
                    {
                        Ctrl.errorLog("找不到 GBuffModelConfig 配置 key:" + skillConfig.buffId[i]);
                        continue;
                    }

                    AddBuffInfo buff = new AddBuffInfo(new BuffModel(buffConfig), null, this, 1);
                    buff.durationSetTo = true;
                    addBuff(buff);
                }
            }
        }

        SkillModel mode = new SkillModel();
        mode.skillConfig = skillConfig;
        mode.targetConfig = GBattleTargetConfig.getG(skillConfig.targetType);
        mode.timeLineConfig = GBattleTimeLineConfig.getG(skillConfig.timeLineId);

        // 英雄等级
        float mpRate = 1F;

        // 技能消耗
        if (skillConfig.manaCost != null && skillConfig.manaCost.Length == 2)
        {
            int mp = (int) (skillConfig.manaCost[0] * mpRate);
            mode.cost = new SkillCastResouce(skillConfig.manaCost[1], mp);
        }
        else if (skillConfig.manaCost != null && skillConfig.manaCost.Length == 1)
        {
            int mp = (int) (skillConfig.manaCost[0] * mpRate);
            mode.cost = new SkillCastResouce(0, mp);
        }
        else
        {
            mode.cost = new SkillCastResouce(0, 0);
        }

        // 技能释放条件
        GBattleConditionConfig conditionConfig = null;
        if (skillConfig.conditionIdArr.Length > 0 && skillConfig.conditionIdArr[0] > 0)
        {
            conditionConfig = GBattleConditionConfig.getG(skillConfig.conditionIdArr[0]);
            if (conditionConfig == null)
            {
                Ctrl.errorLog("找不到 GBattleConditionConfig 配置 key:" + skillConfig.conditionIdArr[0]);
            }
        }

        if (conditionConfig != null)
        {
            if (conditionConfig.type == 1 || conditionConfig.type == 5)
            {
                mode.condition = new SkillConstion(conditionConfig.type, conditionConfig.param[0], 0, 0, 0);
            }
            else
            {
                mode.condition = new SkillConstion(conditionConfig.type, 0, (int) conditionConfig.param[0],
                    conditionConfig.param[1], conditionConfig.param[2]);
            }
        }
        else
        {
            mode.condition = SkillConstion.Zero();
        }

        mode.coolTime = skillConfig.coolTime;

        //初始化技能本身基本属性
        if (mode.baseProp == null) mode.baseProp = new AttributePackage();
        mode.baseProp.addAttribute(GAttributeType.Cd, skillConfig.coolTime);
        mode.baseProp.addAttribute(GAttributeType.Cost, mode.cost.mp);
        mode.baseProp.addAttribute(GAttributeType.Level, skillConfig.level);

        // 技能时间线
        if (skillConfig.timeLineId > 0)
        {
            var timelineCfg = GBattleTimeLineConfig.getG(skillConfig.timeLineId);
            if (timelineCfg == null)
            {
                Ctrl.errorLog("找不到 GBattleTimeLineConfig 配置 key:" + skillConfig.timeLineId);
            }
            else
            {
                for (var i = 0; i < timelineCfg.pointArr.Length; i++)
                {
                    var pointCfg = GBattleTimeLinePointConfig.getG(timelineCfg.pointArr[i]);
                    if (pointCfg == null)
                    {
                        Ctrl.errorLog("找不到 GBattleTimeLinePointConfig 配置 key:" + timelineCfg.pointArr[i]);
                    }
                }
            }

            mode.effect = TimelineTables.data[skillConfig.timeLineId];
        }

        SkillObj skObj = new SkillObj(mode, skillConfig.level);
        skObj.UpdateSkillPkg();
        skills.Add(skObj);

        //战斗播放器事件
        onSkillBattlePlayerEvent(skObj, (int) -(skObj.initCooldownTime * 1000), (int) (skObj.initCooldownTime * 1000));
    }

    /// <summary>
    /// 设置技能冷却时间
    /// </summary>
    public void setSkillObjCoolDownTime()
    {
        int i = 0;
        for (; i < skills.Count; i++)
        {
            skills[i].setCoolDownTime(skills[i].model.skillConfig.initialCd);
            //战斗播放器事件
            onSkillBattlePlayerEvent(skills[i], (int) (timePiece * 1000),
                (int) (skills[i].model.skillConfig.initialCd * 1000));
        }
    }

    /// <summary>
    /// 添加技能释放对象
    /// </summary>
    /// <param name="skillId"></param>
    /// <param name="skillType"></param>
    public void addSkillCastData(SkillObj skillObj)
    {
        _canSkillList.Add(skillObj);
        _canSkillList.Sort((o1, o2) => o1.model.skillConfig.priority - o2.model.skillConfig.priority);
    }

    /// <summary>
    /// 获取一个可释放的技能
    /// </summary>
    /// <param name="time">下次普攻时间</param>
    /// <returns></returns>
    public SkillObj getSkillCastData()
    {
        SkillObj skillObj = null;

        //如果是沉默状态无法释放技能
        if (dynamicData.controlState.silence != 0)
        {
            return null;
        }

        if (simpleAI.dynamicData.atkLeftTime > 0)
        {
            return null;
        }

        if (manualSkillObj != null && checkSkillCastConstion(manualSkillObj))
            return manualSkillObj;

        int i = 0;
        int len = _canSkillList.Count;
        for (; i < len; i++)
        {
            var tempSkillObj = _canSkillList[i];
            if (tempSkillObj == null)
            {
                Ctrl.errorLog("找不到 GBattleSkillConfig 配置 key: _afterNormalAtkSkillList[i].config");
            }

            if (tempSkillObj == null) continue;

            if (tempSkillObj.model.skillConfig.castType != EnumBattleSkillType.auto) continue;

            GBattleTimeLineConfig timeLineConfig = tempSkillObj.model.timeLineConfig;
            if (timeLineConfig == null)
            {
                Ctrl.errorLog("找不到 GBattleTimeLineConfig 配置 key:skillObj.model.timeLineConfig");
            }

            if (timeLineConfig == null) continue;

            if (checkSkillCastConstion(tempSkillObj))
            {
                skillObj = tempSkillObj;
                break;
            }
        }

        return skillObj;
    }

    /// <summary>
    /// 检查技能释放条件
    /// </summary>
    /// <returns></returns>
    public bool checkSkillCastConstion(SkillObj tempSkillObj)
    {
        if (tempSkillObj.waitTime > 0)
        {
            return false;
        }

        // 检查法力及释放条件是否满足
        bool mpFlag = false;
        bool conditionFlag = false;
        // 法力
        mpFlag = property.resourece.MPEnough(tempSkillObj.model.cost);
        // 技能条件
        conditionFlag = property.resourece.EnoughConstion(tempSkillObj.model.condition,
            property.resourece, property.pkg[GAttributeType.Hp],
            property.pkg[GAttributeType.Hp], sceneVariants().randomFloat());

        if (mpFlag && conditionFlag)
        {
            return true;
        }

        return false;
    }

    /// <summary>
    /// 释放技能(不需要判断技能条件是否满足，在获取可释放技能id的时候已经判断过了)
    /// </summary>
    /// <param name="dynamicSkillData"></param>
    public void castSkill(SkillObj skillObj)
    {
        if (skillObj != null)
        {
            _canSkillList.Remove(skillObj);
        }

        // 重置技能冷却时间
        skillObj.setCoolDownTime(skillObj.initCooldownTime);
        // 重置攻击剩余时间
        GBattleTimeLineConfig timeLineConfig = skillObj.model.timeLineConfig;
        simpleAI.setAtkLeftTime(timeLineConfig.duration);

        var targetList = simpleAI.getTargetList(skillObj);
        int i = 0;
        int len = targetList.Count;
        int b = 0;
        int bLen = buffs.Count;
        int queueIndex = 0; // 当前技能产生的tianmeline的队列索引
        for (; i < len; i++)
        {
            var targetObj = targetList[i];
            if (!BattleUtils.isTargetValid(targetObj))
                continue;
            // 计算距离
            double distance = BattleUtils.getDistance(this, targetObj);
            if (distance > skillObj.model.skillConfig.skillDistance) //不在范围内
            {
                continue;
            }

            TimelineObj timeline = new TimelineObj(skillObj.model.effect, this, targetObj, skillObj, queueIndex);
            BattleUtils.unpdateTimeLineModeBulletTime(timeline);

            for (b = 0; b < bLen; b++)
            {
                if (buffs[b].model.onCast != null)
                {
                    timeline = buffs[b].model.onCast(buffs[b], skillObj, timeline);
                }
            }

            if (timeline != null)
            {
                sceneVariants().CreateTimeline(timeline);
            }

            queueIndex++;
        }

        ModResource(skillObj.model.cost, -1);
        if (skillObj.model.skillConfig.id == 121)
        {
            Ctrl.log("释放技能2：" + skillObj.model.skillConfig.id);
        }

        //战斗播放器事件
        onSkillBattlePlayerEvent(skillObj, (int) (timePiece * 1000), (int) (skillObj.initCooldownTime * 1000), 1);

        // 手动释放技能
        if (manualSkillObj != null && skillObj.model.skillConfig.id == manualSkillObj.model.skillConfig.id)
        {
            manualSkillObj = null;
        }

        addBackPointLog(skillObj);
    }


    /// <summary>
    /// 技能是否在队列中
    /// </summary>
    /// <param name="skillId"></param>
    /// <returns></returns>
    public bool isInQueue(int skillId)
    {
        bool result = false;

        int i = 0;
        for (; i < _canSkillList.Count; i++)
        {
            if (_canSkillList[i].model.skillConfig.id == skillId)
            {
                result = true;
                break;
            }
        }

        return result;
    }

    /// <summary>
    /// 设置手动释放技能
    /// </summary>
    public int castManualSkillObj(int skillId)
    {
        int i = 0;
        int len = _canSkillList.Count;
        for (; i < len; i++)
        {
            if (skillId == _canSkillList[i].model.skillConfig.id)
            {
                manualSkillObj = _canSkillList[i];
                return 1;
            }
        }

        return -1;
    }

    /// <summary>
    /// 设置主角技能自动释放
    /// </summary>
    public void setMainHeroSkillAutoCast()
    {
        if (unitType == EnumBattleUnitType.mainHero && manualSkillObj == null && dynamicData.autoCast &&
            _canSkillList.Count > 0)
        {
            var tmpList = new List<SkillObj>();
            foreach (var tmpSkillObj in _canSkillList)
            {
                if (tmpSkillObj.model.skillConfig.castType == EnumBattleSkillType.manual)
                {
                    tmpList.Add(tmpSkillObj);
                }
            }

            if (tmpList.Count > 0)
            {
                int index = MathUtils.randomRange2(1, tmpList.Count) - 1;
                manualSkillObj = tmpList[index];
            }
        }
    }

    public void addBackPointLog(SkillObj skillObj)
    {
#if UNITY_EDITOR
        if (DamageManager.isDebug)
        {
            string sb = string.Format(
                "战斗日志: 释放技能  阵营：<color=#00ff00>{0}</color> 单位id:<color=#ff0000>{1}</color>   站位id:<color=#00ff00>{2}</color> 技能id：<color=#ffff00>{3}</color>\n",
                npcType, $"{unitId}", $"{posStationIndex}", $"{skillObj.model.skillConfig.id}");
            Ctrl.log(sb);
        }

#endif
    }
}