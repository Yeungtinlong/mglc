using System;
using ShineEngine;

/// <summary>
/// 只有伤害发射器(对特定目标一直产生伤害)
/// </summary>
public class DamageEmiter : BaseEmiter
{
    // 发射数量
    public int num;

    // 已发射数量
    public int curNum;

    // 目标单位
    public BaseUnit targetUnit;
    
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

        if (!targetUnit.isMonsterCanSelect())
        {
            return;
        }
        
        BattleManager.instance.damageManager.addDamage(new DamageItemData()
        {
            atkUnit = unit,
            defUnit = targetUnit,
            damageType = damageType,
            atkTime = 0,
            atkRate = atkRate,
        });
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