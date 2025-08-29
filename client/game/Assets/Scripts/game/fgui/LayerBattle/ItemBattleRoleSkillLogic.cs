/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class ItemBattleRoleSkillLogic : ItemLogic
{
    private int timeOutID;
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        model.itemEffect.logic.loadEffect("effects/prefabs/ui_skill_release.prefab", () =>
        {
            model.itemEffect.logic.playEffect(-1);
        });
    }

    public void showRoleSkill(int skillID,int bgControlType = 0,float speed = 1f)
    {
        model.bgControl.selectedIndex = bgControlType;
        var skillCfg = GBattleSkillConfig.getG(skillID);
        if (skillCfg == null || skillCfg.showIcon == 0)
        {
            return;
        }

        // if (timeOutID > 0)
        // {
        //     removeTimeOutFunc(timeOutID,false);
        // }
        model.showAni.Play(() =>
        {
            model.visible = false;
        });
        model.showAni.timeScale = speed;
        model.skillLoader.url = skillCfg.icon;
        model.skillNameLb.text = skillCfg.name;
        model.visible = true;
        // timeOutID = addTimeOutFunc(() => {
        //     model.visible = false;
        //     timeOutID = 0;
        // }, (int)(1000/speed));
    }
}