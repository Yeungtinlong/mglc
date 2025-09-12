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
        targetObject.stateHelper.alterState(EnumSysBattleState.destory);
    }

    public override void doExit()
    {
    }
}