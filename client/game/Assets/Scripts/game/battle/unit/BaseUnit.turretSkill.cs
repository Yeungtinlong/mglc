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
            
            // 口水有毒
            if (bxgUnitData.ksydSkillObj != null)
            {
                bxgUnitData.ksydSkillObj.emiter?.update(delay);
            }
        }
    }
}