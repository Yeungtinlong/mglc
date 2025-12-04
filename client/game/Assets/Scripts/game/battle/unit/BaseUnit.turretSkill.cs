/// <summary>
/// 炮台技能
/// </summary>
public partial class BaseUnit
{
    // 炮台技能帧更新
    public void turretSkillUpdate(float delay)
    {
        // 恐怖机器人
        turretKbjqrSkillData(delay);
        
        // 宝箱鬼
        turretBxgSkillData(delay);
        
        // 鬼蛛巢穴
        turretGzcxSkillData(delay);
        
        // 笔仙(思密达修士)
        turretBxSkillData(delay);
    }
    
    /// <summary>
    /// 恐怖机器人
    /// </summary>
    /// <param name="delay"></param>
    public void turretKbjqrSkillData(float delay)
    {
        if (kbjqrUnitData != null)
        {
            // 分裂
            if (kbjqrUnitData.flSkillObjList != null)
            {
                foreach (var tmpSkillObj in kbjqrUnitData.flSkillObjList)
                {
                    tmpSkillObj.emiter.update(delay);
                }
            }
            
            // 狂暴
            if (kbjqrUnitData.kbSkillObjList != null)
            {
                foreach (var tmpSkillObj in kbjqrUnitData.kbSkillObjList)
                {
                    tmpSkillObj.emiter?.update(delay);
                }
            }    
        }
    }

    /// <summary>
    /// 宝箱鬼
    /// </summary>
    /// <param name="delay"></param>
    public void turretBxgSkillData(float delay)
    {
        if (bxgUnitData != null)
        {
            bxgUnitData.update(delay);
            
            // 恶鬼突袭
            if (bxgUnitData.egtxSkillObj != null)
            {
                bxgUnitData.egtxSkillObj.emiter?.update(delay);
            }
            
            // 恶鬼突袭子弹命中后的持续伤害
            if (bxgUnitData.egtxEmiterList != null)
            {
                foreach (var tmpEmiter in bxgUnitData.egtxEmiterList)
                {
                    tmpEmiter?.update(delay);
                }    
            }
            
            // 口水有毒
            foreach (var skillObjData in bxgUnitData.ksydSkillObjList)
            {
                if (skillObjData.isValid)
                {
                    skillObjData.skillObj.emiter?.update(delay);    
                }
            }
        }
    }
    
    /// <summary>
    /// 鬼蛛巢穴
    /// </summary>
    /// <param name="delay"></param>
    public void turretGzcxSkillData(float delay)
    {
        if (gzcxUnitData != null)
        {
            foreach (var skillObj in gzcxUnitData.skillObjList)
            {
                skillObj.emiter?.update(delay);
            }
            
            foreach (var skillObj in gzcxUnitData.bdSkillObjList)
            {
                skillObj.emiter?.update(delay);
            }
            
            // 成群结队
            if (gzcxUnitData.cqjdSkillObj != null)
            {
                gzcxUnitData.cqjdSkillObj.emiter?.update(delay);
            }
        }
    }
    
    /// <summary>
    /// 笔仙(思密达修士)
    /// </summary>
    /// <param name="delay"></param>
    public void turretBxSkillData(float delay)
    {
        if (bxUnitData != null)
        {
            bxUnitData.update(delay);
            
            // 头颅再生
            if (bxUnitData.tlzsSkillObj != null)
            {
                bxUnitData.tlzsSkillObj.emiter?.update(delay);
            }
        }
    }
}