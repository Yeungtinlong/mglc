using ShineEngine;

/// <summary>
/// 主界面隐藏
/// </summary>
public class SceneBattleMainUIHideStateObj : BaseUIBattleStateObj
{
    public override void onEnter()
    {
        base.onEnter();
        
        DYBattleData.shareData().scene2MainUIAction?.Invoke(new Scene2MainUIParam()
        {
            type = Scene2MainUIType.mainUIHide
        });
        
        MainC.audio.playMusic(ConstantUtils.bgmBattleMusic, true);
    }
}