/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class ItemHeroReplaceHeadLogic : ItemLogic
{
    public int heroId;

    public void refreshUI(HeroData heroData)
    {
        model.stateContoller.selectedIndex = heroData == null ? 0 : 1;
        if (heroData != null)
        {
            heroId = heroData.configId;
            var unitConfig = GUnitConfig.getG(heroData.configId);
            model.nameLb.text = unitConfig.name;
            model.campController.selectedIndex = unitConfig.camp;
            model.qualityLoader.url = GUnitQualityConfig.getG(unitConfig.quality).frame;
            model.heroLoader.url = unitConfig.body;
            model.levelLb.text = "Lv." + heroData.level;
        }
    }
}