/// <summary>
/// 三选一
/// </summary>
public class SceneSelectCardStateObj : BaseUIBattleStateObj
{
    public override void onEnter()
    {
        base.onEnter();

        targetObject.uguiUIBattle.showSelectCard();
        
        // 显示三选一
        DYBattleData.shareData().scene2UIAction?.Invoke(new Scene2UIParam()
        {
            type = Scene2UIType.showSelectCard
        });
    }

    public override void onUpdate(int dt)
    {
        base.onUpdate(dt);
    }
}