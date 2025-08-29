using System;
using System.Collections;
using System.Collections.Generic;
using ShineEngine;


///<summary>
///技能是角色拥有的东西，因为角色有技能，玩家或者ai才能操作角色释放技能
///</summary>
public class SkillObj
{
    // 技能所有者

    ///<summary>
    ///技能的模板，创建于skillModel，但运行中还是会允许改变
    ///</summary>
    public SkillModel model;

    //buff外来属性对技能属性的影响 这是动态属性，所以放到obj里(一个技能可能受多个buff影响)
    public Dictionary<int, List<int>> buffProp;

    /// <summary>
    /// 影响技能buffID
    /// </summary>
    public SList<int> changeSkillBuffIDList;

    // 技能属性包
    public AttributePackage curPkg;

    ///<summary>
    ///技能等级
    ///</summary>
    public int level;

    // 技能冷却时间
    public double cooldown;

    // 初始冷却时间
    public double initCooldownTime;
    
    // 初始等待时间
    public double initWaitTime;
    
    // 当前等待时间
    public double waitTime;

    public SkillObj(SkillModel model, int level = 1)
    {
        this.model = model;
        this.level = level;
        cooldown = 0;
        buffProp = new Dictionary<int, List<int>>();
        curPkg = model.baseProp;
        changeSkillBuffIDList = new SList<int>();
        initWaitTime = 1;
        waitTime = 0;
    }

    /// <summary>
    /// 添加技能 Buff (这些Buff会影响技能效果)
    /// </summary>
    /// <param name="buffId"></param>
    public void AddSkillBuffData(int buffId)
    {
        GBuffModelConfig cfg = GBuffModelConfig.getG(buffId);
        if (cfg == null)
        {
            Ctrl.errorLog("找不到 GBuffModelConfig 配置 key:" + buffId);
            return;
        }

        if (cfg.scriptsName == "changeSkill" && cfg.pointParam.Length > 1)
        {
            if (cfg.pointParam[0] == "all" || cfg.pointParam[0] == "fire" || cfg.pointParam[0] == "physics" ||
                cfg.pointParam[0] == "ice" || cfg.pointParam[0] == "poison") // 全伤害
            {
                changeSkillBuffIDList.add(buffId);
            }
            else
            {
                if (!buffProp.ContainsKey(buffId))
                {
                    buffProp[buffId] = new List<int>();
                }

                var addRecordList = buffProp[buffId];
                for (int i = 0; i < cfg.pointParam.Length; i += 2)
                {
                    float val = float.Parse(cfg.pointParam[i + 1]);

                    int tag = AttributeChangePackage.getAttributeType(cfg.pointParam[i]);
                    if (tag == GAttributeType.Cost)
                    {
                        addRecordList.Add(curPkg.addAttribute(GAttributeType.CostUp, val));
                    }
                    else if (tag == GAttributeType.Cd)
                    {
                        addRecordList.Add(curPkg.addAttribute(GAttributeType.CdUp, val));
                    }
                    else
                    {
                        addRecordList.Add(curPkg.addAttribute(tag, val));
                    }
                }

                UpdateSkillPkg();
            }
        }
    }

    /// <summary>
    /// 更新技能属性包
    /// </summary>
    public void UpdateSkillPkg()
    {
        if (curPkg == null) return;

        setInitCoolDownTime();
        model.cost.mp = (int)curPkg[GAttributeType.Cost];
    }

    /// <summary>
    /// 通过标签修改技能伤害,在buff修改技能后执行
    /// </summary>
    public void ChangeDamageBySkillLable()
    {
    }

    /// <summary>
    /// 移除影响技能的一个Buff
    /// </summary>
    /// <param name="buffid"></param>
    public void RemoveSkillBuffData(int buffid)
    {
        if (buffProp.ContainsKey(buffid))
        {
            var addRecordList = buffProp[buffid];
            var len = addRecordList.Count;
            for (int i = 0; i < len; i++)
            {
                curPkg.removeAttribute(addRecordList[i]);
            }

            buffProp.Remove(buffid);
            UpdateSkillPkg();
            changeSkillBuffIDList.removeObj(buffid);
        }
    }
    

    /// <summary>
    /// 设置技能冷却时间
    /// </summary>
    /// <param name="coolDownTime"></param>
    public void setCoolDownTime(double coolDownTime)
    {
        cooldown = coolDownTime;
    }
    
    /// <summary>
    /// 设置技能等待时间
    /// </summary>
    /// <param name="coolDownTime"></param>
    public void setWaitTime(double waitTime)
    {
        this.waitTime = waitTime;
    }

    /// <summary>
    /// 设置技能冷却时间
    /// </summary>
    public void setInitCoolDownTime()
    {
        initCooldownTime = curPkg[GAttributeType.Cd];
    }
}


///<summary>
///策划填表的技能
///</summary>
public struct SkillModel
{
    ///<summary>
    ///技能使用的条件，这个游戏中只有资源需求，比如hp、ammo之类的
    ///</summary>
    public SkillConstion condition;

    ///<summary>
    ///技能的消耗，成功之后会扣除这些资源
    ///</summary>
    public SkillCastResouce cost;

    ///<summary>
    ///技能的效果，必然是一个timeline
    ///</summary>
    public TimelineModel effect;

    //技能本身的属性
    public AttributePackage baseProp;

    public float coolTime;

    public int isPassive;

    //技能目标
    public int target;
    
    public GBattleSkillConfig skillConfig;
    
    public GBattleTargetConfig targetConfig;
    
    public GBattleTimeLineConfig timeLineConfig;
}