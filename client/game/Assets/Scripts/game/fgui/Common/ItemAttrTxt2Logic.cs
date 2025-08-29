/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class ItemAttrTxt2Logic : ItemLogic
{
    public override void onShow()
    {
        // Ctrl.log("[ItemAttrTxt2] model 显示完成 ...");
    }

    public void showInfo(string attr,string val)
    {
        model.attrLb.text = attr+":";
        model.valLb.text = val;
    }
}