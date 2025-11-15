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
            // 炮台本身技能
            var skillObj = sourceUnit.skillObjList[0];

            var emiterArr = skillObj.emiterArr;
            if (emiterArr == null)
            {
                emiterArr = new [] {skillObj.emiter};
            }
            
            // 分裂
            if (sourceUnit.kbjqrUnitData.flSkillObjList != null)
            {
                var tmpSkillObj = sourceUnit.kbjqrUnitData.flSkillObjList[emiterIndex];
                tmpSkillObj.emiter.firePos = itemPos;
                tmpSkillObj.emiter.bulletPos = itemPos;
                tmpSkillObj.emiter.targetUnitList = sourceUnit.findTarget(new BattleFindTargetParam()
                {
                    findTargetType = tmpSkillObj.skillConfig.targeting,
                    emiter = emiterArr[0],
                    isMaxRange = true,
                });
                tmpSkillObj.emiter.resetData();
            }
            
            // 狂暴
            if (sourceUnit.kbjqrUnitData.kbSkillObjList != null)
            {
                var tmpSkillObj = sourceUnit.kbjqrUnitData.kbSkillObjList[emiterIndex];
                tmpSkillObj.emiter.firePos = itemPos;
                tmpSkillObj.emiter.bulletPos = itemPos;
                tmpSkillObj.emiter.targetUnitList = sourceUnit.findTarget(new BattleFindTargetParam()
                {
                    findTargetType = tmpSkillObj.skillConfig.targeting,
                    emiter = emiterArr[0],
                    isMaxRange = true,
                });
                tmpSkillObj.emiter.resetData();
            }
        }
    }
}