/// <summary>
/// 暂停战斗
/// </summary>
public class ScenePauseStateObj : BaseUIBattleStateObj
{
    public override void onEnter()
    {
        base.onEnter();
        
        // 显示暂停界面
        DYBattleData.shareData().scene2UIAction?.Invoke(new Scene2UIParam()
        {
            type = Scene2UIType.showPause
        });   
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