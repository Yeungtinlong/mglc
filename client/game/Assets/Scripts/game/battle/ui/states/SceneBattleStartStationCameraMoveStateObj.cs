/// <summary>
/// 初始化状态
/// </summary>
public class SceneBattleStartStationCameraMoveStateObj : BaseUIBattleStateObj
{
    public override void onEnter()
    {
        base.onEnter();
        
        BattleUIManager.instance.cameraMoveUI.trainMove();
    }
}