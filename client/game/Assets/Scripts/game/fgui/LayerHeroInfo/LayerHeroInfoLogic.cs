/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System.Collections.Generic;
using System.Linq;
using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class LayerHeroInfoData : IShowData
{
    public int heroId;
    public List<int> heroList;
}

public partial class LayerHeroInfoLogic : BaseLogic
{
    public static LayerHeroInfoLogic instance;
    public long powerNum = -1;
    private int curHeroId;
    
    
    // 属性导航按钮
    ItemHeroInfoNavButton attrNavBtn => (ItemHeroInfoNavButton) model.navList.GetChild("attr");

    // 升星导航按钮
    ItemHeroInfoNavButton starNavBtn => (ItemHeroInfoNavButton) model.navList.GetChild("star");

    //法宝导航按钮
    ItemHeroInfoNavButton equipNavBtn => (ItemHeroInfoNavButton) model.navList.GetChild("equip");

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        instance = this;
        config.isNotFullScreen = true;

        model.backBtn.onClick.Set(() =>
        {
            var equipPage = getHeroInfoEquipPage();
            if (equipPage.detailComp1.visible)
            {
                equipPage.logic.refreshUI(showData.heroId);
                return;
            }

            dispose();
        });

        model.navController.onChanged.Set((context) =>
        {
            if (model.navController.selectedIndex == 0)
            {
                refreshAttrPage();
            }
            else if (model.navController.selectedIndex == 1)
            {
                refreshStarPage();
            }
            else
            {
                refreshEquipPage();
            }
        });

        initRedPoint();

        model.nextBtn.visible = showData.heroList != null;
        model.lastBtn.visible = showData.heroList != null;

        model.nextBtn.onClick.Set(() =>
        {
            var index = showData.heroList.IndexOf(curHeroId);
            if (index == showData.heroList.Count - 1)
            {
                showData = new LayerHeroInfoData() {heroId = showData.heroList[0], heroList = showData.heroList};
            }
            else
            {
                showData = new LayerHeroInfoData()
                    {heroId = showData.heroList[index + 1], heroList = showData.heroList};
            }
        });

