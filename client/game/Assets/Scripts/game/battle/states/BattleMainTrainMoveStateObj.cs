using ShineEngine;

/// <summary>
/// 主界面火车移动
/// </summary>
public class BattleMainTrainMoveStateObj : BaseBattleStateObj
{
    public BattleMainTrainMoveStateObj(BaseBattleModelObj obj) : base(obj)
    {
    }

    public override void doEnter()
    {
        base.doEnter();

        TimeDriver.instance.setTimeOut(() =>
        {
            targetObject.stateHelper.alterState(EnumSysBattleState.beginBattle);
        }, (int)(ConstantUtils.mainTrainMoveTime * 1000));
    }
}