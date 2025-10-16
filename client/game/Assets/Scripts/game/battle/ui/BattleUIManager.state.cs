public partial class BattleUIManager
{
    /// <summary>
    /// 战斗状态更新
    /// </summary>
    /// <param name="sysState"></param>
    public void onUpdateBattleState(int sysState)
    {
        if (sysState == EnumSysBattleState.init) // 初始化
        {
            _stateHelper.alterState(EnumBattleState.init);
        }
        else if (sysState == EnumSysBattleState.inBattle) // 战斗中
        {
            _stateHelper.alterState(EnumBattleState.battleIn);
        }
        else if (sysState == EnumSysBattleState.endBattle) // 战斗结束
        {
            _stateHelper.alterState(EnumBattleState.endBattle);
        }
    }
}