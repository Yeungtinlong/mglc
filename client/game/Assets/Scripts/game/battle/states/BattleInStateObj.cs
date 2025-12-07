/// <summary>
/// 战斗状态
/// </summary>
public class BattleInStateObj : BaseBattleStateObj
{
    // 每1000毫秒检查怪物是否被杀完
    public int checkTime = 0;
    public int maxCheckTime = 1000;
    
    public BattleInStateObj(BaseBattleModelObj obj) : base(obj)
    {
    }

    public override void doEnter()
    {
        base.doEnter();
        
        checkTime = maxCheckTime;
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
            BattleManager.instance.monsterUnitManager.fixMonsterNum(true);
            battleData.battleResult = 1;
            targetObject.stateHelper.alterState(EnumSysBattleState.endBattle);
        }

        if (BattleManager.instance.platformManager.movePlatformIndex >=
            BattleManager.instance.platformManager.maxPlatformIndex)
        {
            checkMonsterKillOver(dt);    
        }
    }

    /// <summary>
    /// 检查怪物是否被杀完
    /// </summary>
    public void checkMonsterKillOver(int dt)
    {
        if (checkTime > 0)
        {
            checkTime -= dt;
            return;
        }
        
        bool isKillOver = true;
        foreach (var kv in BattleManager.instance.getAllMonsterUnit())
        {
            if (kv.Value.isMonsterCanSelect())
            {
                isKillOver = false;
                break;
            }
        }

        if (isKillOver)
        {
            DYBattleData.shareData().battleResult = 1;
            targetObject.stateHelper.alterState(EnumSysBattleState.endBattle);
        }
        else
        {
            checkTime = maxCheckTime;
        }
    }
}