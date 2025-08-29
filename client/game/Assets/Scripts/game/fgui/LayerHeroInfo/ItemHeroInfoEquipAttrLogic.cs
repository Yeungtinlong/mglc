/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using System.Collections.Generic;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class ItemHeroInfoEquipAttrLogic : ItemLogic
{
    public override void onShow()
    {
        // Ctrl.log("[ItemHeroInfoEquipAttr] model 显示完成 ...");
    }

    public void refreshUI(string name, List<(int, float)> valList)
    {
        model.nameLb.text = name;
        model.attrList.itemRenderer = (index, item) =>
        {
            var strValue = EquipSystemUtils.getAttrStrValue(valList[index].Item1, valList[index].Item2);
            (item as ItemHeroInfoEquipAttrText).textLb.text = $"{strValue.Item1}：{strValue.Item2}";
        };
        model.attrList.numItems = valList.Count;
        model.attrList.ResizeToFit();
    }
}