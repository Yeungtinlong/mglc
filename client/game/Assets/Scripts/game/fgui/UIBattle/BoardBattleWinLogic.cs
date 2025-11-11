public partial class BoardBattleWinData : IShowData
{

}
public partial class BoardBattleWinLogic : BaseLogic
{
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        
        // 分享
        model.shareBtn.onClick.Set(() =>
        {
            var rewardList = AdventureSystemUtils.getLevelWinReward(AdventureSystemUtils.curLevelId);
            DYBattleData.shareData().rewardList.addAll(rewardList);
            model.rewardComp.logic.refreshUI();
            
            model.shareController.selectedIndex = 0;
        });
        
        // 确定
        model.okBtn.onClick.Set(dispose);
    }

    public override void onShow()
    {
        base.onShow();

        model.shareBtn.title = GLanguageConfig.getText("fenxiangshuangbei");
        model.okBtn.title = GLanguageConfig.getText("queren");
    }

    public override void onRefreshData()
    {
        base.onRefreshData();

        refreshUI();
    }

    /// <summary>
    /// 刷新界面
    /// </summary>
    public void refreshUI()
    {
        // 伤害排行
        model.damageRankComp.logic.refreshUI();

        // 奖励
        model.rewardComp.logic.refreshUI();
        
        // 分享
        model.shareController.selectedIndex = GPlayer.data.user.battleShareCount >= GConstant.LevelShareMax ? 0 : 1;

        // 星星
        var starCount = DYBattleData.shareData().starCount;
        model.star1Img.visible = starCount >= 1;
        model.star2Img.visible = starCount >= 2;
        model.star3Img.visible = starCount >= 3;
    }

    public override void onDispose()
    {
        base.onDispose();
        
        var rewardList = DYBattleData.shareData().rewardList;
        if (rewardList.Count > 0)
        {
            var rewardEvt = EventSendRewardData.create();
            rewardEvt.rewardList = rewardList;
            rewardEvt.dispatch();
        }
           
        var resultEvt = EventBattleResultData.create();
        resultEvt.mode = EnumBattleMode.level;
        resultEvt.dispatch();
        
        dispose();
            
        UIBattleNewLogic.logic.exitBattle();
    }
}