public partial class BoardResDetailData : IShowData
{
    public int resId;
}
public partial class BoardResDetailLogic : BaseLogic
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
    /// 刷新界面
    /// </summary>
    public void refreshUI()
    {
        var itemConfig = GItemConfig.getG(showData.resId);
        var qualityConfig = GQualityConfig.getG(itemConfig.quality);
        
        model.titleLb.text = GLanguageConfig.getText(itemConfig.name);
        model.bgLoader.url = qualityConfig.boxPath;
        model.iconLoader.url = itemConfig.icon;
        model.descLb.text = GLanguageConfig.getText(itemConfig.desc);
    }
}