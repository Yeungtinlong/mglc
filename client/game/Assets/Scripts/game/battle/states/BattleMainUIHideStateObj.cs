using ShineEngine;

/// <summary>
/// 主界面隐藏
/// </summary>
public class BattleMainUIHideStateObj : BaseBattleStateObj
{
    // 主界面隐藏时间
    public int mainUIHideTime = 0;
    public BattleMainUIHideStateObj(BaseBattleModelObj obj) : base(obj)
    {
    }

    public override void doEnter()
    {
        base.doEnter();
        DYBattleData.shareData().isUIBattleStart = true;
        DYBattleData.shareData().exit = false;
        
        if (mainUIHideTime > 0)
        {
            TimeDriver.instance.setTimeOut(mainTrainMove, mainUIHideTime);
        }
        else
        {
            mainTrainMove();
        }
    }
    
    public void mainTrainMove()
    {
        targetObject.stateHelper.alterState(EnumSysBattleState.mainTrainMove);
    }
}