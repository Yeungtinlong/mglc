/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class ItemEquipLogic : ItemLogic
{
    public EquipData _equipData;
    
    public override void onShow()
    {
        // Ctrl.log("[Itemequip] model 显示完成 ...");
    }

    public void refreshUI(EquipData equipData, bool isShowHead = false)
    {
        _equipData = equipData;
        var equipConfig = GEquipmentConfig.getG(equipData.configId);

        model.qualityLoader.url = GUnitQualityConfig.getG(equipConfig.quality).frame;
        model.iconLoader.url = equipConfig.icon;
        model.nameLb.text = equipConfig.name;
        model.levelLb.visible = equipData.level > 0;
        model.levelLb.setTextParams( equipData.level.ToString());
        
        if (isShowHead && equipData.heroId > 0)
        {
            var unitConfig = GUnitConfig.getG(equipData.heroId);
            model.headGroup.visible = true;
            model.headLoader.url = unitConfig.head;
        }
        else
        {
            model.headGroup.visible = false;
        }
    }
}