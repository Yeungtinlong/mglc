/// <summary>
/// 恐怖机器人子弹
/// </summary>
public class TurretKbjqrEmitItemData : EmitItemData
{
    public override void handleArriveTarget()
    {
        base.handleArriveTarget();

        if (sourceUnit.kbjqrUnitData != null)
        {
            // 分裂
            if (sourceUnit.kbjqrUnitData.flSkillObj != null)
            {
                sourceUnit.kbjqrUnitData.flSkillObj.emiter.firePos = itemPos;
                sourceUnit.kbjqrUnitData.flSkillObj.emiter.resetData();
            }
            
            // 狂暴
            if (sourceUnit.kbjqrUnitData.kbSkillObj != null)
            {
                sourceUnit.kbjqrUnitData.kbSkillObj.emiter.firePos = itemPos;
                sourceUnit.kbjqrUnitData.kbSkillObj.emiter.resetData();
            }
        }
    }
}