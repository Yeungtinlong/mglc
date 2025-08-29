/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using System.Collections.Generic;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;

public partial class ItemBattleRoleLogic : ItemLogic
{
    private static List<int> _roleIds = new List<int>(){101, 201, 301, 401, 501, 601 };
    private int randomRoleid;
    /// <summary>
    /// 原始位置
    /// </summary>
    private Vector2 _originPos;

    public BattlePlayerEventRunData playerEventRunData;
    
    public BattlePlayerEventRunSkillObj skillObj;

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        onBindBattlePlayerEvent();
        addIntervalFunc(update);
    }

    public override void onShow()
    {
        // Ctrl.log("[ItemRole] model 显示完成 ...");
    }

    /// <summary>
    /// 刷新角色显示
    /// </summary>
    /// <param name="playerEventRunData"></param>
    public void refreshRole(BattlePlayerEventRunData playerEventRunData, int offsetX = 0)
    {
        model.typeControl.selectedIndex = playerEventRunData.npcType;
        var unitCfg = GUnitConfig.getG(playerEventRunData.unitId);
        if (playerEventRunData.npcType == NPCType.monster)
        {
            model.roleControl.selectedIndex = 4;
        }
        else
        {
            model.roleControl.selectedIndex = unitCfg.type;
        }
        this.playerEventRunData = playerEventRunData;
        refreshRolePos(playerEventRunData, offsetX);
        var rolepath = unitCfg.animation;
        if (string.IsNullOrEmpty(rolepath))
        {
            rolepath = $"generated/unit/heroAnimation_{randomRoleid}.prefab";
        }
        model.roleInfo.roleAni.logic.bindAnim(rolepath);
        playAnim(BattleAnimationName.idle, true);
        refreshRoleDir(playerEventRunData.npcType == NPCType.hero ? 1 : -1);
        model.roleInfo.bloodPro.logic.initCurVal();
        
        model.visible = true;
    }

    /// <summary>
    /// 刷新角色位置
    /// </summary>
    /// <param name="playerEventRunData"></param>
    /// <param name="offsetX"></param>
    public void refreshRolePos(BattlePlayerEventRunData playerEventRunData, int offsetX = 0)
    {
        this.playerEventRunData = playerEventRunData;
        _originPos = playerEventRunData.pos;
        var posX = _originPos.x + (this.playerEventRunData.npcType == NPCType.hero ? -offsetX : offsetX);
        model.position = new Vector3(posX, _originPos.y);
    }

    /// <summary>
    /// 刷新血量显示
    /// </summary>
    /// <param name="hp"></param>
    /// <param name="maxHp"></param>
    public void refreshRoleHP(bool isHeal,double hp, double maxHp)
    {
        model.roleInfo.bloodPro.logic.setCurVal(isHeal,hp ,maxHp);
    }

    /// <summary>
    /// 设置技能冷却时间
    /// </summary>
    /// <param name="skillCd"></param>
    public void refreshRoleSkillCd(float skillCd)
    {
        model.roleInfo.bloodPro.logic.setSkillCd(skillCd);
    }

    /// <summary>
    /// 更新角色朝向
    /// </summary>
    /// <param name="dir"></param>
    public void refreshRoleDir(float dir)
    {
        model.roleInfo.roleAni.scaleX = dir > 0 ? -1 : 1 * Math.Abs(model.roleInfo.roleAni.scaleX);
    }

    /// <summary>
    /// 战斗移动状态更新位置
    /// </summary>
    /// <param name="serialId"></param>
    /// <param name="dt"></param>
    public void battleMoveSatteUpdatePos(long serialId, int dt)
    {
        var dyBattleData = DYBattleData.serialData(serialId);
        //剩余移动距离
        var moveDistance = _originPos.x - model.position.x;
        // 剩余移动时间
        var moveTime = dyBattleData.defaultMoveTime - dyBattleData.moveTime;
        //每秒应当移动距离
        var moveSpeed = moveDistance / moveTime;
        // 移动距离
        var moveDistanceThisTime = moveSpeed * dt;
        // 移动后位置
        var newPos = new Vector3(model.position.x + moveDistanceThisTime, model.position.y, model.position.z);
        // 刷新角色位置
        model.position = newPos;
        playAnim(BattleAnimationName.run, true);
    }
    
    public void update(int dt)
    {
        if (model.visible)
        {
            model.sortingOrder = (int)model.position.y;//更新角色渲染层级
        }
        
        if (skillObj == null || playerEventRunData == null)
            return ;
        var playData = DYBattleData.serialData(playerEventRunData.serialId);
        if (playData.playModeIsOver)
        {
            return;
        }

        float leftTime = (playData.playModeTime - skillObj.triggerTime) * playerEventRunData.skillTimeScaleVal;
        refreshRoleSkillCd(leftTime / skillObj.duration);
    }

    /// <summary>
    /// 获取单位攻击点
    /// </summary>
    /// <returns></returns>
    public Vector3 getUnitAttackPoint(float direction)
    {
        var unitCfg = GUnitConfig.getG(playerEventRunData.unitId);
        Vector3 attackPoint = new Vector2(unitCfg.bulletStartDrift[0] * -direction, unitCfg.bulletStartDrift[1]);
        return attackPoint;
    }

    /// <summary>
    /// 获取单位受击点
    /// </summary>
    /// <returns></returns>
    public Vector3 getUnitHitPoint(float direction)
    {
        var unitCfg = GUnitConfig.getG(playerEventRunData.unitId);
        Vector3 attackPoint = new Vector2(unitCfg.bulletEndDrift[0] * -direction, unitCfg.bulletEndDrift[1]);
        return attackPoint;
    }
    
    /// <summary>
    /// 播放动画
    /// </summary>
    /// <param name="animName"></param>
    public void playAnim(string animName,bool loop = false)
    {
        model.roleInfo.roleAni.logic.playAnim(animName, loop);
    }

    public void clearRole()
    {
        model.visible = false;
    }

    public override void onDispose()
    {
        base.onDispose();
        unBindBattlePlayerEvent();
    }
}