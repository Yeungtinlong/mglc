using System.Collections.Generic;

public partial class BoardCommonRewardData : IShowData
{
    // 奖励列表
    public List<RewardData> rewardDataList;
    
    // 是否合并奖励
    public bool isMergeReward = false;
}
public partial class BoardCommonRewardLogic : BaseLogic
{
    private string effectUrl = "effects/prefabs/effect_item_bg.prefab";
    
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        
        model.effectComp.logic.loadEffect(effectUrl);
    }
    
    public override void onRefreshData()
    {
        base.onRefreshData();

        refreshUI();
    }

    /// <summary>
    /// 刷新界面
    /// </summary>
    private void refreshUI()
    {
        var rewardDataList = showData.rewardDataList;
        if (showData.isMergeReward)
        {
            rewardDataList = ResSystemUtils.mergeRewardList(showData.rewardDataList);
        }
        
        if (rewardDataList == null || rewardDataList.Count == 0) return;
        model.rewardList.itemRenderer = (index, item) =>
        {
            (item as ItemRes1).resComp.logic.refreshRewardUI(rewardDataList[index]);
        };
        model.rewardList.numItems = rewardDataList.Count;
        model.rewardList.ResizeToFit();
         
        model.effectComp.logic.playEffect();
    }
}