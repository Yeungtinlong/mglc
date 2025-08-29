using ShineEngine;

/// <summary>
/// 公会战模式--初始化
/// </summary>
public class NormalBattleModeInitStateObj : BaseBattleModelObj
{
    public override void doEnter()
    {
        DYBattleData dyBattleData = targetObject.dyData();
        dyBattleData.maxBattleTime = -1;
        dyBattleData.maxRoundBattleTime = 90000;
        
        if (dyBattleData.resultList.Count > dyBattleData.playIndex)
        {
            targetObject.stateHelper.alterState(EnumSysBattleState.move);
        }
        else
        {
            targetObject.stateHelper.alterState(EnumSysBattleState.endBattle);
        }
    }
}