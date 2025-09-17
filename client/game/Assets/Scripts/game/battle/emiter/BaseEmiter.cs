using System.Collections.Generic;
using UnityEngine;

public class BaseEmiter : IEmiter
{
    // 发射位置
    public Vector2 firePos;
    
    // 发射速度
    public float fireRate = 3f;
    
    // 下次发射时间
    public float nextFireTime = 0f;

    // 战斗单位
    public BaseUnit unit;
    
    /// <summary>
    /// 帧更新
    /// </summary>
    /// <param name="delay"></param>
    public void update(float delay)
    {
        if (nextFireTime == 0)
        {
            nextFireTime = Time.time + fireRate;
        }
        
        if (Time.time >= nextFireTime)
        {
            nextFireTime = Time.time + fireRate;
            emit();
        }
    }
    
    /// <summary>
    /// 发射
    /// </summary>
    public virtual void emit()
    {
    }

    /// <summary>
    /// 随机一个目标单位
    /// </summary>
    /// <returns></returns>
    public BaseUnit randomOneUnit()
    {
        var unitMap = BattleManager.instance.monsterUnitManager.unitMap;

        var tmpList = new List<BaseUnit>();
        foreach (var kv in unitMap)
        {
            if (kv.Value.isDie) continue;
            
            tmpList.Add(kv.Value);
        }

        if (tmpList.Count > 0)
        {
            return tmpList[Random.Range(0, tmpList.Count)];
        }
        
        return null;
    }
}