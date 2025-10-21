/// <summary>
/// 初始化状态
/// </summary>
public class SceneBattleBeginStateObj : BaseUIBattleStateObj
{
    public override void onEnter()
    {
        base.onEnter();
        
        BattleUIManager.instance.uguiUIBattle.refreshExp();
        BattleUIManager.instance.uguiUIBattle.refreshStationUI();
    }
}