using ShineEngine;

/// <summary>
/// 复活状态
/// </summary>
public class BattleReliveStateObj : BaseBattleStateObj
{
    public BattleReliveStateObj(BaseBattleModelObj obj) : base(obj)
    {
    }

    public override void doEnter()
    {
        base.doEnter();
        
        TimeDriver.instance.setTimeOut(() =>
        {
            targetObject.stateHelper.alterState(EnumSysBattleState.inBattle);
            BattleManager.instance.handleRelive();
        }, 2000);
    }

    public override void doUpdate(int dt)
    {
        base.doUpdate(dt);
    }
}