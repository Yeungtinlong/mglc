/// <summary>
/// 显示新怪物
/// </summary>
public class SceneShowNewMonsterStateObj : BaseUIBattleStateObj
{
    public override void onEnter()
    {
        base.onEnter();

        var monsterId = DYBattleData.shareData().newMonsterId;
        DYBattleData.shareData().newMonsterIdList.removeObj(monsterId);
        targetObject.uguiUIBattle.refreshNewMonster();
        targetObject.uguiUIBattle.btnStateClick(false);
        DYBattleData.shareData().scene2UIAction.Invoke(new Scene2UIParam()
        {
            type = Scene2UIType.showNewMonster,
            id = monsterId,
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