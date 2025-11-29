/// <summary>
/// 初始化状态
/// </summary>
public class SceneBattleInitStateObj : BaseUIBattleStateObj
{
    public override void onEnter()
    {
        base.onEnter();
        
        // 战斗UI不显示
        BattleUIManager.instance.uguiUIBattle.showOrHideBattleUI(false);
        
        targetObject.stateHelper.alterState(EnumBattleState.load);
    }
}