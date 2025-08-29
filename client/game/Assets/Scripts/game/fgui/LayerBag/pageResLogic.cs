/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class pageResLogic : ItemLogic
{
    public override void onShow()
    {
        // Ctrl.log("[pageRes] model 显示完成 ...");
    }
    
    public void refreshUI()
    {
        var resList = ResSystemUtils.getAllBagRes();
        model.resList.itemRenderer = (index, item) =>
        {
            var resData = resList[index];
            (item as ItemRes)?.logic.refreshUI(resData);
            (item as ItemRes).redPoint.visible = resData.isShowRedPoint();
        };
        model.resList.numItems = resList.Count;
    }
}