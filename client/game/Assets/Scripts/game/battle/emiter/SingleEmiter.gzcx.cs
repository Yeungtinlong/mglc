using ShineEngine;
using UnityEngine;

/// <summary>
/// 炮台--鬼蛛巢穴
/// </summary>
public partial class SingleEmiter : BaseEmiter
{
    /// <summary>
    /// 鬼蛛巢穴技能施法完成
    /// </summary>
    public void gzcxCastOverCb()
    {
        if (unit.gzcxUnitData == null)
        {
            return;
        }

        unit.gzcxUnitData.pgAtkCount += 1;
            
        // 触发被动
        if (unit.gzcxUnitData.pgAtkCount >= unit.gzcxUnitData.maxPgAtkCount && unit.gzcxUnitData.cqjdSkillObj != null)
        {
            var targetList = unit.findTarget(new BattleFindTargetParam()
            {
                findTargetType = unit.gzcxUnitData.cqjdSkillObj.skillConfig.targeting,
                emiter = unit.gzcxUnitData.cqjdSkillObj.emiter,
            });
            if (targetList.Count == 0)
            {
                Ctrl.log("防御塔--成群结队, 未找到攻击对象");
                return;
            }
            unit.gzcxUnitData.pgAtkCount = 0;
            unit.gzcxUnitData.cqjdSkillObj.emiter.targetUnitList = targetList;
            unit.gzcxUnitData.cqjdCastTime = Time.time;
            unit.gzcxUnitData.cqjdSkillObj.emiter.resetData();
        }
    }

    /// <summary>
    /// 鬼蛛巢穴被动施法完成
    /// </summary>
    public void gzcxBdCastOverCb()
    {
        unit.gzcxUnitData.cqjdSkillObjCastOver();
    }
}