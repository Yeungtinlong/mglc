/// <summary>
/// 查看战斗信息
/// </summary>
public class SceneViewBattleInfoStateObj : BaseUIBattleStateObj
{
    public override void onEnter()
    {
        base.onEnter();
        targetObject.uguiUIBattle.showViewBattleInfo();
        DYBattleData.shareData().scene2UIAction?.Invoke(new Scene2UIParam()
        {
            type = Scene2UIType.viewBattleInfo
        });
    }

    public override void onUpdate(int dt)
    {
        base.onUpdate(dt);
    }

    public override void onExit()
    {
        base.onExit();
        targetObject.uguiUIBattle.viewBattleInfoOver();
    }
}