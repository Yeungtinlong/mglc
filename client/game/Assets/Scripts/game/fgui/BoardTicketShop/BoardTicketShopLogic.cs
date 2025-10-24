/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;

public partial class BoardTicketShopData : IShowData
{

}
public partial class BoardTicketShopLogic : BaseLogic
{
    public override void onShow()
    {
        base.onShow();
        
        model.titleLb.text = GLanguageConfig.getText("shoupiaochu");
    }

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
        var shopList = GShopConfigEx.shopTypeMap[1];

        model.shopList.itemRenderer = (index, item) => { 
            var itemShop = item as ItemTicketShop;
            var shopConfig = shopList[index];
            var shopItemData = UserSystemUtils.getShopItemData(shopConfig.id);
            var rewardConfig = GRewardConfig.getG(shopConfig.reward);
            itemShop.iconLoader.url = GItemConfig.getG(rewardConfig.pack[0][0]).icon;
            itemShop.numLb.text = rewardConfig.pack[0][1].ToString();

            var selectIndex = 3;
            if (shopConfig.share == 1)
            {
                if (shopItemData.buyCount < shopConfig.share)
                {
                    selectIndex = 2;
                    itemShop.shareBtn.title = GLanguageConfig.getText("mianfei");
                    itemShop.shareBtn.gInfo.EnsureBoundsCorrect();
                }
                else if (shopItemData.buyCount < shopConfig.maxCount)
                {
                    var leftCount = shopConfig.maxCount - shopItemData.buyCount;
                    itemShop.adBtn.priceLb.text = leftCount <= 1 ? GLanguageConfig.getText("mianfei") : 
                        GLanguageConfig.getText("mianfei") + $"({leftCount})";
                    selectIndex = 1;
                    itemShop.adBtn.gInfo.EnsureBoundsCorrect();
                }
            }
            else if (shopItemData.buyCount < shopConfig.maxCount)
            {
                var leftCount = shopConfig.maxCount - shopItemData.buyCount;
                selectIndex = 0;
                itemShop.diamondBtn.iconLoader.url = GItemConfig.getG(EnumResType.diamond).icon1;
                itemShop.diamondBtn.priceLb.text = leftCount == 1 ? shopConfig.price + "" : 
                    shopConfig.price + $"({leftCount})";
                itemShop.diamondBtn.gInfo.EnsureBoundsCorrect();
            }
            itemShop.btnController.selectedIndex = selectIndex;
            itemShop.overBtn.priceLb.text = GLanguageConfig.getText("yishouqing");
            
            // 钻石
            itemShop.diamondBtn.onClick.Set(() => { 
                BoardTicketBuyLogic.show(new BoardTicketBuyData()
                {
                    shopId = shopConfig.id
                });
            });
            
            // 广告
            itemShop.adBtn.onClick.Set(() => { 
                BoardTicketBuyLogic.show(new BoardTicketBuyData()
                {
                    shopId = shopConfig.id
                });
            });
            
            // 广告
            itemShop.shareBtn.onClick.Set(() => { 
                BoardTicketBuyLogic.show(new BoardTicketBuyData()
                {
                    shopId = shopConfig.id
                });
            });
        };
        model.shopList.numItems = shopList.Count;
    }

    [BindSysEvent]
    public void on(EventShopBuyData evt)
    {
        if (evt.code == ErrorCode.ERROR_CODE_OK && evt.isBuy())
        {
            refreshUI();
        }
    }
}