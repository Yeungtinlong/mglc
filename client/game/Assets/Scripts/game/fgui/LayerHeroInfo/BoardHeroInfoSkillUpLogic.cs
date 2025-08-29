/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class BoardHeroInfoSkillUpData : IShowData
{
    public int skillId;
}
public partial class BoardHeroInfoSkillUpLogic : BaseLogic
{
    private const string bgUrl = "effects/prefabs/effect_item_bg.prefab";

    private int showTime;

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        model.maskIcon.onClick.Set(() =>
        {
            if (TimeUtils.getLocalTimeSeconds() - showTime > 1)
            {
                dispose();
            }
        });
        
        model.skillBtn.onClick.Set((context) =>
        {
            context.StopPropagation();
            BoardHeroSkillDetailLogic.show(new BoardHeroSkillDetailData() {skillId = showData.skillId});
        });
    }

    public override void onRefreshData()
    {
        base.onRefreshData();
        showTime = TimeUtils.getLocalTimeSeconds();
        refreshUI();
    }

    private void refreshUI()
    {
        var skillConfig = GBattleSkillConfig.getG(showData.skillId);
        model.typeController.selectedIndex = skillConfig.level == 1 ? 0 : 1;
        model.skillBtn.icon = skillConfig.icon;

        var skillName = skillConfig.name;
        if (skillConfig.level == 1)
        {
            skillName += " Lv.1";
        }
        else
        {
            model.lastLevelLb.text = $"{skillConfig.level - 1}";
            model.curLevelLb.text = $"{skillConfig.level}";
        }
        model.skillNameLb.text = skillName;
        
        model.bgEffect.logic.loadEffect(bgUrl, () =>
        {
            model.bgEffect.logic.playEffect();
        });
    }
}