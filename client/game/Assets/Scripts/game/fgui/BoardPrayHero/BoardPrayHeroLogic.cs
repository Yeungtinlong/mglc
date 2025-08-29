/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System.Collections.Generic;
using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class BoardPrayHeroData : IShowData
{
    public int heroId;
}

public partial class BoardPrayHeroLogic : BaseLogic
{
    /** This is an automatically generated class by FairyGUI. Please do not modify it. **/
    private const string bgUrl = "effects/prefabs/effect_item_bg.prefab";

    public override void onShow()
    {
        model.onClick.Set(dispose);
        var unitConfig = GUnitConfig.getG(showData.heroId);
        model.titleComp.title = unitConfig.name;
        model.campController.selectedIndex = unitConfig.camp;
        model.qualityLoader.visible = unitConfig.quality > 0;
        if (model.qualityLoader.visible)
        {
            model.qualityLoader.url = GUnitQualityConfig.getG(unitConfig.quality).textIcon;
        }

        model.roleAnim.logic.bindAnim(unitConfig.animation);
        
        model.heroQuality.url = GUnitQualityConfig.getG(unitConfig.quality).frame;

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

        model.bgEffect.logic.loadEffect(bgUrl, () => { model.bgEffect.logic.playEffect(); });
    }

    public override void onDispose()
    {
        base.onDispose();
        addTimeOutFunc(() =>
        {
            EventCloseLayerPrayHeroData.create().dispatch();
        }, 250);
    }
}