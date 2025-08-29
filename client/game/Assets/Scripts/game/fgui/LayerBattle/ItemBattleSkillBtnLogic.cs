using ShineEngine;
using UnityEngine;

public partial class ItemBattleSkillBtnLogic : ItemLogic
{
    public BattlePlayerEventRunData playerEventRunData;
    public BattlePlayerEventRunSkillObj skillObj;

    // 倒计时显示标识
    public bool countDownShowFlag { get; set; }

    private bool isPlayEffect = false;

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        addIntervalFunc(update);
        model.onClick.Set(castBattleManualSkill);
    }

    public void setSkillObj(BattlePlayerEventRunData data, BattlePlayerEventRunSkillObj obj)
    {
        playerEventRunData = data;
        skillObj = obj;
        if (obj == null) return;
        var skillCfg = GBattleSkillConfig.getG(skillObj.id);
        model.skillLoader.url = skillCfg.icon;
        model.levelLb.text = "Lv." + skillCfg.level;
        countDownShowFlag = true;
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

        if (!countDownShowFlag)
        {
            model.skillLoaderPro.fillAmount = 0;
            model.timeLb.visible = false;
            return;
        }

        var timeScaleVal = playerEventRunData.skillTimeScaleVal * playerEventRunData.bigSkillTimeScaleVal;
        float leftTime = skillObj.duration - (playData.playModeTime - skillObj.triggerTime) * timeScaleVal;
        if (skillObj.duration >= 9990000 && leftTime >= 10)
        {
            model.skillLoaderPro.fillAmount = 0;
            model.timeLb.visible = false;
        }
        else
        {
            model.skillLoaderPro.fillAmount = leftTime / skillObj.duration;
            model.timeLb.text = (CommonUtils.floatToInt1(leftTime / timeScaleVal / 1000) + 1).ToString();
            model.timeLb.visible = leftTime > 0;

            var skillCfg = GBattleSkillConfig.getG(skillObj.id);
            if (skillCfg.castType == EnumBattleSkillType.manual)
            {
                if (skillObj.triggerTime >= 0 && leftTime <= 0 && !isPlayEffect && !playData.auto)
                {
                    isPlayEffect = true;
                    model.skillEffect.logic.reLoadEffect("effects/prefabs/effect_skillReady.prefab",
                        () => { model.skillEffect.logic.playEffect(); });
                }
            }
        }
    }

    /// <summary>
    /// 释放技能
    /// </summary>
    public void castBattleManualSkill()
    {
        if (skillObj == null || playerEventRunData == null || DYBattleData.serialData(playerEventRunData.serialId).auto)
            return;
        var evt = EventCastBattleManualSkillData.create(playerEventRunData.serialId, skillObj.id);
        evt.dispatch(() =>
        {
            if (evt.code == -1)
            {
                TopTextInfoLogic.show("技能冷却中");
            }
            else
            {
                playSkillCastEffect(1);
            }
        });
    }

    /// <summary>
    /// 播放技能释放效果
    /// </summary>
    /// <param name="skillType">技能类型 1主英雄技能 2普通技能</param>
    public void playSkillCastEffect(int skillType = 2)
    {
        isPlayEffect = false;
        if (playerEventRunData == null)
        {
            return;
        }
        var battleData = DYBattleData.serialData(playerEventRunData.serialId);
        if (!battleData.auto)
        {
            model.skillEffect.logic.hideEffect();
        }

        countDownShowFlag = false;
        model.scaleAni.Play();
        model.itemEffectComp.logic.loadEffect("effects/prefabs/ui_skill_release_2.prefab", () =>
        {
            model.itemEffectComp.logic.setScale(new Vector3(145, 145, 145));
            if (skillType == 1)
            {
                model.itemEffectComp.logic.setScale(new Vector3(180, 180, 180));
            }

            model.itemEffectComp.logic.playEffect(() => { countDownShowFlag = true; });
        });
    }

    [BindSysEvent]
    private void onEventBattleAutoData(EventBattleAutoData evt)
    {
        if (skillObj == null)
        {
            return;
        }
        var skillCfg = GBattleSkillConfig.getG(skillObj.id);
        if (skillCfg.castType != EnumBattleSkillType.manual)
        {
            return;
        }
        var auto = DYBattleData.serialData(evt.battleSerialId).auto;
        if (auto)
        {
            if (isPlayEffect)
            {
                isPlayEffect = false;
                model.skillEffect.logic.hideEffect();
            }

            model.skillEffect.logic.reLoadEffect("effects/prefabs/effect_skillAuto.prefab",
                () => { model.skillEffect.logic.playEffect(); });
        }
        else
        {
            isPlayEffect = false;
            model.skillEffect.logic.hideEffect();
        }
    }

    public void resetPlayEffect()
    {
        var auto = DYBattleData.serialData(playerEventRunData.serialId).auto;
        if (auto)
        {
            model.skillEffect.logic.reLoadEffect("effects/prefabs/effect_skillAuto.prefab",
                () => { model.skillEffect.logic.playEffect(); });
            return;
        }
        isPlayEffect = false;
        model.skillEffect.logic.hideEffect();
    }
}