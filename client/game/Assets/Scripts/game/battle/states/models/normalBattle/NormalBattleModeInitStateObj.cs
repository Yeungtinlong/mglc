/// <summary>
/// 公会战模式--初始化
/// </summary>
public class NormalBattleModeInitStateObj : BaseBattleModelObj
{
    public override void doEnter()
    {
        DYBattleData dyBattleData = targetObject.dyData();
        dyBattleData.maxBattleTime = -1;
        targetObject.stateHelper.alterState(EnumSysBattleState.move);
    }
}