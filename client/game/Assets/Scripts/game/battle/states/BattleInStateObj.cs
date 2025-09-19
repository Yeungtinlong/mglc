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
        
        BattleManager.instance.setBattleStart();
    }

    public override void doUpdate(int dt)
    {
        base.doUpdate(dt);
        var dyData = targetObject.dyData();
        dyData.battleTime += dt;
        
        // 超时了
        if (dyData.battleTime >= dyData.maxBattleTime)
        {
        }
    }
}