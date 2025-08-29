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
        targetObject.dyData().moveTime = 0;
        targetObject.battlePlayerHandle.triggerInitHandle(targetObject.dyData().playModeTime);

        if (targetObject.dyData().playIndex == 0)
        {
            targetObject.dyData().playBattleStartTime = 0;//第一回合开始前动画时间
        }
    }

    public override void doUpdate(int dt)
    {
        base.doUpdate(dt);

        if (targetObject.dyData().playBattleStartTime > 0)
        {
            targetObject.dyData().playBattleStartTime -= dt;
            return;
        }
        
        var maxMoveTime = targetObject.dyData().defaultMoveTime;
        if (targetObject.dyData().moveTime < maxMoveTime)
        {
            targetObject.dyData().moveTime += dt;
            if (targetObject.dyData().moveTime >= maxMoveTime)
            {
                targetObject.dyData().moveTime = maxMoveTime;
                targetObject.stateHelper.alterState(EnumSysBattleState.beginBattle);
            }
        }
    }

    public override void doExit()
    {
        base.doExit();
        var maxMoveTime = targetObject.dyData().defaultMoveTime;
        targetObject.dyData().moveTime = maxMoveTime;
    }
}