        model.lastBtn.onClick.Set(() =>
        {
            var index = showData.heroList.IndexOf(curHeroId);
            if (index == 0)
            {
                showData = new LayerHeroInfoData()
                    {heroId = showData.heroList[showData.heroList.Count - 1], heroList = showData.heroList};
            }
            else
            {
                showData = new LayerHeroInfoData()
                    {heroId = showData.heroList[index - 1], heroList = showData.heroList};
            }
        });
    }

    private void refreshBtnInfo()
    {
        if (curHeroId == 0 || showData.heroList == null || showData.heroList.Count == 0)
        {
            model.nextBtn.visible = false;
            model.lastBtn.visible = false;
            return;
        }
        
        model.nextBtn.visible = true;
        model.lastBtn.visible = true;

        var index = showData.heroList.IndexOf(curHeroId);
        if (showData.heroList.Count == 1)
        {
            model.nextBtn.visible = false;
            model.lastBtn.visible = false;
        }
        else if (showData.heroList.Count == 2)
        {
            model.nextBtn.visible = index == 0;
            model.lastBtn.visible = index == 1;
            if (index == 0)
            {
                model.nextBtn.icon = GUnitConfig.getG(showData.heroList[1]).head;
            }

            if (index == 1)
            {
                model.lastBtn.icon = GUnitConfig.getG(showData.heroList[0]).head;
            }
        }
        else
        {
            if (index == showData.heroList.Count - 1)
            {
                model.nextBtn.icon = GUnitConfig.getG(showData.heroList[0]).head;
                model.lastBtn.icon = GUnitConfig.getG(showData.heroList[index - 1]).head;
            }
            else if (index == 0)
            {
                model.nextBtn.icon = GUnitConfig.getG(showData.heroList[index + 1]).head;
                model.lastBtn.icon = GUnitConfig.getG(showData.heroList[showData.heroList.Count - 1]).head;
            }
            else
            {
                model.nextBtn.icon = GUnitConfig.getG(showData.heroList[index + 1]).head;
                model.lastBtn.icon = GUnitConfig.getG(showData.heroList[index - 1]).head;
            }
        }
    }


    public override void onRefreshData()
    {
        base.onRefreshData();
        refreshUI();
        refreshAttrPage();
        refreshStarPage();
        refreshEquipPage();
        refreshBtnInfo();
    }

    private void refreshUI()
    {
        bool isChange = false;
        if (curHeroId > 0 && curHeroId != showData.heroId)
        {
            isChange = true;
        }

        curHeroId = showData.heroId;
        var unitConfig = GUnitConfig.getG(showData.heroId);
        model.titleComp.title = unitConfig.name;
        model.campController.selectedIndex = unitConfig.camp;
        model.qualityLoader.visible = unitConfig.quality > 0;
        if (model.qualityLoader.visible)
        {
            model.qualityLoader.url = GUnitQualityConfig.getG(unitConfig.quality).textIcon;
        }

        // 标签列表
        List<string> tagList = new();
        tagList.Add(ConstantUtils.profession[unitConfig.profession]);
        foreach (var t in unitConfig.title)
        {
            tagList.Add(ConstantUtils.professionTag[t]);
        }

        model.tagList.itemRenderer = (index, item) =>
        {
            (item as ItemHeroInfoText)?.text.setTextParams(tagList[index]);
        };
        model.tagList.numItems = tagList.Count;

        refreshRedPoint();
        refreshPowerNum(isChange);
    }


    /// <summary>
    /// 初始化红点
    /// </summary>
    private void initRedPoint()
    {
        // 属性
        attrNavBtn.redPoint.logic.initConfigData(GRedPointType.HeroAttrNav);

        // 升星
        starNavBtn.redPoint.logic.initConfigData(GRedPointType.HeroStarNav);
        starNavBtn.redPoint.logic.addRefreshConditionFunc(() =>
        {
            return HeroSystemUtils.isShowHeroStarRedPoint(showData.heroId) ? 1 : 0;
        });

        // 装备
        equipNavBtn.redPoint.logic.initConfigData(GRedPointType.HeroEquipNav);
        equipNavBtn.redPoint.logic.addRefreshConditionFunc(() =>
        {
            return HeroSystemUtils.isShowHeroEquipRedPoint(showData.heroId) ? 1 : 0;
        });
    }

    /// <summary>
    /// 刷新红点
    /// </summary>
    private void refreshRedPoint()
    {
        // 属性
        attrNavBtn.redPoint.logic.refreshRed();

        // 升星
        starNavBtn.redPoint.logic.refreshRed();

        // 装备
        equipNavBtn.redPoint.logic.refreshRed();
    }

    /// <summary>
    /// 刷新战力
    /// </summary>
    private void refreshPowerNum(bool isChange = false)
    {
        var heroData = HeroSystemUtils.getHeroDataById(showData.heroId);
        // 战力
        var power = BattleTools.getHeroPower(heroData);
        if (!isChange)
        {
            TopPowerLogic.showTopPower(new TopPowerData() {curPower = this.powerNum, afterPower = power});
        }

        this.powerNum = power;
    }

    /// <summary>
    /// 刷新属性页面
    /// </summary>
    /// <returns></returns>
    private void refreshAttrPage()
    {
        getHeroInfoAttrPage().logic.refreshUI(showData.heroId);
    }

    /// <summary>
    /// 刷新天赋页面
    /// </summary>
    /// <returns></returns>
    private void refreshStarPage()
    {
        getHeroInfoStarPage().logic.refreshUI(showData.heroId);
    }

    /// <summary>
    /// 刷新装备页面
    /// </summary>
    /// <returns></returns>
    private void refreshEquipPage()
    {
        getHeroInfoEquipPage().logic.refreshUI(showData.heroId);
    }


    /// <summary>
    /// 获取属性页面
    /// </summary>
    /// <returns></returns>
    public pageHeroInfoAttr getHeroInfoAttrPage()
    {
        var attrPage = (pageHeroInfoAttr) model.pageList.GetChild("attr");
        return attrPage;
    }

    /// <summary>
    /// 获取属性页面
    /// </summary>
    /// <returns></returns>
    public pageHeroInfoStar getHeroInfoStarPage()
    {
        var starPage = (pageHeroInfoStar) model.pageList.GetChild("star");
        return starPage;
    }

    /// <summary>
    /// 获取装备页面
    /// </summary>
    /// <returns></returns>
    public pageHeroInfoEquip getHeroInfoEquipPage()
    {
        var equipPage = (pageHeroInfoEquip) model.pageList.GetChild("equip");
        return equipPage;
    }

    /// <summary>
    /// 装备穿戴/取下
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    private void onEquipPutOn(EventEquipPutOnData evt)
    {
        refreshRedPoint();
        refreshPowerNum();
    }

    /// <summary>
    /// 英雄升级事件
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    private void onHeroLevelUpgrade(EventHeroLevelUpgradeData evt)
    {
        if (evt.code == ErrorCode.ERROR_CODE_OK)
        {
            refreshPowerNum();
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
            refreshPowerNum();
            if (evt.equipList != null && evt.equipList.Count > 0)
            {
                equipNavBtn.redPoint.logic.refreshRed();
            }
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
            // 升星
            starNavBtn.redPoint.logic.refreshRed();

            refreshPowerNum();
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
            // 装备
            equipNavBtn.redPoint.logic.refreshRed();
            refreshPowerNum();
        }
    }

    [BindSysEvent]
    private void onEventShowHeroInfoArrowData(EventShowHeroInfoArrowData evt)
    {
        if (evt.show)
        {
            refreshBtnInfo();
        }
        else
        {
            model.lastBtn.visible = false;
            model.nextBtn.visible = false;
        }
    }
    
    
}