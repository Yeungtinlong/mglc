/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;

public partial class LayerBattleLogic : IStateTargetObject
{
    public void onBindBattlePlayerEvent()
    {
        BattlePlayerHandleUtils.onInitHandle += onEventInit;
        BattlePlayerHandleUtils.onPlayEffectHandle += onEventPlayEffect;
        BattlePlayerHandleUtils.onClearEffectHandle += onEventClearEffect;
        BattlePlayerHandleUtils.onBeHitHandle += onBattleFloatText;
        BattlePlayerHandleUtils.onChangeHpHandle += onEventChangeHP;
        BattlePlayerHandleUtils.onUpdateSkillHandle += onEventUpdateSkill;
        BattlePlayerHandleUtils.onPlaySoundHandle += onPlaySoundHandle;
        BattlePlayerHandleUtils.onPlayAnimHandle += onEventPlayAnim;
    }

    /// <summary>
    /// 单位初始化事件
    /// </summary>
    /// <param name="serialId"></param>
    /// <param name="playerEventData"></param>
    public void onEventInit(long serialId, BattlePlayerEventData playerEventData)
    {
        if (!isSameBattle(serialId))
        {
            return;
        }

        model.roleGroup.logic.onEventInit(serialId, playerEventData);
    }

    /// <summary>
    /// 特效播放事件
    /// </summary>
    /// <param name="serialId"></param>
    /// <param name="playerEventData"></param>
    public void onEventPlayEffect(long serialId, BattlePlayerEventData playerEventData)
    {
        if (!isSameBattle(serialId))
        {
            return;
        }

        var effectId = (int) playerEventData.eventParams[0];
        var effectIndex = (int) playerEventData.eventParams[1];
        var effectType = (int) playerEventData.eventParams[2];
        var loop = playerEventData.eventParams[3] == 1 ? true : false;
        var casterNpcType = (int) playerEventData.eventParams[4];
        var casterPosStationIndex = (int) playerEventData.eventParams[5];
        var bulletTime = (float) playerEventData.eventParams[6];


        var camp = 0;
        var posStationIndex = 0;
        var pos = Vector3.zero;
        var targetRole = model.roleGroup.logic.getRoleItem(serialId, playerEventData);
        var casterRole = targetRole;
        if (casterPosStationIndex != -1)
        {
            casterRole = model.roleGroup.logic.getRoleItem(casterNpcType, casterPosStationIndex);
        }

        var direction = casterRole == null ? -1 : casterRole.roleInfo.roleAni.scaleX > 0 ? 1 : -1;

        if (effectType == EnumBattleEffectType.scene)
        {
            pos = new Vector3(model.bottomEffectGroup.width / 2, model.bottomEffectGroup.height / 2, 0);
        }
        else
        {
            var globalPos = targetRole.LocalToGlobal(Vector2.zero);
            var worldPos = model.floatingTextGroup.GlobalToLocal(globalPos);
            pos = worldPos - new Vector2(0, targetRole.height);
            camp = targetRole.logic.playerEventRunData.npcType;
            posStationIndex = targetRole.logic.playerEventRunData.posStationIndex;
        }

        string topEffectUrl = null;
        string bottomEffectUrl = null;

        if (effectId <= 0)
        {
            topEffectUrl = BattleEffectName.getEffectName(effectIndex);
        }
        else
        {
            var battleEffectConfig = GBattleEffectConfig.getG(effectId);
            if (battleEffectConfig != null)
            {
                topEffectUrl = battleEffectConfig.topEffectUrl;
                bottomEffectUrl = battleEffectConfig.bottomEffectUrl;
            }
            else if (effectIndex != -1)
            {
                topEffectUrl = BattleEffectName.getEffectName(effectIndex);
            }
        }

        var moveStartPos = Vector3.zero;
        if (bulletTime > 0)
        {
            pos += targetRole.logic.getUnitHitPoint(direction);
            var globalPos = casterRole.LocalToGlobal(Vector2.zero);
            var worldPos = model.floatingTextGroup.GlobalToLocal(globalPos);
            moveStartPos = (Vector3) worldPos - new Vector3(0, casterRole.height) +
                           casterRole.logic.getUnitAttackPoint(direction);
        }


        if (!string.IsNullOrEmpty(topEffectUrl))
            model.topEffectGroup.logic.playEffect(topEffectUrl, pos, loop, camp, posStationIndex,
                direction, moveStartPos, bulletTime);
        if (!string.IsNullOrEmpty(bottomEffectUrl))
            model.bottomEffectGroup.logic.playEffect(bottomEffectUrl, pos, loop, camp,
                posStationIndex, direction, moveStartPos, bulletTime);
    }

