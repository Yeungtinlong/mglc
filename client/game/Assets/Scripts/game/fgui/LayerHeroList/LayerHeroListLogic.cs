/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System.Linq;
using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class LayerHeroListData : IShowData
{

}
public partial class LayerHeroListLogic : BaseLogic
{
    public override void onShow()
    {
        // Ctrl.log("[LayerHeroList] model 显示 ...");
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        config.isNotFullScreen = true;
        model.backBtn.onClick.Set(dispose);
    }

    public override void onRefreshData()
    {
        base.onRefreshData();
        refreshUI();
    }

    
    private void refreshUI()
    {
        var configList = GUnitConfig.getGDic()
            .Where(cfg => cfg.type == 2 && cfg.upgradeType == 2)
            .ToList();
        
            configList.Sort((o1, o2) =>
            {
                var heroData1 = HeroSystemUtils.getHeroDataById(o1.key);
                var heroData2 = HeroSystemUtils.getHeroDataById(o2.key);
                
                var config1 = GUnitConfig.getG(o1.key);
                var config2 = GUnitConfig.getG(o2.key);

                if (heroData1 != null && heroData2 != null)
                {
                    if (heroData2.level != heroData1.level)
                    {
                        return heroData2.level - heroData1.level;
                    }
                } 
                else if (heroData1 != null || heroData2 != null)
                {
                    return heroData1 == null ? 1 : -1;
                }

                if (config1.quality != config2.quality)
                {
                    return config2.quality - config1.quality;
                }
                return config1.key - config2.key;
            });
       
       model.heroList.itemRenderer = (index, item) =>
       {
           var unitConfig = configList[index];
           (item as ItemHero)?.logic.refreshHeroDataUI(unitConfig);
           (item as ItemHero).redPoint.visible = HeroSystemUtils.isShowHeroRedPoint(unitConfig.key);
       };
       model.heroList.numItems = configList.Count;
    }
    
    [BindSysEvent]
    private void onEventHeroLevelUpgradeData(EventHeroLevelUpgradeData evt)
    {
        if (evt.code == ErrorCode.ERROR_CODE_OK)
        {
            refreshUI();
        }
    }
    
    /// <summary>
    /// 刷新红点
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    private void onEventRefreshRedPoint(EventRefreshRedPointData evt)
    {
        if (evt.redPointId == GRedPointType.Hero)
        {
            refreshUI();
        }
    }
    
    /// <summary>
    /// 装备穿戴/取下
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    private void onEventEquipPutOn(EventEquipPutOnData evt)
    {
        refreshUI();
    }
    
    /// <summary>
    /// 英雄重生
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    private void onHeroReset(EventHeroResetData evt)
    {
        if (evt.code == ErrorCode.ERROR_CODE_OK)
        {
            refreshUI();
        }
    }
    
    /// <summary>
    /// 英雄替换
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    private void onHeroReplace(EventHeroReplaceData evt)
    {
        if (evt.code == ErrorCode.ERROR_CODE_OK)
        {
            refreshUI();
        }
    }
    
    
    /// <summary>
    /// 升星
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    private void onHeroStarUp(EventHeroStarUpData evt)
    {
        if (evt.code == ErrorCode.ERROR_CODE_OK)
        {
            refreshUI();
        }
    }
    
    /// <summary>
    /// 法器共鸣
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    private void onEquipUnion(EventEquipUnionData evt)
    {
        if (evt.code == ErrorCode.ERROR_CODE_OK)
        {
            refreshUI();
        }
    }
    
    /// <summary>
    /// 装备升级
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    private void onEquipUpgrade(EventEquipUpgradeData evt)
    {
        if (evt.code == ErrorCode.ERROR_CODE_OK)
        {
            if (evt.equipList != null && evt.equipList.Count > 0)
            {
                refreshUI();
            }
        }
    }
}