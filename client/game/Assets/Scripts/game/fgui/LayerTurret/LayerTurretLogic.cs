public partial class LayerTurretData : IShowData
{
}
public partial class LayerTurretLogic : BaseLogic
{
    private static LayerTurretLogic _logic;
    public static LayerTurretLogic logic => _logic;
    
    public override void onShow()
    {
        base.onShow();
        _logic = this;

        model.levelBtn.levelDescLb.text = GLanguageConfig.getText("suijishengji");
    }

    public override void onRefreshData()
    {
        base.onRefreshData();
        
        refreshUI();

        refreshResUI();
    }

    /// <summary>
    /// 刷新UI
    /// </summary>
    public void refreshUI()
    {
        var turretIdList = GTurretConfigEx.turretIdList;
    
        model.turretList.itemRenderer = (index, item) =>
        {
            var turretConfig = GTurretConfig.getG(turretIdList[index]);
            var modelConfig = GModelConfig.getG(turretConfig.model);
            var itemTurretData = UserSystemUtils.getTurretItemData(turretConfig.id);
            var itemTurret = item as ItemTurret;
            itemTurret.iconLoader.url = modelConfig.icon1;
            itemTurret.levelLb.text = ConstantUtils.turretLevelTxt;
            itemTurret.levelLb.setTextParams(itemTurretData.level.ToString());
            itemTurret.stateController.selectedIndex = 1;
        };
        model.turretList.numItems = turretIdList.Count;
        
        var totalLevel = UserSystemUtils.getTurretTotalLevel();
        model.levelLb.text = GLanguageConfig.getText("fangyutazongdengji");
        model.levelLb.setTextParams(totalLevel.ToString());
        if (totalLevel >= UserSystemUtils.getMaxTotalTurretLevel())
        {
            model.levelBtn.visible = false;
        }
        else
        {
            model.levelBtn.visible = true;
            model.levelBtn.numLb.text = UserSystemUtils.getTurrentLevelCostResCount(totalLevel).ToString();
        }
    }

    /// <summary>
    /// 刷新资源
    /// </summary>
    public void refreshResUI()
    {
        model.goldComp.logic.refreshUI(EnumResType.gold);
    }
}