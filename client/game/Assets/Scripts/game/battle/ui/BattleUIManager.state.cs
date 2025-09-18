public partial class BattleUIManager
{
    /// <summary>
    /// 战斗状态更新
    /// </summary>
    /// <param name="sysState"></param>
    public void onUpdateBattleState(int sysState)
    {
        if (sysState == EnumSysBattleState.init)
        {
            _stateHelper.alterState(EnumBattleState.init);
        }
        else if (sysState == EnumSysBattleState.inBattle)
        {
            _stateHelper.alterState(EnumBattleState.battleIn);
        }
    }
}