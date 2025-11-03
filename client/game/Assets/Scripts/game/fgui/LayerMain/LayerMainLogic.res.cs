public partial class LayerMainLogic : BaseLogic
{
    public void onResBindUIEvent()
    {
        // 钻石
        model.diamondComp.onClick.Set(() =>
        {
            TopTextInfoLogic.show("钻石前往商店");
        });  
        
        // 金币
        model.goldComp.onClick.Set(() =>
        {
            TopTextInfoLogic.show("金币前往商店");
        });  
        
        // 售票处(体力)
        model.energyComp.onClick.Set(() =>
        {
            BoardTicketShopLogic.show();
        });
    }
    
    /// <summary>
    /// 刷新资源
    /// </summary>
    public void refreshResUI()
    {
        refreshGoldUI();
        refreshDiamondUI();
        refreshAdTicketUI();
        refreshStarUI();
    }

    /// <summary>
    /// 刷新金币
    /// </summary>
    public void refreshGoldUI()
    {
        model.goldComp.resComp.iconLoader.url = GItemConfig.getG(EnumResType.gold).icon1;
        model.goldComp.resComp.numLb.text = NumberExtension.ToLargeNum(ResSystemUtils.getResCount(EnumResType.gold));
    }

    /// <summary>
    /// 刷新钻石
    /// </summary>
    public void refreshDiamondUI()
    {
        model.diamondComp.resComp.iconLoader.url = GItemConfig.getG(EnumResType.diamond).icon1;
        model.diamondComp.resComp.numLb.text = NumberExtension.ToLargeNum(ResSystemUtils.getResCount(EnumResType.diamond));
    }
    
    /// <summary>
    /// 免广告券
    /// </summary>
    public void refreshAdTicketUI()
    {
        model.adComp.iconLoader.url = GItemConfig.getG(EnumResType.adTicket).icon1;
        model.adComp.numLb.text = NumberExtension.ToLargeNum(ResSystemUtils.getResCount(EnumResType.adTicket));
    }

    /// <summary>
    /// 更新总星数
    /// </summary>
    public void refreshStarUI()
    {
        model.starComp.iconLoader.url = "ui://qqeb7ivjgaj6oy1oke";
        model.starComp.numLb.text = AdventureSystemUtils.totalStarCount.ToString();
    }
}