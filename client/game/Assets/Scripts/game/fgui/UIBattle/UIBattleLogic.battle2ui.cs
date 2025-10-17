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
        else if (param.type == Battle2UIType.refreshMonsterNum)
        {
            handleRefreshMonsterNum(param);
        }
        else if (param.type == Battle2UIType.refreshStationBoss)
        {
            refreshStationBoss();
        }
        else if (param.type == Battle2UIType.refreshHeroSkill)
        {
            refreshHeroSkill(param.id, param.intVal);
        }
        else if (param.type == Battle2UIType.showSelectCard)
        {
            showCard();
        }
    }

    /// <summary>
    /// 刷新经验值
    /// </summary>
    /// <param name="param"></param>
    public void handleRefreshExp(Battle2UIParam param)
    {
        refreshExp();
    }

    /// <summary>
    /// 刷新怪物数量
    /// </summary>
    /// <param name="param"></param>
    public void handleRefreshMonsterNum(Battle2UIParam param)
    {
        refreshMonsterNumPro();
    }
}