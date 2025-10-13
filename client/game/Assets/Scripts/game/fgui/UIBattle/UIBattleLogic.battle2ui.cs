public partial class UIBattleLogic : BaseLogic
{
    /// <summary>
    /// 战斗到UI
    /// </summary>
    /// <param name="param"></param>
    public void handleBattle2UI(Battle2UIParam param)
    {
        if (param.type == Battle2UIType.none)
        {
        }
        else if (param.type == Battle2UIType.refreshExp)
        {
            handleRefreshExp(param);
        }
    }

    /// <summary>
    /// 刷新经验值
    /// </summary>
    /// <param name="param"></param>
    public void handleRefreshExp(Battle2UIParam param)
    {
        AdventureSystemUtils.updateBattleExpData(param.exp);
        refreshExp();
    }
}