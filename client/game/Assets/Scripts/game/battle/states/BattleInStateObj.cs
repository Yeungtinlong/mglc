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

        if (dyData.reliveTime > 0)
        {
            dyData.reliveTime -= dt / 1000F;
        }
        
        DYBattleData battleData = targetObject.dyData();
        if (battleData.monsterNum >= battleData.maxMonsterNum) // 超过最大怪物数量
        {
            battleData.battleResult = 2;
            targetObject.stateHelper.alterState(EnumSysBattleState.endBattle);
        }
        else if (BattleManager.instance.platformManager.isInPlatform() && battleData.isLastPlatform) // 到达终点
        {
            battleData.battleResult = 1;
            targetObject.stateHelper.alterState(EnumSysBattleState.endBattle);
        }
    }
}