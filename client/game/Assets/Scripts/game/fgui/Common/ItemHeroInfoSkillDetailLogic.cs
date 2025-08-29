/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine.Scripting;

public partial class ItemHeroInfoSkillDetailLogic : ItemLogic
{
    public override void onShow()
    {
        // Ctrl.log("[ItemHeroInfoSkillDetail] model 显示完成 ...");
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        model.onClick.Set(context =>
        {
            context.StopPropagation();
        });
    }


    public void refreshUI(int skillId,int placeId = 0)
    {
        var skillConfig = GBattleSkillConfig.getG(skillId);
        
        model.skillComp.logic.refreshHeroDataUI(skillId,placeId);
        model.skillComp.nameLb.visible = false;
        model.nameLb.text = skillConfig.name;
        // model.passiveLb.text = skillConfig.isPassive == 0 ? "主动技能" : "被动技能";
        model.tagController.selectedIndex = skillConfig.title;
        model.coolTimeLb.setTextParams($"{skillConfig.coolTime}");
        model.coolTimeLb.visible = skillConfig.isPassive == 0;

        var unitConfig = GUnitConfig.getG(skillConfig.unitId);
        var skillArr = unitConfig.skillArr[skillConfig.ordre - 1];
        var heroData = HeroSystemUtils.getHeroDataById(skillConfig.unitId);
        bool isUnlock = false;

        if (heroData != null)
        {
            model.levelLb.visible = heroData.starLevel >= skillConfig.unlock;
            model.levelLb.text = $"Lv.{skillConfig.level}";
        }
        
        model.skillList.itemRenderer = (index, item) =>
        {
            var tempSkillConfig = GBattleSkillConfig.getG(skillArr[index + 1]);
            if (placeId > 0)
            {
                var waveCfg = GAdventureWaveConfigEx.getAdvWaveList(placeId)[0];
                isUnlock = 0 >= tempSkillConfig.unlock;
            }
            else if (heroData != null)
            {
                isUnlock = heroData.starLevel >= tempSkillConfig.unlock;
            }
            
            var skillTextItem = (item as ItemHeroInfoSkillText);
            skillTextItem.desc.setTextParams(tempSkillConfig.level.ToString(), tempSkillConfig.describe);
            skillTextItem.unlockLb.text = isUnlock ? "已激活" : "未激活";
            skillTextItem.stateController.selectedIndex = isUnlock ? 1 : 0;

            var starNum = placeId > 0 ? 0 : heroData.starLevel;
            var notActiveSkillList =
                HeroSystemUtils.getNotActiveSkillList(tempSkillConfig.unitId, tempSkillConfig.ordre, starNum);
            var isShowStar = notActiveSkillList.Count > 0 && tempSkillConfig.id == notActiveSkillList[0];
            skillTextItem.starGroup.visible = isShowStar;
            if (isShowStar)
            {
                skillTextItem.unlockLb.text = "激活";
                skillTextItem.starGroup.logic.refreshUI(tempSkillConfig.unlock, true);
                skillTextItem.starGroup.starList.align = AlignType.Right;
            }
        };
        model.skillList.numItems = skillArr.Length - 1;
        model.skillList.ResizeToFit();
    }
}