/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using System.Collections.Generic;
using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class LayerHeroAttrChangeData : IShowData
{
    public PrayInfo prayInfo;
    public bool lvUpgrade;
}

public partial class LayerHeroAttrChangeLogic : BaseLogic
{
    private const string bgUrl = "effects/prefabs/effect_item_bg.prefab";

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        config.isNotFullScreen = true;
    }

    public override void onShow()
    {
        model.onClick.Set(dispose);
        model.typeController.selectedIndex = showData.lvUpgrade ? 0 : 1;
        var unitCfg = GUnitConfig.getG(ConstantUtils.defauleMainHeroId);
        model.iconLoader.url = unitCfg.body;
        model.bgEffect.logic.loadEffect(bgUrl, () => { model.bgEffect.logic.playEffect(); });
        var heroData = HeroSystemUtils.getMainHeroData();
        List<AttributeKVData> attributeKvDatas = new List<AttributeKVData>();
        BattleTools.initAttributeKvData(heroData, ref attributeKvDatas);
        AttributePackage attributePackage = BattleTools.getAttributeKvDatasToAttributePackage(attributeKvDatas);
        if (showData.lvUpgrade)
        {
            model.desLb.text = "等级:";
            model.oldLv.text = heroData.level - 1 + "";
            model.newLv.text = heroData.level.ToString();

            var newHeroData = heroData.clone();
            newHeroData.level -= 1;
            List<AttributeKVData> attributeKvDatas2 = new List<AttributeKVData>();
            BattleTools.initAttributeKvData(newHeroData, ref attributeKvDatas2);
            AttributePackage attributePackage2 = BattleTools.getAttributeKvDatasToAttributePackage(attributeKvDatas2);

            int[] attrArr = new[] {GAttributeType.Hp, GAttributeType.Physics, GAttributeType.Def};
            string[] desArr = new[] {"生命", "攻击", "防御"};
            model.attrList.itemRenderer = (index, item) =>
            {
                ItemHeroAttrChange itemHeroAttrChange = item as ItemHeroAttrChange;
                itemHeroAttrChange.desLb.text = desArr[index];
                itemHeroAttrChange.oldVal.text = Math.Ceiling(attributePackage2[attrArr[index]]).ToString();
                itemHeroAttrChange.newVal.text = Math.Ceiling(attributePackage[attrArr[index]]).ToString();
            };
            model.attrList.numItems = 3;
        }
        else
        {
            model.desLb.text = GAttributeConfig.getG(showData.prayInfo.attrType).describe + ":";
            if (showData.prayInfo.attrType == GAttributeType.Haste ||
                showData.prayInfo.attrType == GAttributeType.Crit)
            {
                model.oldLv.text =
                    CommonUtils.doubleToPerStr1(attributePackage[showData.prayInfo.attrType] -
                                                showData.prayInfo.attrValue);
                model.newLv.text =
                    CommonUtils.doubleToPerStr1(attributePackage[showData.prayInfo.attrType]);
            }
            else
            {
                model.oldLv.text =
                    Math.Ceiling(attributePackage[showData.prayInfo.attrType] - showData.prayInfo.attrValue)
                        .ToString();
                model.newLv.text =
                    Math.Ceiling(attributePackage[showData.prayInfo.attrType]).ToString();
            }
        }
    }

    public override void onDispose()
    {
        base.onDispose();
        EventCloseHeroAttrChangeData.create().dispatch();
    }
}