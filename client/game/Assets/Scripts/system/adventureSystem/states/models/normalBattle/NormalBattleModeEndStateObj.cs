using ShineEngine;
using Sproto;

public class NormalBattleModeEndStateObj : BaseModeEndStateObj
{
    protected override void onSendResult()
    {
        int battleResult = targetObject.getCurBattleResult();
        if (battleResult == EnumBattleResultState.battleing)
        {
            targetObject.stateHelper.alterState(EnumSysBattleState.inEvent);
        }
        else
        {
            DYBattleData data = targetObject.dyData();

            if (data.isPlayback)
            {
                targetObject.stateHelper.alterState(EnumSysBattleState.finish);
            }
            else
            {
                targetObject.stateHelper.alterState(EnumSysBattleState.finish);
                var dyBattleData = DYBattleData.serialData(targetObject.serialId);
                if (dyBattleData.exit) //手动退出 不产生结算
                {
                    dyBattleData.battleResultRewardList.Clear();
                    return;
                }

                //处理战斗结算
                handleBattleResult();
            }
        }
    }
    
    /// <summary>
    /// 处理战斗结算
    /// </summary>
    private void handleBattleResult()
    {
        AdventureSystem.handleBattleResultReward(targetObject.serialId);
        AdventureSystem.handleAdventureProgress(targetObject.serialId);
        EventBattleResultData resultData = EventBattleResultData.create();
        resultData.battleSerialId = targetObject.serialId;
        resultData.dispatch();
    }
}