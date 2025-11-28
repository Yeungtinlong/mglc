public partial class LayerMainLogic : BaseLogic
{
    public void onFuncBtnBindUIEvent()
    {
        // 游戏圈
        model.contentComp.yxqBtn.onClick.Set(() =>
        {
            TopTextInfoLogic.show("暂未开启");
        });
        
        // 邀请有礼
        model.contentComp.yqyxBtn.onClick.Set(() =>
        {
            TopTextInfoLogic.show("暂未开启");
        });
        
        // 排行榜
        model.contentComp.rankBtn.onClick.Set(() =>
        {
            TopTextInfoLogic.show("暂未开启");
        });
        
        // 排行榜
        model.contentComp.rcBtn.onClick.Set(() =>
        {
            BoardTaskLogic.show();
        });
        
        // 争霸赛
        model.contentComp.zbsBtn.onClick.Set(() =>
        {
            TopTextInfoLogic.show("暂未开启");
        });
        
        // 超值豪礼
        model.contentComp.czhlBtn.onClick.Set(() =>
        {
            TopTextInfoLogic.show("暂未开启");
        });
    }
}