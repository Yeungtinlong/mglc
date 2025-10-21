public partial class UIBattleNewData : IShowData
{

}
public partial class UIBattleNewLogic : BaseLogic
{
    /// <summary>
    /// 战斗到UI
    /// </summary>
    /// <param name="param"></param>
    public void handleScene2UI(Scene2UIParam param)
    {
        if (param.type == Scene2UIType.none)
        {
            handleNone(param);
        }
        else if (param.type == Scene2UIType.tips)
        {
            TopTextInfoLogic.show(param.msg);
        }
        else if (param.type == Scene2UIType.showBattleUI)
        {
        }
        else if (param.type == Scene2UIType.showSelectCard)
        {
            handleShowSelectCard(param);
        }
        else if (param.type == Scene2UIType.viewBattleInfo)
        {
            handleViewBattleInfo(param);
        }
        else if (param.type == Scene2UIType.selectPedestal)
        {
            handleSelectPedestal(param);
        }
        else if (param.type == Scene2UIType.selectCardOver)
        {
            handleSelectCardOver(param);
        }
        else if (param.type == Scene2UIType.showStat)
        {
            handleShowStat(param);
        }
        else if (param.type == Scene2UIType.showMonster)
        {
            handleShowMonster(param);
        }
    }

    /// <summary>
    /// 无操作
    /// </summary>
    /// <param name="param"></param>
    public void handleNone(Scene2UIParam param)
    {
        TopTextInfoLogic.show("被点击了。。。");
    }

    /// <summary>
    /// 三选一
    /// </summary>
    public void handleShowSelectCard(Scene2UIParam param)
    {
        hideSelectPedestal();
        showSelectCard();
    }
    
    /// <summary>
    /// 查看战斗信息
    /// </summary>
    public void handleViewBattleInfo(Scene2UIParam param)
    {
        hideSelectCard();
        showViewBattleInfo();
    }

    /// <summary>
    /// 选择基座
    /// </summary>
    /// <param name="param"></param>
    public void handleSelectPedestal(Scene2UIParam param)
    {
        showSelectPedestal();
    }
    
    /// <summary>
    /// 三选一结束
    /// </summary>
    /// <param name="param"></param>
    public void handleSelectCardOver(Scene2UIParam param)
    {
        hideSelectPedestal();
    }

    /// <summary>
    /// 显示伤害统计
    /// </summary>
    /// <param name="param"></param>
    public void handleShowStat(Scene2UIParam param)
    {
        model.statComp.logic.refreshUI(param.posVec);
    }

    /// <summary>
    /// 显示怪物信息
    /// </summary>
    /// <param name="param"></param>
    public void handleShowMonster(Scene2UIParam param)
    {
        BoardMonsterLogic.show();
    }
}