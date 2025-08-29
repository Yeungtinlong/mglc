using System;
using System.Collections;
using System.Collections.Generic;
using ShineEngine;
#if NETCOREAPP
using System.Numerics;
#else
using UnityEngine;
#endif


///<summary>
///顾名思义，就是为了凑效果的，并不是真的ai结构，只是让敌人看起来运动了
///</summary>
public partial class SimpleAI
{
    public ConfigSimpleAI config = new ConfigSimpleAI();

    /// <summary>
    /// 动态数据
    /// </summary>
    public DynamicDataSimpleAI dynamicData = new DynamicDataSimpleAI();

    private ChaState chaState;

    /// <summary>
    /// 单位状态
    /// </summary>
    public int unitState;

    /// <summary>
    /// 当前目标单位
    /// </summary>
    public ChaState curTargetUnit;

    /// <summary>
    /// 当前技能唯一目标
    /// </summary>
    public Dictionary<int, ChaState> curSkillUniqueTargetUnitDic;

    public SimpleAI(ChaState chaState)
    {
        dynamicData.targetData = new();
        curSkillUniqueTargetUnitDic = new();
        this.chaState = chaState;
        unitState = EnumBattleUnitStateType.moveToTarget;
    }

    public void onUpdate(double delay)
    {
        if (chaState == null || chaState.property.resourece == null) return;

        if (chaState.property.resourece.hp > 0 && chaState.dynamicData.dead)
        {
            Ctrl.errorLog("玩家血量报错==========================严重错误");
        }

        double timePassed = delay * chaState.hasteTimeScale();

        dynamicData.atkLeftTime -= timePassed;
        // 眩晕
        if (chaState.dynamicData.controlState.dizziness != 0) return;
        // 还在某个攻击技能动作内
        if (dynamicData.atkLeftTime > 0) return;

        // 设置手动释放技能
        chaState.setMainHeroSkillAutoCast();
        
        // 获取一个可释放技能
        SkillObj skillObj = chaState.getSkillCastData();
        if (skillObj == null)
        {
            return;
        }

        updateTargetHandle(skillObj);

        if (unitState == EnumBattleUnitStateType.moveToTarget)
        {
            moveToTargetHandle(skillObj, delay);
        }

        if (unitState == EnumBattleUnitStateType.attackTarget)
        {
            attackTargetHandle(skillObj);
        }

        if (unitState == EnumBattleUnitStateType.dead)
        {
        }
    }


    /// <summary>
    /// 开始战斗
    /// </summary>
    public void startBattle()
    {
        setAtkLeftTime(0);
    }

    /// <summary>
    /// 设置攻击剩余时间
    /// </summary>
    /// <param name="time"></param>
    public void setAtkLeftTime(double time)
    {
        dynamicData.atkLeftTime = time;
    }

    public ChaState getTargetUnit(SkillObj skillObj)
    {
        ChaState targetUnit = null;
        var selectTargetType = skillObj.model.targetConfig.selectTargetType;
        if (selectTargetType == EnumBattleSelectTargetType.uniqueTarget)
        {
            if (curSkillUniqueTargetUnitDic.TryGetValue(skillObj.model.skillConfig.id, out targetUnit))
            {
                return targetUnit;
            }
        }
        else
        {
            return curTargetUnit;
        }
        return null;
    }

    /// <summary>
    /// 目标是否有效
    /// </summary>
    public bool isTargetValid(SkillObj skillObj)
    {
        var targetUnit = getTargetUnit(skillObj);

       return BattleUtils.isTargetValid(targetUnit);
    }

    public void onDestory()
    {
        chaState = null;
    }
}