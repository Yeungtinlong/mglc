/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class ItemHeroInfoStarSkillLogic : ItemLogic
{
    public int _skillId;
    
    public void refreshUI(int skillId)
    {
        _skillId = skillId;
        
        if (skillId <= 0)
        {
            model.stateController.selectedIndex = 3;
            return;
        }
        
        //技能列表
        var skillConfig = GBattleSkillConfig.getG(skillId);
        var heroData = HeroSystemUtils.getHeroDataById(skillConfig.unitId);

        var starLevel = 0;
        if (heroData != null)
        {
            starLevel = heroData.starLevel;
        }
        
        var isUnlock = false;
        isUnlock = starLevel >= skillConfig.unlock;
        
        model.nameLb.text = skillConfig.name;
        model.levelLb.visible = isUnlock;
        model.levelLb.text = $"Lv.{skillConfig.level}";
        model.skillLoader.url = skillConfig.icon;
        model.stateController.selectedIndex = isUnlock ? 0 : skillConfig.isPassive + 1;
        model.tagLb.text = GBattleSkillConfigEx.getTagStr(skillConfig.title);
    }
}