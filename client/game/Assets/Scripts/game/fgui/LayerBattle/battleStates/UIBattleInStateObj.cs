using ShineEngine;

/// <summary>
/// 初始化状态
/// </summary>
public class UIBattleInStateObj : BaseUIBattleStateObj
{
    public override void onEnter()
    {
        base.onEnter();
        refreshBg();
        // Ctrl.log("UIBattleInStateObj  onEnter");
    }

    public override void onUpdate(int dt)
    {
        base.onUpdate(dt);
       targetObject.refreshBattleTime(dyData().serialID);
    }

    public override void onExit()
    {
        base.onExit();
        // Ctrl.log("UIBattleInStateObj  onExit");
    }
}