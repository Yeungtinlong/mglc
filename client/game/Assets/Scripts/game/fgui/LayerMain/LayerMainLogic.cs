using ShineEngine;

public partial class LayerMainData : IShowData
{

}
public partial class LayerMainLogic : BaseLogic
{
    private static LayerMainLogic _logic;
    public static LayerMainLogic logic => _logic;
    
    public override void onShow()
    {
        base.onShow();
        _logic = this;
        
        config.isCenter = true;
        config.isNotFullScreen = false;
        
        model.topGra.visible = false;
        model.bottomGra.visible = false;
        model.bottom1Gra.visible = false;
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();

        // 功能按钮
        initFuncBtnData();
        onFuncBtnBindUIEvent();
    }

    public override void onRefreshData()
    {
        base.onRefreshData();

        // 刷新资源
        refreshResUI();
        
        // 功能按钮
        refreshLeftFuncBtnList();
        refreshRightFuncBtnList();
    }

    /// <summary>
    /// 资源更新
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    public void onResUpdate(EventResUpdateData evt)
    {
        if (evt.resId == EnumResType.gold)
        {
            refreshGoldUI();
        }
        else if (evt.resId == EnumResType.diamond)
        {
            refreshDiamondUI();
        }
        else if (evt.resId == EnumResType.adTicket)
        {
            refreshAdTicketUI();
        }
        else if (evt.resId == EnumResType.energy)
        {
            model.energyComp.logic.refreshUI();
        }
    }
}