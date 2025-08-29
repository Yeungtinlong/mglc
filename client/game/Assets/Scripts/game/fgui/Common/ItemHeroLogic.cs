/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System.Collections.Generic;
using System.Linq;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class ItemHeroLogic : ItemLogic
{
    public override void onShow()
    {
        // Ctrl.log("[ItemHero] model 显示完成 ...");
    }

    public void refreshHeroDataUI(GUnitConfig unitConfig)
    {
        var heroData = HeroSystemUtils.getHeroDataById(unitConfig.key);

        model.nameLb.text = unitConfig.name;
        model.campController.selectedIndex = unitConfig.camp;
        model.qualityLoader.url = GUnitQualityConfig.getG(unitConfig.quality).frame;
        model.levelLb.visible = heroData != null;
        model.bodyLoader.visible = heroData == null;
        model.heroLoader.visible = heroData != null;
        if (heroData != null)
        {
            model.heroLoader.url = unitConfig.body;
            model.levelLb.text = "Lv." + heroData.level;
        }
        else
        {
            model.bodyLoader.url = unitConfig.bodyBg;
        }

        model.starGroup.visible = heroData != null;
        if (model.starGroup.visible)
        {
            model.starGroup.logic.refreshUI(heroData.starLevel, true);
            model.starGroup.starList.align = AlignType.Center;
        }

        model.onClick.Set(() =>
        {
            if (heroData == null)
            {
                {
                    TopTextInfoLogic.show("未获得该英魂");
                    return;
                }
            }

            var heroDataList = HeroSystemUtils.getCanEmbattleHeroId();
            var heroIdList = heroDataList.Select(data => data.configId).ToList();
            LayerHeroInfoLogic.show(new LayerHeroInfoData {heroId = unitConfig.key, heroList = heroIdList});
        });
    }

    public void refreshMonsterUI(GUnitConfig unitConfig, int placeId = 0)
    {
        var waveCfg = GAdventureWaveConfigEx.getAdvWaveList(placeId)[0];
        model.nameLb.text = unitConfig.name;
        model.campController.selectedIndex = unitConfig.camp;
        model.qualityLoader.url = GUnitQualityConfig.getG(unitConfig.quality).frame;
        model.bodyLoader.visible = false;
        model.heroLoader.url = unitConfig.head;
        model.levelLb.text = "Lv." + waveCfg.unitLevel;

        model.onClick.Set(() =>
        {
            BoardMonsterInfoLogic.show(new BoardMonsterInfoData()
                {monsterId = unitConfig.key, placeId = placeId});
        });
    }


    public void refreshUI(GUnitConfig unitConfig)
    {
    }
}