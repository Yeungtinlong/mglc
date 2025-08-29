using ShineEngine;

public partial class BoardChapterRewardData : IShowData
{

}

public partial class BoardChapterRewardLogic : BaseLogic
{
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        
        // 关闭
        model.closeBtn.onClick.Set(dispose);
    }

    public override void onRefreshData()
    {
        base.onRefreshData();

        refreshUI();
    }

    /// <summary>
    /// 刷新界面
    /// </summary>
    public void refreshUI()
    {
        var placeIdList = AdventureSystemUtils.getChapterRewardPlaceIdList();
        model.rewardComp.rewardList.itemRenderer = (index, item) =>
        {
            // 当前地点
            var placeId = placeIdList[index];
            var placeConfig = GAdventurePlaceConfig.getG(placeId);
            
            // 下个地点
            var nextPlaceId = GAdventurePlaceConfigEx.placePrevNextDict[placeId].Value;
            var nextPlaceConfig = GAdventurePlaceConfig.getG(nextPlaceId);
            
            // 是否该章节最后一个地点
            bool chapter = nextPlaceConfig == null || placeConfig.chapter != nextPlaceConfig.chapter;
            
            var itemChapterReward = item as ItemChapterReward;
            if (chapter)
            {
                itemChapterReward.nameLb.text = "通过第" + placeConfig.chapter + "章";
            }
            else
            {
                itemChapterReward.nameLb.text = "通过关卡" + AdventureSystemUtils.getPlaceStr(placeId);
            }

            // 0不可领 1可领 2已领取
            var state = AdventureSystemUtils.getChapterRewardState(placeId);
            itemChapterReward.stateController.selectedIndex = state;
            
            // 奖励列表
            var rewardList = AdventureSystemUtils.getChapterPlaceRewardList(placeConfig);
            itemChapterReward.rewardList.itemRenderer = (i, o) =>
            {
                var itemRes = o as ItemChapterRewardRes;
                itemRes.logic.placeId = placeId;
                itemRes.logic.refreshUI(rewardList[i], state);
            };
            itemChapterReward.rewardList.numItems = rewardList.Count;
            itemChapterReward.rewardList.ResizeToFit();
        };
        model.rewardComp.rewardList.numItems = placeIdList.Count;
    }

    public override void onDispose()
    {
        base.onDispose();
        MainC.audio.playSound(AudioUtils.uiClickSound);
    }

    /// <summary>
    /// 章节奖励领取
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    public void onChapterReward(EventChapterRewardData evt)
    {
        if (evt.code == ErrorCode.ERROR_CODE_OK)
        {
            refreshUI();
        }
    }
}