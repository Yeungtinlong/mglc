using ShineEngine;

public partial class BoardRewardGetData : IShowData
{
    public SList<RewardData> rewardList;
}
public partial class BoardRewardGetLogic : BaseLogic
{
    public override void onShow()
    {
        model.titleLb.text = ConstantUtils.rewardGetTxt;
    }

    public override void onRefreshData()
    {
        base.onRefreshData();
        
        refreshUI();
    }
    
    /// <summary>
    /// 刷新UI
    /// </summary>
    public void refreshUI()
    {
        model.rewardList.itemRenderer = (index, item) =>
        {
            var rewardData = showData.rewardList[index];
            var itemReward = item as ItemReward;
            var itemConfig = GItemConfig.getG(rewardData.rewardResId);
            itemReward.numLb.text = rewardData.rewardNum.ToString();
            itemReward.iconLoader.url = itemConfig.icon;
            itemReward.bgLoader.url = GQualityConfig.getG(itemConfig.quality).boxPath;
            itemReward.pieceImg.visible = EnumResType.isHeroPiece(rewardData.rewardResId);
            itemReward.onClick.Set(() =>
            {
                BoardResDetailLogic.show(new BoardResDetailData()
                {
                    resId = rewardData.rewardResId
                });
            });
        };
        model.rewardList.numItems = showData.rewardList.Count;
    }
}