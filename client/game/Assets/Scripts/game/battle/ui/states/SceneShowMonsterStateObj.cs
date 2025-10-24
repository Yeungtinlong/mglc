/// <summary>
/// 显示怪物
/// </summary>
public class SceneShowMonsterStateObj : BaseUIBattleStateObj
{
    public override void onEnter()
    {
        base.onEnter();
        
        targetObject.uguiUIBattle.btnStateClick(false);
        
        DYBattleData.shareData().scene2UIAction?.Invoke(new Scene2UIParam()
        {
            type = Scene2UIType.showMonster
        });
    }

    public override void onUpdate(int dt)
    {
        base.onUpdate(dt);
    }

    public override void onExit()
    {
        base.onExit();
        
        targetObject.uguiUIBattle.btnStateClick(true);
    }
}