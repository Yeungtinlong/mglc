using System.Collections.Generic;
using ShineEngine;

/// <summary>
/// 技能
/// </summary>
public partial class BaseUnit
{
    // 技能
    public List<UnitSkillObj> skillObjList = new List<UnitSkillObj>();
    
    /// <summary>
    /// 学习技能
    /// </summary>
    /// <param name="param"></param>
    public void learnHeroSkill(SkillLearnParam param)
    {
        var skillId = param.skillId;
        GBattleSkillConfig skillConfig = GBattleSkillConfig.getG(skillId);
        if (skillConfig == null)
        {
            Ctrl.errorLog("找不到 GBattleSkillConfig 配置 key:" + skillId);
            return;
        }

        var skillObj = new UnitSkillObj();
        skillObj.skillConfig = skillConfig;
        skillObj.cooldown = skillConfig.coolTime;
        if (skillConfig.emiter > 0)
        {
            skillObj.emiter = EmiterManager.createEmiter(skillConfig.emiter);
            skillObj.emiter.unit = this;
            skillObj.emiter.firePos = param.firePosArr[0];
        }
        
        // 技能类型
        if (skillConfig.skillDescribe.Equals("pugong"))
        {
            skillObj.skillType = EnumBattleSkillType.pg;
        }
        else if (skillConfig.skillDescribe.Equals("beidong"))
        {
            skillObj.skillType = EnumBattleSkillType.bd;
        }
        else if (skillConfig.skillDescribe.Equals("dazhao"))
        {
            skillObj.skillType = EnumBattleSkillType.dz;
        }
        
        skillObjList.Add(skillObj);
    }

    /// <summary>
    /// 技能帧更新
    /// </summary>
    /// <param name="delay"></param>
    public void skillUpdate(float delay)
    {
        var timePass = delay;
        //技能冷却时间
        foreach (var skillObj in skillObjList)
        {
            if (skillObj.cooldown > 0)
            {
                skillObj.cooldown -= timePass;
            }
            if (skillObj.cooldown <= 0)
            {
                skillObj.cooldown = skillObj.skillConfig.coolTime;

                skillCast(skillObj);
            }

            if (skillObj.emiter != null)
            {
                skillObj.emiter.update(timePass);
            }
        }
    }
    
    /// <summary>
    /// 技能释放
    /// </summary>
    /// <param name="skillObj"></param>
    public void skillCast(UnitSkillObj skillObj)
    { 
        if (skillObj.emiter != null)
        {
            skillObj.emiter.resetData();
            
            // 创建怪物对象
            DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
            {
                type = Battle2SceneType.playUnitSkillAni,
                serialId = unitSerialId,
                skillType = skillObj.skillType,
            });
        }
    }
}