using System;
using ShineEngine;
using UnityEngine;

/// <summary>
/// 只有伤害的范围发射器(比如聂小倩被动伤害)
/// </summary>
public class DamageRangeEmiter : BaseEmiter
{
    // 发射数量
    public int num;

    // 已发射数量
    public int curNum;

    // 伤害范围
    public float range;

    // 位置
    public Vector2 pos;

    // 发射完成回调
    public Action emitOverCb;
    
    public override void update(float delay)
    {
        if (curNum >= num)
        {
            return;
        }
        
        nextFireTime -= delay;
        if (nextFireTime <= 0)
        {
            curNum += 1;
            nextFireTime = fireRate;
            emit();

            if (curNum == num)
            {
                emitOverCb?.Invoke();
                
                if (skillObj != null && BattleSkillCastOverType.isEmitOver(skillObj.skillConfig.castOverType))
                {
                    if (skillObj.skillConfig.castOverTime > 0)
                    {
                        TimeDriver.instance.setTimeOut(skillObj.castOver, skillObj.skillConfig.castOverTime);    
                    }
                    else
                    {
                        skillObj.castOver();
                    }
                }
            }
        }
    }
    
    public override void emit()
    {
        if (unit == null)
        {
            Ctrl.log("发射器未设置所属对象");
            return;
        }

        if (unit.isTurretGzcx)
        {
            turretGzcxDamage();
            return;
        }
        
        var targetList = BattleUnitUtils.findRandomTargets(unit, Int32.MaxValue, pos, range);
        foreach (var targetUnit in targetList)
        {
            BattleManager.instance.damageManager.addDamage(new DamageItemData()
            {
                atkUnit = unit,
                defUnit = targetUnit,
                damageType = damageType,
                atkTime = 0,
                atkRate = atkRate,
            });
        }
    }

    /// <summary>
    /// 鬼蛛巢穴范围伤害
    /// </summary>
    public void turretGzcxDamage()
    {
        var targetList = BattleUnitUtils.findRandomTargets(unit, Int32.MaxValue, pos, range);
        foreach (var targetUnit in targetList)
        {
            var tmpAtkRate = atkRate;
            if (skillObj != null)
            {
                tmpAtkRate = skillObj.skillConfig.physics1;
                if (targeUnitSerialId == targetUnit.unitSerialId)
                {
                    tmpAtkRate = skillObj.skillConfig.physics;
                }
            }
            BattleManager.instance.damageManager.addDamage(new DamageItemData()
            {
                atkUnit = unit,
                defUnit = targetUnit,
                damageType = damageType,
                atkTime = 0,
                atkRate = tmpAtkRate,
            });
        }
    }
    
    /// <summary>
    /// 重置数据
    /// </summary>
    public override void resetData()
    {
        nextFireTime = 0f;
        curNum = 0;
    }
}