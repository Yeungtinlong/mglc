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
        
        DYBattleData.shareData().ui2SceneAction?.Invoke(new UI2SceneParam()
        {
            type = UI2SceneType.enterGame
        });
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();

        // 功能按钮
        initFuncBtnData();
        onFuncBtnBindUIEvent();
        
        // 章节
        onChapterBindUIEvent();
        
        // 售票处(体力)
        model.energyComp.addBtn.onClick.Set(() =>
        {
            BoardTicketShopLogic.show();
        });
        
        // 测试
        onTestBindUIEvent();
    }

    public override void onRefreshData()
    {
        base.onRefreshData();

        // 刷新资源
        refreshResUI();
        
        // 章节
        refreshChapterUI();
        playEntryChapterAni();
        
        // 功能按钮
        refreshLeftFuncBtnList();
        refreshRightFuncBtnList();
    }

    public void hideHandle()
    {
        hideEntryAniItem();
    }
}