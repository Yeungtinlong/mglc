/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class ItemHeroInfoEquip1Logic : ItemLogic
{
    public EquipData _equipData;
    public void refreshUI(EquipData equipData)
    {
        _equipData = equipData;
        model.selected = false;
        model.powerController.selectedIndex = 0;
        model.equipComp.logic.refreshUI(equipData);
    }
}