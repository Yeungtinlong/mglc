using System;
using ShineEngine;

public partial class BoardBattlePauseData : IShowData
{
}
public partial class BoardBattlePauseLogic : BaseLogic
{
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();

        config.isNotFullScreen = false;
        
        // 继续游戏
        model.continueBtn.onClick.Set(() =>
        {
            UIBattleLogic.logic.continueBattle();
            dispose();
        });
        
        // 回到主界面
        model.mainBtn.onClick.Set(() =>
        {
            UIBattleLogic.logic.exitBattle();
            dispose();
        });
        
        // 设置
        model.settingBtn.onClick.Set(() =>
        {
            TopTextInfoLogic.show(ConstantUtils.funcNoOpen);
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
        var rankList = getDamageDataList();
        var totalVal = 0F;
        for (int i = 0; i < rankList.Count; i++)
        {
            var itemData = rankList[i];
            totalVal += itemData.val;
        }
        
        // 伤害排行
        refreshRankUI(rankList, totalVal);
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

    /// <summary>
    /// 伤害数据
    /// </summary>
    /// <returns></returns>
    public SList<BattleDamageStatItem> getDamageDataList()
    {
        SList<BattleDamageStatItem> itemList = new SList<BattleDamageStatItem>();
        
        DYBattleData.shareData().statMap.forEachValue(statItem =>
        {
            if (statItem.val > 0)
            {
                itemList.add(statItem);    
            }
        });

        if (itemList.Count == 0)
        {
            return itemList;
        }

        itemList.sort((o1, o2) => (int)(o2.val - o1.val));
        
        return itemList;
    }
}