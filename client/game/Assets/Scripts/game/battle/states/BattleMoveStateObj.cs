using ShineEngine;

/// <summary>
/// 战斗状态
/// </summary>
public class BattleMoveStateObj : BaseBattleStateObj
{
    
    public BattleMoveStateObj(BaseBattleModelObj obj) : base(obj)
    {
    }
    
    public override void doEnter()
    {
        base.doEnter();
    }

    public override void doUpdate(int dt)
    {
        base.doUpdate(dt);
        
        targetObject.stateHelper.alterState(EnumSysBattleState.beginBattle);
    }

    public override void doExit()
    {
        base.doExit();
    }
}