    /// <summary>
    /// 清除特效事件
    /// </summary>
    /// <param name="serialId"></param>
    /// <param name="playerEventData"></param>
    public void onEventClearEffect(long serialId, BattlePlayerEventData playerEventData)
    {
        if (!isSameBattle(serialId))
        {
            return;
        }

        var effectId = (int) playerEventData.eventParams[0];
        var effectIndex = (int) playerEventData.eventParams[1];
        var effectType = (int) playerEventData.eventParams[2];

        var camp = 0;
        var posStationIndex = 0;
        if (effectType != EnumBattleEffectType.scene)
        {
            var role = model.roleGroup.logic.getRoleItem(serialId, playerEventData);
            if (role != null)
            {
                camp = role.logic.playerEventRunData.npcType;
                posStationIndex = role.logic.playerEventRunData.posStationIndex;
            }
        }

        if (effectId <= 0)
        {
            model.topEffectGroup.logic.clearEffect(BattleEffectName.getEffectName(effectIndex), camp, posStationIndex);
        }
        else
        {
            var battleEffectConfig = GBattleEffectConfig.getG(effectId);
            if (battleEffectConfig != null)
            {
                if (string.IsNullOrEmpty(battleEffectConfig.topEffectUrl))
                    model.topEffectGroup.logic.clearEffect(BattleEffectName.getEffectName(effectIndex), camp,
                        posStationIndex);
                if (string.IsNullOrEmpty(battleEffectConfig.bottomEffectUrl))
                    model.bottomEffectGroup.logic.clearEffect(BattleEffectName.getEffectName(effectIndex), camp,
                        posStationIndex);
            }
            else if (effectIndex != -1)
            {
                model.topEffectGroup.logic.clearEffect(BattleEffectName.getEffectName(effectIndex), camp,
                    posStationIndex);
            }
        }
    }

    /// <summary>
    /// 战斗飘字
    /// </summary>
    private void onBattleFloatText(long serialId, BattlePlayerEventData playerEventData)
    {
        if (!isSameBattle(serialId))
        {
            return;
        }

        bool isHeal = playerEventData.eventParams[0] == 1;
        long val = (long) playerEventData.eventParams[1];
        int skillID = (int) playerEventData.eventParams[2];
        bool isCrit = playerEventData.eventParams[3] == 1;
        bool isDodge = playerEventData.eventParams[4] == 1;
        bool isParry = playerEventData.eventParams[5] == 1;
        bool isSuck = (int) playerEventData.eventParams[9] == 1;
        bool isReflect = (int) playerEventData.eventParams[10] == 1;

        Vector3 pos = Vector3.zero;

        var role = model.roleGroup.logic.getRoleItem(serialId, playerEventData);
        if (role != null)
        {
            var globalPos = role.LocalToGlobal(Vector2.zero);
            var worldPos = model.floatingTextGroup.GlobalToLocal(globalPos);
            pos = worldPos - new Vector2(0, role.height);
            pos.x -= 30;
        }

        model.floatingTextGroup.logic.showFloatText(pos, new FloatTextData()
        {
            val = val,
            isHeal = isHeal,
            isCrit = isCrit,
            isDodge = isDodge,
            isParry = isParry,
            isSuck = isSuck,
            isReflect = isReflect,
        });
    }

    /// <summary>
    /// 更新技能事件
    /// </summary>
    /// <param name="serialId"></param>
    /// <param name="playerEventData"></param>
    public void onEventChangeHP(long serialId, BattlePlayerEventData playerEventData)
    {
        if (!isSameBattle(serialId))
        {
            return;
        }

        if (playerEventData.npcType != NPCType.hero ||
            playerEventData.unitId != HeroSystemUtils.getMainHeroData().configId)
            return;

        var dyBattle = DYBattleData.serialData(serialId);
        var playerEventRunData = dyBattle.heroStateDataSMap[playerEventData.posStationIndex];
        if (playerEventRunData.hp <= 0)
        {
            model.skillList.numItems = 0;
        }
    }

