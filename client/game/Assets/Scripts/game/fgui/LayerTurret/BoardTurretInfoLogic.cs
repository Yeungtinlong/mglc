public partial class BoardTurretInfoData : IShowData
{
    public int turretId;
}
public partial class BoardTurretInfoLogic : BaseLogic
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
        var turretConfig = GTurretConfig.getG(showData.turretId);
        var modelConfig = GModelConfig.getG(turretConfig.model);
        model.titleLb.text = GLanguageConfig.getText(turretConfig.name);
        model.iconLoader.url = modelConfig.icon1;
        model.descLb.text = GLanguageConfig.getText(turretConfig.desc);
        
        // 对空or对地
        model.descList.itemRenderer = (index, item) =>
        {
            var itemDesc = item as ItemTurretDesc;

            var desc = "turretduidi";
            var iconUrl1 = "ui://17jkdhz6kh1le"; // 对地
            var iconUrl2 = "ui://17jkdhz6kh1lf"; // 对空
            var iconUrl = iconUrl1; // 对地
            if (turretConfig.airground == 1)
            {
                if (index == 1)
                {
                    desc = "turretduikong";
                    iconUrl = iconUrl2;
                }
            }
            else if (turretConfig.airground == 2)
            {
                desc = "turretduikong";
                iconUrl = iconUrl2;
            }
            itemDesc.descLb.text = GLanguageConfig.getText(desc);
            itemDesc.iconLoader.url = iconUrl;
        };
        model.descList.numItems = turretConfig.airground == 1 ? 2 : 1;
        
        // 属性列表
        model.attrList.itemRenderer = (index, item) =>
        { 
            var itemAttr = item as ItemTurretAttr;
            var attr = "";
            var val = "";

            if (index == 0)
            {
                attr = "伤害";
                val = "1000";
            }
            else if (index == 1)
            {
                attr = "冷却";
                val = "2.0";
            }
            else if (index == 2)
            {
                attr = "射程";
                val = "中程";
            }
            else if (index == 3)
            {
                attr = "生命";
                val = "10000";
            }
            itemAttr.attrLb.text = attr;
            itemAttr.attrValLb.text = val;
            if (index % 2 == 0)
            {
                itemAttr.bg1Img.visible = false;
                itemAttr.bg2Img.visible = true;
            }
            else
            {
                itemAttr.bg1Img.visible = true;
                itemAttr.bg2Img.visible = false;
            }
        };
        model.attrList.numItems = 4;
    }
}