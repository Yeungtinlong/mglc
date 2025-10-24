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