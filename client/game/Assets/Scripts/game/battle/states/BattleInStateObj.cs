/// <summary>
/// 战斗状态
/// </summary>
public class BattleInStateObj : BaseBattleStateObj
{
    public BattleInStateObj(BaseBattleModelObj obj) : base(obj)
    {
    }

    public override void doEnter()
    {
        base.doEnter();
    }

    public override void doUpdate(int dt)
    {
        base.doUpdate(dt);
        
        // 掉帧了？？
        if (dt >= 1000)
        {
            return;
        }
        
        var dyData = targetObject.dyData();
        dyData.battleTime += dt;
        
        DYBattleData battleData = targetObject.dyData();
        if (battleData.monsterNum >= battleData.maxMonsterNum)
        {
            targetObject.stateHelper.alterState(EnumSysBattleState.endBattle);
        }
    }
}