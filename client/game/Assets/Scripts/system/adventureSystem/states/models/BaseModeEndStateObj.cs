using ShineEngine;
using Sproto;

public class BaseModeEndStateObj : ABattleModelObj
{
    public override void doEnter()
    {
        base.doEnter();
        if (targetObject.dyData().exit)
        {
            targetObject.dyData().endBattleTime = targetObject.dyData().defaultEndBattleTime - 1;
        }
        else
        {
            targetObject.dyData().endBattleTime = 0;
        }
    }

    protected virtual void onSendResult()
    {
        // 如果是最后一个关结束就结算，否则就切状态
    }


    public override void doExit()
    {
        base.doExit();
        targetObject.dyData().endBattleTime = targetObject.dyData().defaultEndBattleTime;
    }

    public override void doUpdate(int dt)
    {
        base.doUpdate(dt);
        var maxEndTime = targetObject.dyData().defaultEndBattleTime;
        if (targetObject.dyData().endBattleTime < maxEndTime)
        {
            targetObject.dyData().endBattleTime += (int)(dt / GPlayer.data.adventure.speedRatio());
            if (targetObject.dyData().endBattleTime >= maxEndTime)
            {
                targetObject.dyData().endBattleTime = maxEndTime;
                onSendResult();
            }
        }
    }
}