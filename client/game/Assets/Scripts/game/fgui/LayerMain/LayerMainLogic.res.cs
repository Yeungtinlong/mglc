public partial class LayerMainLogic : BaseLogic
{
    public void onResBindUIEvent()
    {
        // 钻石
        model.contentComp.diamondComp.onClick.Set(() =>
        {
            AudioUtils.playClickSound();
            LayerGameLogic.gotoPanel(WayGoType.navShop);
        });  
        
        // 金币
        model.contentComp.goldComp.onClick.Set(() =>
        {
            AudioUtils.playClickSound();
            LayerGameLogic.gotoPanel(WayGoType.navShop);
        });  
        
        // 售票处(体力)
        model.contentComp.energyComp.onClick.Set(() =>
        {
            AudioUtils.playClickSound();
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
        model.contentComp.goldComp.resComp.iconLoader.url = GItemConfig.getG(EnumResType.gold).icon1;
        model.contentComp.goldComp.resComp.numLb.text = NumberExtension.ToLargeNum(ResSystemUtils.getResCount(EnumResType.gold));
    }

    /// <summary>
    /// 刷新钻石
    /// </summary>
    public void refreshDiamondUI()
    {
        model.contentComp.diamondComp.resComp.iconLoader.url = GItemConfig.getG(EnumResType.diamond).icon1;
        model.contentComp.diamondComp.resComp.numLb.text = NumberExtension.ToLargeNum(ResSystemUtils.getResCount(EnumResType.diamond));
    }
    
    /// <summary>
    /// 免广告券
    /// </summary>
    public void refreshAdTicketUI()
    {
    }

    /// <summary>
    /// 更新总星数
    /// </summary>
    public void refreshStarUI()
    {
        model.contentComp.starNumLb.text = AdventureSystemUtils.totalStarCount.ToString();
    }
}