public partial class BattleManager
{
    /// <summary>
    /// 处理UI事件
    /// </summary>
    /// <param name="param"></param>
    public void handleUI(Scene2BattleParam param)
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
    public void pauseBattleUI(Scene2BattleParam param)
    {
        battleState = BattleState.pause;
    }
    
    /// <summary>
    /// 继续战斗
    /// </summary>
    public void continueBattleUI(Scene2BattleParam param)
    {
        battleState = BattleState.battleing;
    }
    
    /// <summary>
    /// 继续战斗
    /// </summary>
    public void exitBattleUI(Scene2BattleParam param)
    {
        exitBattle();
    }
}