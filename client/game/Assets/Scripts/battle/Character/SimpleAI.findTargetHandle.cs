using System;
using System.Collections;
using System.Collections.Generic;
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
    /// <summary>
    /// 寻找目标
    /// </summary>
    public void updateTargetHandle(SkillObj skillObj)
    {
        // 目标是否有效
        if (isTargetValid(skillObj))
        {
            if (unitState == EnumBattleUnitStateType.findTarget)
            {
                unitState = EnumBattleUnitStateType.moveToTarget;
            }
            return;
        }

        var targetUnitList = BattleUtils.updateTargetUnit(skillObj.model.skillConfig.id, chaState, dynamicData.targetData, skillObj.model.targetConfig);

        if (targetUnitList == null || targetUnitList.Count == 0)
        {
            unitState = EnumBattleUnitStateType.findTarget;
            //设置技能等待时间
            skillObj.setWaitTime(skillObj.initWaitTime);
            return;
        }

        var targetUnit = setTargetHandle(targetUnitList);
        
        var selectTargetType = skillObj.model.targetConfig.selectTargetType;
        if (selectTargetType == EnumBattleSelectTargetType.uniqueTarget)
        {
            curSkillUniqueTargetUnitDic[skillObj.model.skillConfig.id] = targetUnit;
        }
        else
        {
            curTargetUnit = targetUnit;
        }

        if (unitState == EnumBattleUnitStateType.findTarget)
        {
            unitState = EnumBattleUnitStateType.moveToTarget;
        }
    }

    /// <summary>
    ///获取目标列表中距离最近的目标
    /// </summary>
    /// <param name="targetUnitList"></param>
    public ChaState setTargetHandle(List<ChaState> targetUnitList)
    {
        ChaState resultTargetUnit = null;
        int i = 0;
        int len = targetUnitList.Count;
        for (i = 0; i < len; i++)
        {
            var targetUnit = targetUnitList[i];
            if (!targetUnit.dynamicData.dead)
            {
                if (!BattleUtils.isTargetValid(resultTargetUnit))
                {
                    resultTargetUnit = targetUnit;
                }
                else
                {
                    var dis1 = BattleUtils.getDistance(resultTargetUnit, chaState);
                    var dis2 = BattleUtils.getDistance(targetUnit, chaState);
                    if (dis2 < dis1)
                    {
                        resultTargetUnit = targetUnit;
                    }
                }
            }
        }
        
        return resultTargetUnit;
    }

    /// <summary>
    /// 获取目标列表
    /// </summary>
    /// <param name="skillObj"></param>
    /// <returns></returns>
    public List<ChaState> getTargetList(SkillObj skillObj)
    {
        var selectTargetType = skillObj.model.targetConfig.selectTargetType;
        if (selectTargetType == EnumBattleSelectTargetType.uniqueTarget)
        {
            return dynamicData.targetData.skillUniqueTargetUnitDic[skillObj.model.skillConfig.id];
        }
        else
        {
            return dynamicData.targetData.defaultTargetUnits;
        }
    }
}