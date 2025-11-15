/// <summary>
/// 初始化状态
/// </summary>
public class SceneBattleInStateObj : BaseUIBattleStateObj
{
    public override void onEnter()
    {
        base.onEnter();
        
        // 显示战斗界面
        DYBattleData.shareData().scene2UIAction?.Invoke(new Scene2UIParam()
        {
            type = Scene2UIType.showBattleUI
        });

        if (BattleUIManager.instance.stateHelper.lastState == EnumBattleState.startStationCameraMove)
        {
            MainC.audio.playMusic(ConstantUtils.bgmBattleMusic, true);
        }
    }

    public override void onUpdate(int dt)
    {
        base.onUpdate(dt);
        
        targetObject.uguiUIBattle.update(dt);
    }
}