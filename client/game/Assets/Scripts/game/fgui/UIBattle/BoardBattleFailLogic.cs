/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class BoardBattleFailData : IShowData
{

}
public partial class BoardBattleFailLogic : BaseLogic
{
    public override void onShow()
    {
        base.onShow();
        
        model.rewardDescLb.text = GLanguageConfig.getText("yihuodejiangli");
        model.retryBtn.iconLoader.url = GItemConfig.getG(EnumResType.energy).icon1;
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        
        // 分享
        model.shareBtn.onClick.Set(() =>
        {
            GPlayer.data.user.battleShareCount += 1;
            var rewardList = AdventureSystemUtils.getLevelPauseReward(AdventureSystemUtils.curLevelId);
            DYBattleData.shareData().rewardList.addAll(rewardList);
            refreshUI();
        });
        
        // 重试本关
        model.retryBtn.onClick.Set(onRetry);
        
        // 退出
        model.exitBtn.onClick.Set(() => {
            UIBattleNewLogic.logic.exitBattle();
            dispose();    
        });
    }

    public override void onRefreshData()
    {
        base.onRefreshData();
        
        refreshUI();
    }

    /// <summary>
    /// 刷新UI
    /// </summary>
    public void refreshUI()
    {
        refreshRewardUI();
        
        // 分享
        var shareLeftCount = GConstant.LevelShareMax - GPlayer.data.user.battleShareCount;
        model.shareController.selectedIndex = shareLeftCount <= 0 ? 0 : 1;
        if (shareLeftCount > 0)
        {
            model.leftNumLb.text = GLanguageConfig.getText("shengyucishu");
            model.leftNumLb.setTextParams(shareLeftCount + "/" + GConstant.LevelShareMax);
        }
    }
    
    /// <summary>
    /// 刷新奖励
    /// </summary>
    public void refreshRewardUI()
    {
        var rewardList = DYBattleData.shareData().rewardList;
        model.rewardList.itemRenderer = (index, item) =>
        {
            var itemReward = item as ItemReward;
            var rewardData = rewardList[index];
            var itemConfig = GItemConfig.getG(rewardData.rewardResId);
            itemReward.bgLoader.url = GQualityConfig.getG(itemConfig.quality).boxPath;
            itemReward.iconLoader.url = itemConfig.icon;
            itemReward.numLb.text = rewardList[index].rewardNum.ToString();
            itemReward.pieceImg.visible = EnumResType.isHeroPiece(rewardData.rewardResId);
        };
        model.rewardList.numItems = rewardList.Count;
    }
    
    /// <summary>
    /// 重试
    /// </summary>
    public void onRetry()
    {
        // 战斗进行中
        if (DYBattleData.shareData().isUIBattleStart)
        {
            TopTextInfoLogic.show(ConstantUtils.battleingTxt);
            return;
        }

        var energyCount = GConstant.UseTicketNum;
        if (!UserSystemUtils.isEnergyEnough(energyCount))
        {
            TopTextInfoLogic.show(GLanguageConfig.getText("chepiaobuzu"));
            return;
        }
        
        dispose();
        LayerMainLogic.logic.startBattle();
    }
}