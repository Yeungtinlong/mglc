/// <summary>
/// 商店数据
/// </summary>
public static partial class UserSystemUtils
{
    /// <summary>
    /// 重置今日数据
    /// </summary>
    public static void resetShopDayData()
    {
        var shopData = GPlayer.data.user.shopData;
        shopData.shopItemDict.Clear();
        shopData.dayReward = 0;
        
        initShopRedPoint();
    }
    
    /// <summary>
    /// 商品购买
    /// </summary>
    /// <param name="id"></param>
    public static void shopBuy(EventShopBuyData evt)
    {
        var id = evt.id;
        var shopConfig = GShopConfig.getG(id);
        if (shopConfig == null)
        {
            evt.code = ErrorCode.ERROR_CODE_PARAM_INVALID;
            evt.message = "商品不存在";
            return;
        }
        
        var shopItemData = getShopItemData(id);
        
        // 是否已售罊
        if (shopItemData.buyCount >= shopConfig.maxCount)
        {
            evt.code = ErrorCode.ERROR_CODE_PARAM_INVALID;
            evt.message = "商品已售罊";
            return;
        }
        
        // 判断资源是否足够
        if (shopConfig.currencytype == EnumCurrencyType.diamond)
        {
            var result = ResSystemUtils.resUpdate(EnumCurrencyType.diamond, -shopConfig.price);
            if (!result)
            {
                evt.code = ErrorCode.ERROR_CODE_RES_NOT_ENOUGH;
                evt.message =  GLanguageConfig.getText("zuanshibuzu");
                return;
            }
        }
        
        // 发奖
        var rewardEvt = EventSendRewardData.create();
        rewardEvt.rewardConfigId = shopConfig.reward;
        rewardEvt.dispatch();
        
        evt.rewardList = rewardEvt.rewardList;
        
        // 更新商品数据
        shopItemData.buyCount += 1;
        
        updateAchievementPro(AchievementType.buyShop);
    }

    /// <summary>
    /// 每日奖励
    /// </summary>
    /// <param name="evt"></param>
    public static void dayReward(EventShopBuyData evt)
    {
        var shopData = GPlayer.data.user.shopData;
        if (shopData.dayReward == 1)
        {
            evt.code = ErrorCode.ERROR_CODE_PARAM_INVALID;
            evt.message = "商品已售罊";
            return;
        }
        
        GPlayer.data.user.shopData.dayReward = 1;
        
        // 发奖
        var rewardEvt = EventSendRewardData.create();
        rewardEvt.rewardConfigId = getDayRewardId();
        rewardEvt.dispatch();
        
        evt.rewardList = rewardEvt.rewardList;
        
        initShopRedPoint();
        
        updateAchievementPro(AchievementType.buyShop);
    }
    
    /// <summary>
    /// 获取单个商品数据
    /// </summary>
    /// <param name="id"></param>
    /// <returns></returns>
    public static ShopItemData getShopItemData(int id)
    {
        var shopData = GPlayer.data.user.shopData;
        var shopItemDict = shopData.shopItemDict;
        
        // 更新商品数据
        if (!shopItemDict.TryGetValue(id, out var shopItemData))
        {
            shopItemData = new ShopItemData()
            {
                id = id,
                buyCount = 0,
            };
            shopItemDict.Add(id, shopItemData);
        }

        return shopItemData;
    }
    
    /// <summary>
    /// 商品每日奖励Id
    /// </summary>
    /// <returns></returns>
    public static int getDayRewardId()
    {
        return 100001;
    }

    /// <summary>
    /// 商店红点
    /// </summary>
    public static void initShopRedPoint()
    {
        var count = 0;

        if (isShopDayRewardCanReceive())
        {
            count = 1;
        }

        getRedPosition(GRedPointType.MainShop).redPointNum = count;
    }

    /// <summary>
    /// 每日奖励是否可领取
    /// </summary>
    /// <returns></returns>
    public static bool isShopDayRewardCanReceive()
    {
        return GPlayer.data.user.shopData.dayReward == 0;
    }
}