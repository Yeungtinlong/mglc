using ShineEngine;
using UnityEngine;

/// <summary>
/// 初始化状态
/// </summary>
public class UIBattleMoveStateObj : BaseUIBattleStateObj
{
    public override void onEnter()
    {
        base.onEnter();
        // Ctrl.log("UIBattleMoveStateObj  onEnter");
    }

    public override void onUpdate(int dt)
    {
        base.onUpdate(dt);
        targetObject.model.roleGroup.logic.battleMoveSatteUpdatePos(dyData().serialID, dt);
    }

    public override void onExit()
    {
        base.onExit();
        // Ctrl.log("UIBattleMoveStateObj  onExit");
    }
}