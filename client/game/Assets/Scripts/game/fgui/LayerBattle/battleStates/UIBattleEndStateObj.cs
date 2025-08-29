using ShineEngine;

/// <summary>
/// 初始化状态
/// </summary>
public class UIBattleInEndStateObj : BaseUIBattleStateObj
{
    public override void onEnter()
    {
        base.onEnter();

        // Ctrl.log("UIBattleInEndStateObj  onEnter");
        
        targetObject.clearBattle();
        
    }
}