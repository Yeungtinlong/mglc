/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class ItemEquipStrenthtenResLogic : ItemLogic
{
    public EquipData _equipData;
    
    public override void onShow()
    {
        // Ctrl.log("[ItemEquipStrenthtenRes] model 显示完成 ...");
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        model.subtractBtn.onClick.Set((context) =>
        {
            // 资源
            if (model.typeContrlller.selectedIndex == 1)
            {
                context.StopPropagation();
                MainC.audio.playSound(AudioUtils.uiClickSound);
                LayerEquipStrengthenLogic.instince.subtractSpiritStoneNum();
            }
        });
    }

    public void refreshUI(int index, EquipData equipData)
    {
        if (index == 0 && equipData == null)
        {
            refreshRes();
        }
        else
        {
            _equipData = equipData;
            refreshEquip(equipData);
        }
    }

    /// <summary>
    /// 刷新资源
    /// </summary>
    private void refreshRes()
    {
        model.typeContrlller.selectedIndex = 1;
        var resData = new ResData()
        {
            resID = GResType.SpiritStone,
            count = ResSystemUtils.getResCount(GResType.SpiritStone)
        };
        model.resComp.logic.refreshUI(resData);
    }

    /// <summary>
    /// 刷新装备
    /// </summary>
    private void refreshEquip(EquipData equipData)
    {
        model.typeContrlller.selectedIndex = 0;
        model.stateController.selectedIndex = 0;
        model.equipComp.logic.refreshUI(equipData);
    }
}