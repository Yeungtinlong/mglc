public partial class ItemBattleRewardLogic : ItemLogic
{
    public override void onShow()
    {
        model.rewardDescLb.text = GLanguageConfig.getText("jiangli");
    }

    public void refreshUI()
    {
        var rewardList = DYBattleData.shareData().rewardList;
        model.rewardList.itemRenderer = (index, item) =>
        {
            var itemReward = item as ItemReward;
            var itemConfig = GItemConfig.getG(rewardList[index].rewardResId);
            itemReward.bgLoader.url = GQualityConfig.getG(itemConfig.quality).boxPath;
            itemReward.iconLoader.url = itemConfig.icon;
            itemReward.numLb.text = rewardList[index].rewardNum.ToString();
            itemReward.pieceImg.visible = EnumResType.isHeroPiece(rewardList[index].rewardResId);
            itemReward.onClick.Set(() =>
            {
                BoardResDetailLogic.show(new BoardResDetailData()
                {
                    resId = itemConfig.id,
                });
            });
        };
        model.rewardList.numItems = rewardList.Count;
    }
}