/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class pagePieceLogic : ItemLogic
{
    public override void onShow()
    {
        // Ctrl.log("[pagePiece] model 显示完成 ...");
    }
    
    public void refreshUI()
    {
        var pieceList = ResSystemUtils.getAllBagPiece();
        model.pieceList.itemRenderer = (index, item) =>
        {
            var resData = pieceList[index];
            (item as ItemRes)?.logic.refreshUI(resData);
            (item as ItemRes).redPoint.visible = resData.isShowRedPoint();
        };
        model.pieceList.numItems = pieceList.Count;
    }
}