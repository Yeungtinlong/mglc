/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class ItemHeroInfoSkillLogic : ItemLogic
{
    public int _skillId;
    
    public override void onShow()
    {
        // Ctrl.log("[ItemHeroInfoSkill] model 显示完成 ...");
    }


    public void refreshHeroDataUI(int skillId,int placeId = 0)
    {
        _skillId = skillId;
        //技能列表
        var skillConfig = GBattleSkillConfig.getG(skillId);
        var heroData = HeroSystemUtils.getHeroDataById(skillConfig.unitId);

        var unitLevel = 0;
        if (placeId > 0)
        {
            var waveCfg = GAdventureWaveConfigEx.getAdvWaveList(placeId)[0];
            unitLevel = waveCfg.unitLevel;
        }
        else if (heroData != null)
        {
            unitLevel = heroData.starLevel;
        }

        refreshUI(skillId, unitLevel);
    }
    
    public void refreshMonsterUI(int skillId,int placeId = 0)
    {
        var waveCfg = GAdventureWaveConfigEx.getAdvWaveList(placeId)[0];
        refreshUI(skillId, 0);
    }
    
    public void refreshUI(int skillId,int unitLevel)
    {
        _skillId = skillId;
        //技能列表
        var skillConfig = GBattleSkillConfig.getG(skillId);
        var isUnlock = false;
        isUnlock = unitLevel >= skillConfig.unlock;
        
        model.nameLb.text = skillConfig.name;
        model.levelLb.visible = isUnlock;
        model.levelLb.text = $"Lv.{skillConfig.level}";
        model.skillLoader.url = skillConfig.icon;
        model.stateController.selectedIndex = isUnlock ? 0 : skillConfig.isPassive + 1;
    }
    
}