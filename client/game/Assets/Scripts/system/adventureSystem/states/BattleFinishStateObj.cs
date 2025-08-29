using System;
using System.Collections.Generic;
using ShineEngine;

/// <summary>
/// 结算状态
/// </summary>
public class BattleFinishStateObj : BaseBattleStateObj
{
    public BattleFinishStateObj(BaseBattleModelObj obj) : base(obj)
    {
    }

    public override void doEnter()
    {
        //战斗结束统计
        int battleResult = targetObject.getCurBattleResult();
        if (EnumBattleResultState.victory == battleResult) battleResult = 1;
        else if (EnumBattleResultState.fail == battleResult) battleResult = 2;
        else if (EnumBattleResultState.exit == battleResult) battleResult = 3;

        List<BattleDamageStatsData>  battleDamageStatsDatas = targetObject.dyData().battleDamageStatsDatas;
        double[] totalAtks = new double[battleDamageStatsDatas.Count];
        double[] totalReplys = new double[battleDamageStatsDatas.Count];
        double[] totalDefs = new double[battleDamageStatsDatas.Count];
        int idx = 0;
        foreach (var statsData in battleDamageStatsDatas)
        {
            totalAtks[idx] = BattleDamageStatsUtils.getTotalDamageVal(statsData);
            totalReplys[idx] = BattleDamageStatsUtils.getTotalHealVal(statsData);
            totalDefs[idx] = BattleDamageStatsUtils.getTotalBeDamageVal(statsData);
            idx++;
        }
        
        if ( targetObject.saveData().mode != EnumBattleMode.normal)
        {
            BIBattleEndData.create(
                targetObject.dyData().serialID,
                2,
                targetObject.saveData().mode,
                battleResult,
                targetObject.dyData().battleTime,
                0,
                0,
                totalAtks,
                totalReplys,
                totalDefs,
                targetObject.saveData().placeId
            ).sendAndDispose();
        }
        

        targetObject.stateHelper.alterState(EnumSysBattleState.destory);
    }

    public override void doExit()
    {
        var evt = EventAdventureEndData.create();
        evt.battleSerialID = targetObject.dyData().serialID;
        evt.mode = targetObject.saveData().mode;
        evt.dispatch();
    }
}