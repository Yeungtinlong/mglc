/// <summary>
/// 炮台技能
/// </summary>
public partial class BaseUnit
{
    // 炮台技能帧更新
    public void turretSkillUpdate(float delay)
    {
        turretKbjqrSkillData(delay);
    }
    
    /// <summary>
    /// 恐怖机器人
    /// </summary>
    /// <param name="delay"></param>
    public void turretKbjqrSkillData(float delay)
    {
        if (kbjqrUnitData != null)
        {
            // 分裂技能
            if (kbjqrUnitData.flSkillObj != null)
            {
                kbjqrUnitData.flSkillObj?.emiter?.update(delay);
            }
            
            // 狂暴技能
            if (kbjqrUnitData.kbSkillObj != null)
            {
                kbjqrUnitData.kbSkillObj?.emiter?.update(delay);
            }    
        }
    }
}