using FairyGUI;
using ShineEngine;
using UnityEngine;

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
        
        model.statDescLb.text = GLanguageConfig.getText("shanghaipaihang");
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
        model.star1Img.visible = false;
        model.star2Img.visible = false;
        model.star3Img.visible = false;
        
        playStarAni(starCount);
    }

    public void playStarAni(int star)
    {
        if (star >= 1)
        {
            playStarAni(model.star1Img);    
        }

        if (star >= 2)
        {
            addTimeOutFunc(() =>
            {
                playStarAni(model.star2Img);
            }, 250);
        }
        
        if (star >= 3)
        {
            addTimeOutFunc(() =>
            {
                playStarAni(model.star3Img);
            }, 500);
        }
    }

    public void playStarAni(GImage starImg)
    {
        starImg.visible = true;
        Tween.normal.create(0F, 1F, 125, val =>
        {
            starImg.alpha = val;
        });
        Tween.normal.create(90F, 0F, 250, val =>
        {
            starImg.rotation = val;
        });
        Tween.normal.create(3F, 1F, 250, val =>
        {
            starImg.scaleX = val;
            starImg.scaleY = val;
        });
        
        var endPos = starImg.position;
        var starPos = new Vector2(endPos.x - 60, endPos.y - 160);
        Tween.vector2.create(starPos, endPos, 250, val =>
        {
            starImg.position = val;
        });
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
        MainC.audio.playMusic(AudioUtils.bgmMusic, true);
    }
}