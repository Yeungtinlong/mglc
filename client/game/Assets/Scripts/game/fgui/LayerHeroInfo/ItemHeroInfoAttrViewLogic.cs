/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using System.Collections.Generic;
using System.Linq;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class ItemHeroInfoAttrViewLogic : ItemLogic
{
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        model.effectObj.logic.loadEffect("effects/prefabs/effect_levelUp_2.prefab");
    }

    /// <summary>
    /// 刷新UI
    /// </summary>
    /// <param name="unitConfig"></param>
    public void refreshUI(GUnitConfig unitConfig)
    {
        var heroData = HeroSystemUtils.getHeroDataById(unitConfig.key);
        model.levelLb.setTextParams(heroData.level.ToString());

        var levelKey = unitConfig.key * 1000 + heroData.level;
        var curLevelConfig = GUnitLevelConfig.getG(levelKey);
        var nextLevelConfig = GUnitLevelConfig.getG(levelKey + 1);
        if (nextLevelConfig == null)
        {
            nextLevelConfig = curLevelConfig;
        }
        
        //是否是主角
        var isMainHero = unitConfig.type == EnumBattleUnitType.mainHero;
        model.expLb.visible = isMainHero;
        if (isMainHero)
        {
            model.expLb.text = heroData.exp + "/" + nextLevelConfig.exp;
            model.progressBar.fillAmount = Math.Min((float)heroData.exp / nextLevelConfig.exp, 1);
        }

        //属性列表
        var attrList = new List<ValueTuple<string, string>>();
        var attributePackage = BattleTools.getHeroAttributePackage(heroData);
        foreach (var attrId in GAttributeConfigEx.unitShowAttrList)
        {
            var attrConfig = GAttributeConfig.getG(attrId);
            var attrVal = attributePackage[attrId];
            var valStr = "" + Math.Ceiling(attrVal); 
            if (!string.IsNullOrEmpty(attrConfig.showFormat))
            {
                valStr = CommonUtils.doubleToPerStr1(attrVal);
            }
            attrList.Add(new ValueTuple<string, string>(attrConfig.describe, valStr));
        }
        model.attrList.itemRenderer = (index, item) =>
        {
            var attrItem = attrList[index];
            (item as ItemHeroInfoAttrText)?.valLb.setTextParams(attrItem.Item1, attrItem.Item2);
            (item as ItemHeroInfoAttrText).iconLoader.url = GAttributeConfigEx.attrIconArr[index];
        };
        model.attrList.numItems = Math.Min(attrList.Count, 4);

        //技能列表
        var skillList = HeroSystemUtils.getHeroSkillList(unitConfig.key);
        model.skillList.itemRenderer = (index, item) =>
        {
            (item as ItemHeroInfoSkill)?.logic.refreshHeroDataUI(skillList[index]);
        };
        model.skillList.numItems = skillList.Count;
        model.skillList.ResizeToFit();
        
        // 消耗资源
        model.resGroup.visible = !isMainHero;
        if (!isMainHero)
        {
            model.resList.itemRenderer = (index, item) =>
            {
                var resArr = nextLevelConfig.res[index];
                var resItem = (ItemResText) item;

                var resId = resArr[1];
                var needCount = resArr[2];
                var total = ResSystemUtils.getResCount(resId);
                
                resItem.resBtn.logic.setInfo(resId,-2);
                resItem.totalLb.text = total.ToString();    
                resItem.needLb.text = needCount.ToString();
                resItem.stateController.selectedIndex = total >= needCount ? 0 : 1;
            };
            model.resList.numItems = nextLevelConfig.res.Length;
        }
        
        model.detailBtn.onClick.Set(() =>
        {
            BoardHeroInfoAttrDetailLogic.show(new BoardHeroInfoAttrDetailData() {heroId = heroData.configId});
        });
    }
}