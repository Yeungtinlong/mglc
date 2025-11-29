/// <summary>
/// 主界面火车移动
/// </summary>
public class SceneBattleMainTrainMoveStateObj : BaseUIBattleStateObj
{
    public override void onEnter()
    {
        base.onEnter();
        
        BattleUIManager.instance.trainUIManager.setBattleCarriagePos();
        BattleUIManager.instance.cameraMoveUI.setCameraBattleUIPos();
    }
}