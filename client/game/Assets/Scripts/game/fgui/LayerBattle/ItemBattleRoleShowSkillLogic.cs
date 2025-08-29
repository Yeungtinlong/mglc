/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class ItemBattleRoleShowSkillLogic : ItemLogic
{
    public int heroId;

    private long battleSerialId;

    private BattlePlayerEventRunData playerEventRunData;

    private BattlePlayerEventRunSkillObj skillObj;

    private bool playEffect = false;


    public override void onShow()
    {
        base.onShow();
        addIntervalFunc(update);
    }

    public void showInfo(int heroId, long battleSerialId)
    {
        this.battleSerialId = battleSerialId;
        this.heroId = heroId;
        var unitCfg = GUnitConfig.getG(heroId);
        model.iconLoader.url = unitCfg.head;
        model.qualityLoader.url = GUnitQualityConfig.getG(unitCfg.quality).frame;
    }

    public void setSkillObj(BattlePlayerEventRunData data, BattlePlayerEventRunSkillObj obj)
    {
        playerEventRunData = data;
        skillObj = obj;
        if (obj == null) return;
        model.skillLoader.url = GBattleSkillConfig.getG(skillObj.id).icon;
        update(0);
    }

    public void update(int dt)
    {
        if (skillObj == null || playerEventRunData == null || model.parent == null)
            return;
        var playData = DYBattleData.serialData(playerEventRunData.serialId);
        if (playData.playModeIsOver)
        {
            return;
        }
        var timeScaleVal = playerEventRunData.skillTimeScaleVal * playerEventRunData.bigSkillTimeScaleVal;
        float leftTime = skillObj.duration - (playData.playModeTime - skillObj.triggerTime) * timeScaleVal;
        var modeData = AdventureSystem.modelDataDict[battleSerialId] as NormalBattleModelData;
        var dead = modeData.sceneVariants.heroManager.isDead(heroId);

        if (dead)
        {
            model.qualityLoader.grayed = true;
            model.iconLoader.grayed = true;
            model.mask.visible = false;
            model.cdLb.visible = false;
            return;
        }

        model.qualityLoader.grayed = false;
        model.iconLoader.grayed = false;

        if (skillObj.duration >= 9990000 && leftTime >= 10)
        {
            model.mask.fillAmount = 0;
            model.cdLb.visible = false;
        }
        else
        {
            if (playEffect)
            {
                model.mask.visible = false;
                model.cdLb.visible = false;
            }
            else
            {
                model.mask.visible = true;
                model.cdLb.visible = true;
            }

            model.mask.fillAmount = leftTime / skillObj.duration;
            model.cdLb.text = (CommonUtils.floatToInt1(leftTime / timeScaleVal / 1000) + 1).ToString();

            if (skillObj.triggerTime >= 0 && leftTime <= 0 && !playEffect)
            {
                playEffect = true;
                model.play.Play();
                model.mask.visible = false;
                model.cdLb.visible = false;
                addTimeOutFunc(() =>
                {
                    model.effectObj.logic.reLoadEffect("effects/prefabs/effect_battle_releaseSkill.prefab",
                        () =>
                        {
                            model.effectObj.logic.playEffect();
                            addTimeOutFunc(() =>
                            {
                                model.mask.visible = true;
                                model.cdLb.visible = true;
                                playEffect = false;
                            }, 1500);
                        });
                }, 300);
            }
        }
    }
}