    /// <summary>
    /// 更新技能事件
    /// </summary>
    /// <param name="serialId"></param>
    /// <param name="playerEventData"></param>
    public void onEventUpdateSkill(long serialId, BattlePlayerEventData playerEventData)
    {
        if (!isSameBattle(serialId))
        {
            return;
        }

        var dyBattle = DYBattleData.serialData(serialId);
        var playerEventRunData = playerEventData.npcType == NPCType.hero
            ? dyBattle.heroStateDataSMap[playerEventData.posStationIndex]
            : dyBattle.monsterStateDataSMap[playerEventData.posStationIndex];

        var updateType = (int) playerEventData.eventParams[5];
        if (updateType == 0)
        {
            refreshMainHeroSkill(playerEventRunData);
        }

        if (playerEventData.unitId == ConstantUtils.defauleMainHeroId)
        {
            for (int i = 0; i < model.skillList.numItems; i++)
            {
                var skill = (model.skillList.GetChildAt(i) as ItemBattleSkillBtn).logic;
                if (skill.skillObj.id == (int) playerEventData.eventParams[0])
                {
                    skill.resetPlayEffect();
                    break;
                }
            }
        }

        if (playerEventData.posStationIndex == ConstantUtils.npcBatllePosStationIndex)
        {
            // 战斗卡牌列表刷新
            if (updateType == 1) //展示卡牌技能图标
            {
                model.cardComp.logic.playCardSkillEffect((int) playerEventData.eventParams[0]);
            }
            else
            {
                model.cardComp.logic.refreshUI(showData.battleSerialId);
            }
        }
    }

    /// <summary>
    /// 播放音效
    /// </summary>
    /// <param name="serialId"></param>
    /// <param name="playerEventData"></param>
    public void onPlaySoundHandle(long serialId, BattlePlayerEventData playerEventData)
    {
        if (!isSameBattle(serialId))
        {
            return;
        }

        var eventParams = playerEventData.eventParams;
        string soundName = "";
        if (eventParams[0] > 0)
        {
            soundName = GBattleTimeLinePointConfig.getG((int) eventParams[0]).paramArr[0];
        }
        else
        {
            int skillID = (int) eventParams[1];
            if (skillID > 0)
            {
                var battleSkillCfg = GBattleSkillConfig.getG(skillID);
                soundName = battleSkillCfg.soundKey;
            }
        }

        if (!string.IsNullOrEmpty(soundName))
        {
            MainC.audio.playSound(soundName);
        }
    }


    /// <summary>
    /// 动画播放事件
    /// </summary>
    /// <param name="serialId"></param>
    /// <param name="playerEventData"></param>
    public void onEventPlayAnim(long serialId, BattlePlayerEventData playerEventData)
    {
        if (!isSameBattle(serialId))
        {
            return;
        }

        int aniId = (int) playerEventData.eventParams[0];
        if (aniId == BattleAnimationName.getAniIndex(BattleAnimationName.dead))
        {
            clearUnitEffect(playerEventData.npcType, playerEventData.posStationIndex);
        }
    }

    /// <summary>
    /// 是否是同一场战斗
    /// </summary>
    /// <param name="serialId"></param>
    /// <returns></returns>
    public bool isSameBattle(long serialId)
    {
        if (showData.battleSerialId != serialId)
        {
            return false;
        }

        if (_stateHelper.curState <= EnumBattleState.load)
        {
            return false;
        }

        return true;
    }

    public void unBindBattlePlayerEvent()
    {
        BattlePlayerHandleUtils.onInitHandle -= onEventInit;
        BattlePlayerHandleUtils.onPlayEffectHandle -= onEventPlayEffect;
        BattlePlayerHandleUtils.onClearEffectHandle -= onEventClearEffect;
        BattlePlayerHandleUtils.onBeHitHandle -= onBattleFloatText;
        BattlePlayerHandleUtils.onChangeHpHandle -= onEventChangeHP;
        BattlePlayerHandleUtils.onUpdateSkillHandle -= onEventUpdateSkill;
        BattlePlayerHandleUtils.onPlaySoundHandle -= onPlaySoundHandle;
        BattlePlayerHandleUtils.onPlayAnimHandle -= onEventPlayAnim;
    }
}