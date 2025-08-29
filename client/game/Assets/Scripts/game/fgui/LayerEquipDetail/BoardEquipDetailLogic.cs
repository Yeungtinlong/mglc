/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System.Collections.Generic;
using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class BoardEquipDetailData : IShowData
{
    //装备数据
    public EquipData _equipData;

    //是否隐藏升级按钮
    public bool isHideUpgradeBtn;
}

public partial class BoardEquipDetailLogic : BaseLogic
{
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        model.equipDetailComp.gBtn.visible = !showData.isHideUpgradeBtn;
        model.equipDetailComp.strengthenBtn.onClick.Set(() =>
        {
            var equipList = new List<EquipData> {showData._equipData};
            LayerEquipStrengthenLogic.show(new LayerEquipStrengthenData()
            {
                equipList = equipList
            });
            dispose();
        });
    }

    public override void onRefreshData()
    {
        base.onRefreshData();
        refreshUI();
    }

    private void refreshUI()
    {
        model.equipDetailComp.logic.refreshUI(0, 0, showData._equipData);
        if (showData.isHideUpgradeBtn)
        {
            model.equipDetailComp.strengthenBtn.visible = false;
        }
    }
}