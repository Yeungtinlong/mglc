public partial class ItemSignPageLogic : ItemLogic
{
    public override void onShow()
    {
        
    }

    public void refreshUI()
    {
        refreshSignList();
        
        refreshDay7();
    }
    
    /// <summary>
    /// 刷新签到列表
    /// </summary>
    public void refreshSignList()
    {
        var dayList = GSignConfig.getGDic().getSortedKeyList();

        model.signList.itemRenderer = (index, item) =>
        {
            var day = index + 1;
            var signConfig = GSignConfig.getG(day);
            var itemSign = item as ItemSign;
            itemSign.stateController.selectedIndex = 0;
            itemSign.dayLb.text = GLanguageConfig.getText(signConfig.desc);

            var rewardConfig = GRewardConfig.getG(signConfig.reward[0]);
            var itemConfig = GItemConfig.getG(rewardConfig.packShow[0][0]);
            itemSign.rewardComp.bgLoader.url = GQualityConfig.getG(itemConfig.quality).boxPath;
            itemSign.rewardComp.numLb.text = rewardConfig.packShow[0][1].ToString();
            itemSign.rewardComp.iconLoader.url = itemConfig.icon;
            
            itemSign.rewardComp.onClick.Set(() =>
            {
                BoardResDetailLogic.show(new BoardResDetailData()
                {
                    resId = itemConfig.id,
                });
            });
        };
        model.signList.numItems = dayList.Count - 1;
    }
    
    /// <summary>
    /// 第7天签到
    /// </summary>
    public void refreshDay7()
    {
        var signConfig = GSignConfig.getG(7);
        model.dayLb.text = GLanguageConfig.getText(signConfig.desc);

        var rewardArr = signConfig.reward;
        model.rewardList.itemRenderer = (index, item) =>
        {
            var itemReward = item as ItemReward;
            var rewardConfig = GRewardConfig.getG(signConfig.reward[index]);
            var itemConfig = GItemConfig.getG(rewardConfig.packShow[0][0]);
            itemReward.bgLoader.url = GQualityConfig.getG(itemConfig.quality).boxPath;
            itemReward.numLb.text = rewardConfig.packShow[0][1].ToString();
            itemReward.iconLoader.url = itemConfig.icon;
            
            itemReward.onClick.Set(() =>
            {
                BoardResDetailLogic.show(new BoardResDetailData()
                {
                    resId = itemConfig.id,
                });
            });
        };
        model.rewardList.numItems = rewardArr.Length;
    }
}