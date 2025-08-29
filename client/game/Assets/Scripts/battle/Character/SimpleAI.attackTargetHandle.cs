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
    /// 攻击目标
    /// </summary>
    /// <param name="timePassed"></param>
    public void attackTargetHandle(SkillObj skillObj)
    {
        var targetUnit = getTargetUnit(skillObj);
        if (!BattleUtils.isTargetValid(targetUnit))
        {
            unitState = EnumBattleUnitStateType.findTarget;
            return;
        }


        if (targetUnit == null)
        {
            Ctrl.errorLog("[SimpleAI] 攻击 - 找不到目标,目标配置编号： " + skillObj.model.targetConfig.id);
            return;
        }

        // 计算距离
        double distance = BattleUtils.getDistance(chaState, targetUnit);
        if (distance > skillObj.model.skillConfig.skillDistance) //不在范围内
        {
            unitState = EnumBattleUnitStateType.moveToTarget;
            return;
        }
        chaState.castSkill(skillObj);
        clearTargetHandle(skillObj);
    }

    public void clearTargetHandle(SkillObj skillObj)
    {
        var targetConfig = skillObj.model.targetConfig;
        BattleUtils.clearTargetHandle(skillObj.model.skillConfig.id, dynamicData.targetData, targetConfig);
        if (targetConfig.cleanTargetType == EnumBattleClearTargetType.clearDefaultTarget)
        {
            curTargetUnit = null;
        }
        else if (targetConfig.cleanTargetType == EnumBattleClearTargetType.clearUniqueTarget)
        {
            if (curSkillUniqueTargetUnitDic.ContainsKey(skillObj.model.skillConfig.id))
            {
                curSkillUniqueTargetUnitDic.Remove(skillObj.model.skillConfig.id);
            }
        }
    }
}