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

        var signData = UserSystemUtils.getSignData();
        model.signList.itemRenderer = (index, item) =>
        {
            var day = index + 1;
            // 0已签到  1可签 2不可签到
            var state = 2;
            if (day <= signData.days)
            {
                state = 0;
            }
            else if (day == signData.days + 1 && !signData.isTodaySign())
            {
                state = 1;
            }
            
            var signConfig = GSignConfig.getG(day);
            var itemSign = item as ItemSign;
            itemSign.stateController.selectedIndex = state;
            itemSign.dayLb.text = GLanguageConfig.getText(signConfig.desc);

            var rewardIdArr = signConfig.reward;
            if (!signData.isSignFirst())
            {
                rewardIdArr = signConfig.reward1;
            }
            var rewardConfig = GRewardConfig.getG(rewardIdArr[0]);
            var itemConfig = GItemConfig.getG(rewardConfig.packShow[0][0]);
            itemSign.rewardComp.bgLoader.url = GQualityConfig.getG(itemConfig.quality).boxPath;
            itemSign.rewardComp.numLb.text = rewardConfig.packShow[0][1].ToString();
            itemSign.rewardComp.iconLoader.url = itemConfig.icon;
            
            // 签到奖励
            itemSign.rewardComp.onClick.Set(() =>
            {
                if (itemSign.stateController.selectedIndex == 1)
                {
                    return;
                }
                
                BoardResDetailLogic.show(new BoardResDetailData()
                {
                    resId = itemConfig.id,
                });
            });
            
            // 签到
            itemSign.onClick.Set((ctx) =>
            {
                // 不可签到不处理
                if (itemSign.stateController.selectedIndex != 1)
                {
                    return;
                }

                sign();
            });
        };
        model.signList.numItems = dayList.Count - 1;
    }
    
    /// <summary>
    /// 第7天签到
    /// </summary>
    public void refreshDay7()
    {
        var signData = UserSystemUtils.getSignData();
        
        var signConfig = GSignConfig.getG(7);
        model.day7Comp.dayLb.text = GLanguageConfig.getText(signConfig.desc);

        var rewardArr = signConfig.reward;
        if (!signData.isSignFirst())
        {
            rewardArr = signConfig.reward1;
        }
        model.day7Comp.rewardList.itemRenderer = (index, item) =>
        {
            var itemReward = item as ItemReward;
            var rewardConfig = GRewardConfig.getG(rewardArr[index]);
            var itemConfig = GItemConfig.getG(rewardConfig.packShow[0][0]);
            itemReward.bgLoader.url = GQualityConfig.getG(itemConfig.quality).boxPath;
            itemReward.numLb.text = rewardConfig.packShow[0][1].ToString();
            itemReward.iconLoader.url = itemConfig.icon;
            
            itemReward.onClick.Set(() =>
            {
                if (signData.days + 1 == UserSystemUtils.signMaxDays() && !signData.isTodaySign())
                {
                    return;
                }
                
                BoardResDetailLogic.show(new BoardResDetailData()
                {
                    resId = itemConfig.id,
                });
            });
        };
        model.day7Comp.rewardList.numItems = rewardArr.Length;
        
        model.day7Comp.onClick.Set(() =>
        {
            if (signData.days + 1 == UserSystemUtils.signMaxDays() && !signData.isTodaySign())
            {
                sign();
            }
        });
    }

    /// <summary>
    /// 签到
    /// </summary>
    public void sign()
    {
        var evt = EventSignData.create();
        evt.type = evt.signType();
        evt.dispatch(() =>
        {
            if (evt.code == ErrorCode.ERROR_CODE_OK)
            {
                refreshUI();
                BoardRewardGetLogic.show(new BoardRewardGetData()
                {
                    rewardList = evt.rewardList
                });
            }
            else
            {
                TopTextInfoLogic.show(evt.message);
            }
        });
    }
}