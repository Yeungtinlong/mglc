using System;
using ShineEngine;

public partial class BoardBattlePauseData : IShowData
{
}
public partial class BoardBattlePauseLogic : BaseLogic
{
    public override void onShow()
    {
        base.onShow();
        
        model.titleLb.text = GLanguageConfig.getText("zanting");
        model.rewardDescLb.text = GLanguageConfig.getText("jiangli");
        model.damageRankLb.text = GLanguageConfig.getText("shanghaipaihang");
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        
        // 继续游戏
        model.continueBtn.onClick.Set(() =>
        {
            UIBattleNewLogic.logic.continueBattle();
            dispose();
        });
        
        // 回到主界面
        model.mainBtn.onClick.Set(() =>
        {
            DYBattleData.shareData().exit = true;
            UIBattleNewLogic.logic.exitBattle();
            dispose();
            MainC.audio.playMusic(AudioUtils.bgmMusic, true);
        });
        
        // 设置
        model.settingBtn.onClick.Set(() =>
        {
            TopTextInfoLogic.show(ConstantUtils.funcNoOpenTxt);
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
        var rankList = AdventureSystemUtils.getDamageDataList();
        var totalVal = 0F;
        for (int i = 0; i < rankList.Count; i++)
        {
            var itemData = rankList[i];
            totalVal += itemData.val;
        }
        
        // 伤害排行
        refreshRankUI(rankList, totalVal);
        
        // 刷新奖励
        refreshRewardUI();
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
            var itemConfig = GItemConfig.getG(rewardList[index].rewardResId);
            itemReward.bgLoader.url = GQualityConfig.getG(itemConfig.quality).boxPath;
            itemReward.iconLoader.url = itemConfig.icon;
            itemReward.numLb.text = rewardList[index].rewardNum.ToString();
            itemReward.pieceImg.visible = EnumResType.isHeroPiece(rewardList[index].rewardResId);
        };
        model.rewardList.numItems = rewardList.Count;
    }
    
    /// <summary>
    /// 伤害排行
    /// </summary>
    public void refreshRankUI(SList<BattleDamageStatItem> rankList, float totalVal)
    {
        if (rankList.Count == 0) return;
        
        var firstVal = 0F;

        var num = Math.Min(3, rankList.Count);
        rankList = rankList.subList(0, num);
        model.rankList.itemRenderer = (index, item) =>
        {
            var itemRank = item as ItemBattleDamageRank;
            var rankData = rankList[index];
            var damageVal = rankData.val;
            itemRank.rankController.selectedIndex = index;

            var npcType = rankData.npcId / 10000;
            var id = rankData.npcId % 10000;
            if (npcType == NPCType.hero)
            {
                var heroConfig = GHeroConfig.getG(id);
                itemRank.nameLb.text = (index + 1) + "." + GLanguageConfig.getText(heroConfig.name);
                itemRank.iconLoader.url = GModelConfig.getG(heroConfig.model).icon;
            }
            else if (npcType == NPCType.turret)
            {
                var turretConfig = GTurretConfig.getG(id);
                itemRank.nameLb.text = (index + 1) + "." + GLanguageConfig.getText(turretConfig.name);
                itemRank.iconLoader.url = GModelConfig.getG(turretConfig.model).icon;
            }
            
            itemRank.val1Lb.text = ((int) damageVal).ToString();
            itemRank.val2Lb.text = ((damageVal / totalVal * 100)).ToString("F1") + "%";
            if (index == 0)
            {
                firstVal = damageVal;
                itemRank.proImg.fillAmount = 1;
            }
            else
            {
                itemRank.proImg.fillAmount = damageVal / firstVal;
            }
        };
        model.rankList.numItems = rankList.Count;
    }
}