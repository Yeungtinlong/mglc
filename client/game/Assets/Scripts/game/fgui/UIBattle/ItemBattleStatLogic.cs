using FairyGUI;
using ShineEngine;
using UnityEngine;

public partial class ItemBattleStatLogic : ItemLogic
{
    // 是否初始化
    public bool isInit = false;
    
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        
        // 遮罩
        model.maskBtn.onClick.Set(() =>
        {
            model.visible = false;
            DYBattleData.shareData().ui2SceneAction?.Invoke(new UI2SceneParam()
            {
                type = UI2SceneType.closeStat,
            });
        });

        addIntervalFunc(dt =>
        {
            if (!model.visible || !isInit)
            {
                return;
            }
            refreshUI(Vector2.zero);
        }, 1000);
    }

    /// <summary>
    /// 刷新UI
    /// </summary>
    public void refreshUI(Vector2 worldPosVec)
    {
        model.visible = true;
        model.titleLb.text = GLanguageConfig.getText("shanghaitongji");
        
        var rankList = AdventureSystemUtils.getDamageDataList();
        var totalVal = 0F;
        for (int i = 0; i < rankList.Count; i++)
        {
            var itemData = rankList[i];
            totalVal += itemData.val;
        }
        
        // 伤害排行
        refreshRankUI(rankList, totalVal);
        model.rankList.ResizeToFit();

        if (!isInit)
        {
            isInit = true;
            Vector3 screenPos = Camera.main.WorldToScreenPoint(worldPosVec);
            screenPos.y = Screen.height - screenPos.y; 
            Vector2 posVec = GRoot.inst.GlobalToLocal(screenPos);
            model.position = new Vector3(posVec.x + 50, posVec.y - 40, 0);
        }
    }
    
    /// <summary>
    /// 伤害排行
    /// </summary>
    public void refreshRankUI(SList<BattleDamageStatItem> rankList, float totalVal)
    {
        if (rankList.Count == 0) return;
        
        var firstVal = 0F;

        var num = rankList.Count;
        rankList = rankList.subList(0, num);
        model.rankList.itemRenderer = (index, item) =>
        {
            var itemRank = item as ItemBattleStatUnit;
            var rankData = rankList[index];
            var damageVal = rankData.val;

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