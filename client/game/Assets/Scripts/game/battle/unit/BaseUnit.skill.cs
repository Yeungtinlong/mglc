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
        skillObj.emiter = EmiterManager.createEmiter(skillConfig.emiter);
        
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
                skillObj.cooldown = skillObj.cooldown;

                skillCast(skillObj);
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
        }
    }
}