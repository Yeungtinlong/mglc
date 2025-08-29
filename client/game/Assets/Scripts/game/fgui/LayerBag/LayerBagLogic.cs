/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class LayerBagData : IShowData
{

}
public partial class LayerBagLogic : BaseLogic
{
    public override void onShow()
    {
        // Ctrl.log("[LayerBag] model 显示 ...");
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        config.isNotFullScreen = true;
        model.backBtn.onClick.Set(dispose);
        
        model.navController.onChanged.Set(refreshUI);
    }

    private void refreshUI()
    {
        var selectedIndex = model.navController.selectedIndex;
        if (selectedIndex == 0)
        {
            refreshResPage();
        } 
        else if (selectedIndex == 1)
        {
            refreshPiecePage();
        }

        var resNavBtn = (ItemHeroInfoNavButton) model.navList.GetChild("res");
        resNavBtn.redPoint.visible = ResSystemUtils.isShowBagResRedPoint();
        
        var pieceNavBtn = (ItemHeroInfoNavButton) model.navList.GetChild("piece");
        pieceNavBtn.redPoint.visible = ResSystemUtils.isShowBagPieceRedPoint();
    }


    public override void onRefreshData()
    {
        base.onRefreshData();
        refreshUI();
    }
    

    /// <summary>
    /// 刷新资源页面
    /// </summary>
    private void refreshResPage()
    {
        var resPage = (pageRes) model.pageList.GetChild("res");
        resPage.logic.refreshUI();
    }
    
    
    /// <summary>
    /// 刷新碎片页面
    /// </summary>
    private void refreshPiecePage()
    {
        var piecePage = (pagePiece) model.pageList.GetChild("piece");
        piecePage.logic.refreshUI();
    }
    
    /// <summary>
    /// 刷新红点
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    private void onEventRefreshRedPoint(EventRefreshRedPointData evt)
    {
        if (evt.redPointId == GRedPointType.BagEntry)
        {
            refreshUI();
        }
    }
}