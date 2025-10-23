/// <summary>
/// 选基座
/// </summary>
public class SceneSelectPedestalStateObj : BaseUIBattleStateObj
{
    public override void onEnter()
    {
        base.onEnter();
        
        BattleUIManager.instance.uguiUIPedestal.selectPedestalStart();
        DYBattleData.shareData().scene2UIAction.Invoke(new Scene2UIParam()
        {
            type = Scene2UIType.selectPedestal
        });
    }

    public override void onUpdate(int dt)
    {
        base.onUpdate(dt);
    }

    public override void onExit()
    {
        base.onExit();
        
        BattleUIManager.instance.uguiUIPedestal.selectPedestalOver();
    }
}