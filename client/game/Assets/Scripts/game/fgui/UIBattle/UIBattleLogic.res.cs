public partial class UIBattleLogic : BaseLogic
{
    /// <summary>
    /// 刷新资源
    /// </summary>
    public void refreshRes()
    {
        refreshSoul();
        
        refreshAd();
    }

    /// <summary>
    /// 刷新灵魂球
    /// </summary>
    public void refreshSoul()
    {
        model.contentComp.soulComp.numLb.text = DYBattleData.shareData().soulBallNum.ToString();
    }

    /// <summary>
    /// 刷新广告
    /// </summary>
    public void refreshAd()
    {
        model.contentComp.adComp.icon = GItemConfig.getG(EnumResType.adTicket).icon1;
        model.contentComp.adComp.numLb.text = ResSystemUtils.getResCount(EnumResType.adTicket).ToString();
    }
}