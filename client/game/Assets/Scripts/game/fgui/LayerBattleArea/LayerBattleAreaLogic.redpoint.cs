
public partial class LayerBattleAreaLogic : BaseLogic
{
    /// <summary>
    /// 初始化红点
    /// </summary>
    public void initRedPoint()
    {
        // 章节奖励红点
        model.chapterBtn.redPoint.logic.initConfigData(GRedPointType.ChapterRewardEntry);
        model.chapterBtn.redPoint.logic.addRefreshConditionFunc(() => AdventureSystemUtils.isChapterRewardCanReceive() ? 1 : 0);
        
        // 巡逻奖励红点
        model.boxComp.redPoint.logic.initConfigData(GRedPointType.IdleEntry);
        model.boxComp.redPoint.logic.addRefreshConditionFunc(() => UserSystemUtils.isIdleMaxTime() ? 1 : 0);
    }

    /// <summary>
    /// 刷新红点
    /// </summary>
    public void refreshRedPoint()
    {
        // 章节奖励红点
        refreshChapterRedPoint();
        
        // 巡逻奖励红点
        refreshIdleRedPoint();
    }

    /// <summary>
    /// 刷新章节奖励红点
    /// </summary>
    public void refreshChapterRedPoint()
    {
        model.chapterBtn.redPoint.logic.refreshRed();
    }
    
    /// <summary>
    /// 刷新巡逻奖励红点
    /// </summary>
    public void refreshIdleRedPoint()
    {
        model.boxComp.redPoint.logic.refreshRed();
    }
}