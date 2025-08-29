/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using System.Collections.Generic;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;

public partial class ItemBattleRoleLogic : ItemLogic
{
    public void onBindBattlePlayerEvent()
    {
        BattlePlayerHandleUtils.onChangeHpHandle += onEventChangeHP;
        BattlePlayerHandleUtils.onChangeShieldHandle += onEventChangeShield;
        BattlePlayerHandleUtils.onUpdateUnitPosHandle += onEventUpdateUnitPos;
        BattlePlayerHandleUtils.onPlayAnimHandle += onEventPlayAnim;
        BattlePlayerHandleUtils.onUpdateSkillHandle += onEventUpdateSkill;
    }

    /// <summary>
    /// 单位初始化事件
    /// </summary>
    /// <param name="serialId"></param>
    /// <param name="playerEventData"></param>
    public void onEventInit(long serialId, BattlePlayerEventData playerEventData)
    {
        if (AdventureSystemUtils.isSameUnitData(serialId, this.playerEventRunData, playerEventData))
        {
            var dyBattleData = DYBattleData.serialData(serialId);
            var data = playerEventRunData.npcType == NPCType.hero
                ? dyBattleData.heroStateDataSMap
                : dyBattleData.monsterStateDataSMap;
            refreshRole(data[playerEventData.posStationIndex],
                dyBattleData.sysState == EnumSysBattleState.inBattle ? 0 : 300);
        }
    }

    /// <summary>
    /// 血量变化事件
    /// </summary>
    /// <param name="serialId"></param>
    /// <param name="playerEventData"></param>
    public void onEventChangeHP(long serialId, BattlePlayerEventData playerEventData)
    {
        if (AdventureSystemUtils.isSameUnitData(serialId, this.playerEventRunData, playerEventData))
        {
            refreshRoleHP(playerEventData.eventParams[1] > 0, playerEventRunData.hp, playerEventRunData.maxHp);
        }
    }
    
    /// <summary>
    /// 护盾变化事件
    /// </summary>
    /// <param name="serialId"></param>
    /// <param name="playerEventData"></param>
    public void onEventChangeShield(long serialId, BattlePlayerEventData playerEventData)
    {
        if (AdventureSystemUtils.isSameUnitData(serialId, this.playerEventRunData, playerEventData))
        {
            model.roleInfo.bloodPro.logic.setShield(playerEventRunData.shield, playerEventRunData.maxHp);
        }
    }

    /// <summary>
    /// 单位位置变化事件
    /// </summary>
    /// <param name="serialId"></param>
    /// <param name="playerEventData"></param>
    public void onEventUpdateUnitPos(long serialId, BattlePlayerEventData playerEventData)
    {
        if (AdventureSystemUtils.isSameUnitData(serialId, this.playerEventRunData, playerEventData))
        {
            refreshRoleDir(playerEventRunData.pos.x - model.position.x);
            model.position = playerEventRunData.pos;
            model.roleInfo.roleAni.logic.playAnim(BattleAnimationName.run, true);
        }
    }

    /// <summary>
    /// 动画播放事件
    /// </summary>
    /// <param name="serialId"></param>
    /// <param name="playerEventData"></param>
    public void onEventPlayAnim(long serialId, BattlePlayerEventData playerEventData)
    {
        if (AdventureSystemUtils.isSameUnitData(serialId, this.playerEventRunData, playerEventData))
        {
            int aniId = (int)playerEventData.eventParams[0];
            if (playerEventRunData.hp <= 0 && aniId != BattleAnimationName.getAniIndex(BattleAnimationName.dead))
            {
                return;
            }
            model.roleInfo.roleAni.logic.playAnim(BattleAnimationName.getAniName(aniId));
        }
    }
    
    /// <summary>
    /// 更新技能事件
    /// </summary>
    /// <param name="serialId"></param>
    /// <param name="playerEventData"></param>
    public void onEventUpdateSkill(long serialId, BattlePlayerEventData playerEventData)
    {
        if (AdventureSystemUtils.isSameUnitData(serialId, this.playerEventRunData, playerEventData))
        {
            var skillId = (int)playerEventData.eventParams[0];
            List<BattlePlayerEventRunSkillObj> runSkillObjs = playerEventRunData.skilList;
            var len = runSkillObjs.Count;
            for (int i = 0; i < len; i++)
            {
                var runSkillObj = runSkillObjs[i];
                var skillCfg = GBattleSkillConfig.getG(runSkillObj.id);
                if (runSkillObj.id == skillId && skillCfg != null && skillCfg.cdProgress == 1)
                {
                    this.skillObj = runSkillObj;
                    break;
                }
            }
            
            var updateType = (int)playerEventData.eventParams[5];
            if (updateType == 1) //展示技能图标
            {
                model.roleInfo.roleSkill.logic.showRoleSkill(skillId,speed:0.8f);
            }
        }
    }
    
    public void unBindBattlePlayerEvent()
    {
        BattlePlayerHandleUtils.onChangeHpHandle -= onEventChangeHP;
        BattlePlayerHandleUtils.onChangeShieldHandle -= onEventChangeShield;
        BattlePlayerHandleUtils.onUpdateUnitPosHandle -= onEventUpdateUnitPos;
        BattlePlayerHandleUtils.onPlayAnimHandle -= onEventPlayAnim;
        BattlePlayerHandleUtils.onUpdateSkillHandle -= onEventUpdateSkill;
    }
}