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
    /// <summary>
    /// 移动到目标
    /// </summary>
    public void moveToTargetHandle(SkillObj skillObj,double timePassed)
    {
        var targetUnit = getTargetUnit(skillObj);
        if (!BattleUtils.isTargetValid(targetUnit))
        {
            unitState = EnumBattleUnitStateType.findTarget;
            return;
        }
        
        // 计算距离

        if (targetUnit == null)
        {
            Ctrl.errorLog("[SimpleAI] 移动 - 找不到目标,目标配置编号： " + skillObj.model.targetConfig.id);
            return;
        }
        
        double distance = BattleUtils.getDistance(chaState, targetUnit);
        if (distance <= skillObj.model.skillConfig.skillDistance)//已达到攻击距离内
        {
            unitState = EnumBattleUnitStateType.attackTarget;
        }
        else
        {
            // 计算从点a到点b的方向向量并标准化为单位向量
            Vector2 direction = (targetUnit.pos - chaState.pos).normalized;

            // 每帧以速度向目标移动
            chaState.pos += direction * (float)(chaState.pkg[GAttributeType.MoveSpeed] * timePassed);
            chaState.onUpdateUnitPosHandleEvent();
        }
    }
}