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
        
        initShopRedPoint();
    }
    
    /// <summary>
    /// 商品购买
    /// </summary>
    /// <param name="id"></param>
    public static void shopBuy(int id)
    {
        var shopData = GPlayer.data.user.shopData;
        var shopItemDict = shopData.shopItemDict;
        
        // 是否已售罊

        // 判断资源是否足够

        // 发奖

        // 更新商品数据
        var shopItemData = getShopItemData(id);
        shopItemData.buyCount += 1;

        if (id == getShopDayRewardId())
        {
            initShopRedPoint();
        }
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
    public static int getShopDayRewardId()
    {
        return 1;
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

        getRedPosition(GRedPointType.Shop).redPointNum = count;
    }

    /// <summary>
    /// 每日奖励是否可领取
    /// </summary>
    /// <returns></returns>
    public static bool isShopDayRewardCanReceive()
    {
        var id = getShopDayRewardId();
        var shopItemData = getShopItemData(id);
        return shopItemData.buyCount == 0;
    }
}