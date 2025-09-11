public partial class BattleManager
{
    public void initBattleUI()
    {
        if (!isBattleOnly)
        {
            DYBattleData.shareData().ui2BattleAction = param =>
            {
                handleUI(param);
            };    
        }
    }
    
    /// <summary>
    /// 处理UI事件
    /// </summary>
    /// <param name="param"></param>
    public void handleUI(UI2BattleParam param)
    {
        if (param.type == UI2BattleType.pauseBattle)
        {
            pauseBattleUI(param);
        }
        else if (param.type == UI2BattleType.continueBattle)
        {
            continueBattleUI(param);
        }
        else if (param.type == UI2BattleType.exitBattle)
        {
            exitBattleUI(param);
        }
    }

    /// <summary>
    /// 暂停战斗
    /// </summary>
    public void pauseBattleUI(UI2BattleParam param)
    {
        battleState = BattleState.pause;
    }
    
    /// <summary>
    /// 继续战斗
    /// </summary>
    public void continueBattleUI(UI2BattleParam param)
    {
        battleState = BattleState.battleing;
    }
    
    /// <summary>
    /// 继续战斗
    /// </summary>
    public void exitBattleUI(UI2BattleParam param)
    {
        exitBattle();
    }
}