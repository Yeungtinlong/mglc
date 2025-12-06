
using System;
using UnityEngine;

public partial class RotateEmiter
{
    // 上次发射时间
    public float nextFireTime;
    
    /// <summary>
    /// 伤害
    /// </summary>
    /// <param name="delay"></param>
    public void damage(float delay)
    {
        nextFireTime -= delay;
        if (nextFireTime > 0)
        {
            return;
        }

        nextFireTime = fireRate;
        var targetList = BattleUnitUtils.findRandomTargets(unit, Int32.MaxValue, unit.posVec, range);
        foreach (var targetUnit in targetList)
        {
            BattleManager.instance.damageManager.addDamage(new DamageItemData()
            {
                atkUnit = unit,
                defUnit = targetUnit,
                damageType = damageType,
                atkTime = 0,
                atkRate = atkRate,
                atkCb = () =>
                {
                    // 命中特效
                    var bulletConfig = GBattleBulletConfig.getG(bulletId);
                    if (bulletConfig.effectid2 > 0)
                    {
                        DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                        {
                            type = Battle2SceneType.bulletHitEffect,
                            bulletId = bulletId,
                            pos = targetUnit.posVec,
                            serialId = targetUnit.unitSerialId,
                        });
                    }
                },
            });

            handleBxDamage(targetUnit);
        }
    }
}