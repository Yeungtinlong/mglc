using ShineEngine;

/// <summary>
/// 测试
/// </summary>
public partial class LayerMainLogic : BaseLogic
{
    /// <summary>
    /// 资源更新
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    public void onResUpdate(EventResUpdateData evt)
    {
        if (evt.resId == EnumResType.gold)
        {
            refreshGoldUI();
        }
        else if (evt.resId == EnumResType.diamond)
        {
            refreshDiamondUI();
        }
        else if (evt.resId == EnumResType.adTicket)
        {
            refreshAdTicketUI();
        }
        else if (evt.resId == EnumResType.energy)
        {
            model.contentComp.energyComp.logic.refreshUI();
        }
        else if (evt.resId == EnumResType.star)
        {
            refreshStarUI();
        }
    }
    
    /// <summary>
    /// 章节事件
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    public void onChapter(EventChapterData evt)
    {
        if (evt.isGoChapter())
        {
            enterGameUIWithLoading(() =>
            {
                exitBattle();
                refreshChapterUI();
            });
        }
    }

    [BindSysEvent]
    public void onBattleResult(EventBattleResultData evt)
    {
        if (EnumBattleMode.isLevel(evt.mode))
        {
            refreshChapterUI();
        }
    }
}