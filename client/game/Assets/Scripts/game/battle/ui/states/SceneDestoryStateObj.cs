/// <summary>
/// 销毁战斗
/// </summary>
public class SceneDestoryStateObj : BaseUIBattleStateObj
{
    public override void onEnter()
    {
        base.onEnter();
        
        targetObject.uguiUIBattle.uiCanClick(false);
        
        targetObject.destroyBattle();
        
        DYBattleData.shareData().scene2MainUIAction?.Invoke(new Scene2MainUIParam()
        {
            type = Scene2MainUIType.mainUIShow
        });
        MainC.audio.playMusic(ConstantUtils.bgmMusic, true);
    }

    public override void onUpdate(int dt)
    {
        base.onUpdate(dt);
    }

    public override void onExit()
    {
        base.onExit();
    }
}