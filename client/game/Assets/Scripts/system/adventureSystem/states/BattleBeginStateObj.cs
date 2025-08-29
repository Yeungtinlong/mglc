using ShineEngine;
using Sproto;

/// <summary>
/// 战斗状态
/// </summary>
public class BattleBeginStateObj : BaseBattleStateObj
{
    public BattleBeginStateObj(BaseBattleModelObj obj) : base(obj)
    {
    }

    public override void doEnter()
    {
        base.doEnter();
        showLog("[系统战斗状态] 准备开始战斗 ", targetObject.dyData().serialID);
        targetObject.dyData().roundBattleTime = 0;
        if (targetObject.dyData().playIndex == 0)
        {
            targetObject.dyData().beginBattleTime = 0;
        }
        else
        {
            targetObject.dyData().beginBattleTime = targetObject.dyData().defaultBeginBattleTime - 1;
        }
    }

    public override void doUpdate(int dt)
    {
        base.doUpdate(dt);
        var maxBeginTime = targetObject.dyData().defaultBeginBattleTime;
        if (targetObject.dyData().beginBattleTime < maxBeginTime)
        {
            targetObject.dyData().beginBattleTime += dt;
            if (targetObject.dyData().beginBattleTime >= maxBeginTime)
            {
                targetObject.dyData().beginBattleTime = maxBeginTime;
                
                
                // if (targetObject.dyData().curLevelData().eventId == EnumAdventureEventId.battle)
                {
                    targetObject.stateHelper.alterState(EnumSysBattleState.inBattle);
                }
                // else
                // {
                //     targetObject.stateHelper.alterState(EnumSysBattleState.inEvent);
                // }
            }
        }
    }

    public override void doExit()
    {
        base.doExit();
        showLog("[系统战斗状态] 准备开始战斗完成 " + targetObject.dyData().serialID);
    }
}