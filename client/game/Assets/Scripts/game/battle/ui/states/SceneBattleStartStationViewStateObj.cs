/// <summary>
/// 初始化状态
/// </summary>
public class SceneBattleStartStationViewStateObj : BaseUIBattleStateObj
{
    public override void onEnter()
    {
        base.onEnter();
        
        MainC.audio.playMusic(ConstantUtils.bgmBattleMusic, true);
    }
}