public partial class BoardTicketBuyData : IShowData
{
    // 商品Id
    public int shopId;
}
public partial class BoardTicketBuyLogic : BaseLogic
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
    /// 刷新UI
    /// </summary>
    public void refreshUI()
    {
        var shopConfig = GShopConfig.getG(showData.shopId);
    
        var shopItemData = UserSystemUtils.getShopItemData(shopConfig.id);
        var rewardConfig = GRewardConfig.getG(shopConfig.reward);
        var itemConfig = GItemConfig.getG(rewardConfig.pack[0][0]);
        model.iconLoader.url = itemConfig.icon;
        model.numLb.text = rewardConfig.pack[0][1].ToString();
        
        var selectIndex = 3;
        if (shopConfig.share == 1)
        {
            if (shopItemData.buyCount < shopConfig.share)
            {
                selectIndex = 2;
                model.shareBtn.title = GLanguageConfig.getText("mianfei");
                model.shareBtn.gInfo.EnsureBoundsCorrect();
            }
            else if (shopItemData.buyCount < shopConfig.maxCount)
            {
                var leftCount = shopConfig.maxCount - shopItemData.buyCount;
                model.adBtn.priceLb.text = leftCount <= 1 ? GLanguageConfig.getText("mianfei") : 
                    GLanguageConfig.getText("mianfei") + $"({leftCount})";
                selectIndex = 1;
                model.adBtn.gInfo.EnsureBoundsCorrect();
            }
        }
        else if (shopItemData.buyCount < shopConfig.maxCount)
        {
            var leftCount = shopConfig.maxCount - shopItemData.buyCount;
            selectIndex = 0;
            model.diamondBtn.iconLoader.url = GItemConfig.getG(EnumResType.diamond).icon1;
            model.diamondBtn.priceLb.text = leftCount == 1 ? shopConfig.price + "" : 
                shopConfig.price + $"({leftCount})";
            model.diamondBtn.gInfo.EnsureBoundsCorrect();
        }
        model.btnController.selectedIndex = selectIndex;
        model.overBtn.priceLb.text = GLanguageConfig.getText("yishouqing");
        
        // 钻石
        model.diamondBtn.onClick.Set(() => { 
            shopBuy(shopConfig);
        });
        
        // 广告
        model.adBtn.onClick.Set(() => { 
            shopBuy(shopConfig);
        });
        
        // 广告
        model.shareBtn.onClick.Set(() => { 
            shopBuy(shopConfig);
        });

        model.titleLb.text = GLanguageConfig.getText(itemConfig.name);
        model.descLb.text = GLanguageConfig.getText(itemConfig.desc);
    }
    
    /// <summary>
    /// 购买商品
    /// </summary>
    /// <param name="shopConfig"></param>
    public void shopBuy(GShopConfig shopConfig)
    {
        var shopEvt = EventShopBuyData.create();
        shopEvt.type = 1;
        shopEvt.id = shopConfig.id;
        shopEvt.dispatch(() =>
        {
            if (shopEvt.code == ErrorCode.ERROR_CODE_OK)
            {
                BoardRewardGetLogic.show(new BoardRewardGetData()
                {
                    rewardList = shopEvt.rewardList,
                });
                refreshUI();
            }
            else
            {
                TopTextInfoLogic.show(shopEvt.message);
            }
        });
    }
}