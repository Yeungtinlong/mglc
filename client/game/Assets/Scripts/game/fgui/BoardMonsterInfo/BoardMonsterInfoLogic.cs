/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using System.Collections.Generic;
using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class BoardMonsterInfoData : IShowData
{
    public int monsterId;
    public int placeId;
}

public partial class BoardMonsterInfoLogic : BaseLogic
{
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        model.boardComp.backBtn.onClick.Set(dispose);

        var unitCfg = GUnitConfig.getG(showData.monsterId);
        var waveCfg = GAdventureWaveConfigEx.getAdvWaveList(showData.placeId)[0];
        model.lvLb.text = "等级:" + waveCfg.unitLevel;
        model.boardComp.infoLb.text = unitCfg.name;
        // spnie动画
        model.roleAnim.logic.bindAnim(unitCfg.animation);
        model.roleAnim.logic.playAnim(BattleAnimationName.idle, true);
        // 标签列表
        List<string> tagList = new();
        tagList.Add(ConstantUtils.profession[unitCfg.profession]);
        foreach (var t in unitCfg.title)
        {
            tagList.Add(ConstantUtils.professionTag[t]);
        }

        model.tagList.itemRenderer = (index, item) =>
        {
            (item as ItemHeroInfoText)?.text.setTextParams(tagList[index]);
        };
        model.tagList.numItems = tagList.Count;

        //技能列表
        var skillList = HeroSystemUtils.getMonsterSkillList(unitCfg.key, showData.placeId);
        model.skillList.itemRenderer = (index, item) =>
        {
            (item as ItemHeroInfoSkill)?.logic.refreshMonsterUI(skillList[index], showData.placeId);
        };
        model.skillList.numItems = skillList.Count;
        model.skillList.ResizeToFit();

        //属性列表
        var attrList = new List<ValueTuple<string, string>>();

        var attributePackage =
            BattleTools.getMonsterAttributePackage(showData.monsterId, waveCfg.unitLevel, waveCfg.attributeArr);

        var arr = GAttributeConfigEx.unitBaseAttrArr;
        var arr2 = GAttributeConfigEx.unitSpecialAttrArr;
        List<int> attrList2 = new List<int>();
        for (var i = 0; i < arr.Length; i++)
        {
            attrList2.Add(arr[i]);
        }
        for (var i = 0; i < arr2.Length; i++)
        {
            attrList2.Add(arr2[i]);
        }
        
        foreach (var attrId in attrList2)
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
            ItemAttrTxt itemAttrTxt = item as ItemAttrTxt;
            itemAttrTxt.valLb.text = attrList[index].Item1 + ":" + attrList[index].Item2;
        };
        model.attrList.numItems = attrList.Count;

        // 战力
        model.powerComp.valLb.text = BattleTools.getPower(attributePackage, unitCfg.range == 1) + "";

        // 技能点击
        model.skillList.onClickItem.Set((context) =>
        {
            var skillItem = (ItemHeroInfoSkill) context.data;
            var index = model.skillList.GetChildIndex(skillItem);
            if (model.skillDetailView.stateController.selectedIndex == index && model.skillDetailView.visible)
            {
                hideSkillDetailUI();
                return;
            }
            showSkillDetailUI(skillItem.logic._skillId, index, showData.placeId);
        });

        model.skillList.onClick.Set((context) => { context.StopPropagation(); });

        model.onClick.Set(hideSkillDetailUI);
    }

    /// <summary>
    /// 显示技能详情
    /// </summary>
    /// <param name="skillId"></param>
    /// <param name="index"></param>
    private void showSkillDetailUI(int skillId, int index, int placeId)
    {
        model.skillDetailView.visible = true;
        model.skillDetailView.logic.refreshUI(skillId, placeId);
        model.skillDetailView.stateController.selectedIndex = index;
    }

    /// <summary>
    /// 隐藏技能详情
    /// </summary>
    private void hideSkillDetailUI()
    {
        if (model.skillDetailView.visible)
        {
            model.skillDetailView.visible = false;
        }
    }
}