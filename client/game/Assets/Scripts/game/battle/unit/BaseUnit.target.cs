using System.Collections.Generic;
using UnityEngine;

/// <summary>
/// 技能
/// </summary>
public partial class BaseUnit
{
    /// <summary>
    /// 寻找攻击目标
    /// </summary>
    public List<BaseUnit> findTarget(UnitSkillObj skillObj)
    {
        var targetList = new List<BaseUnit>();

        BaseUnit targetUnit = null;
        if (skillObj.skillConfig.targeting == 1)
        {
            targetUnit = findNearestUnit();
        }
        else
        {
            targetUnit = randomOneUnit();
        }

        if (targetUnit != null)
        {
            targetList.Add(targetUnit);    
        }
        return targetList;
    }

    /// <summary>
    /// 选最近的单位
    /// </summary>
    /// <returns></returns>
    public BaseUnit findNearestUnit()
    {
        BaseUnit nearestUnit = null;
        float minDistanceSqr = float.MaxValue;
    
        // 获取所有怪物单位
        var monsterUnits = BattleManager.instance.monsterUnitManager.unitMap;
        foreach (var kvp in monsterUnits)
        {
            var monster = kvp.Value;
            if (monster == null || monster.isDie || !monster.isEntry)
            {
                continue;
            }
            
            // 在攻击范围以内
            float distanceSqr = (monster.posVec - posVec).sqrMagnitude;
            if (distanceSqr < minDistanceSqr && distanceSqr <= dynamicData.sqrAtkRange)
            {
                minDistanceSqr = distanceSqr;
                nearestUnit = monster;
            }
        }
    
        return nearestUnit;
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
            if (kv.Value.isDie || !kv.Value.isEntry) continue;
            
            tmpList.Add(kv.Value);
        }

        if (tmpList.Count > 0)
        {
            return tmpList[Random.Range(0, tmpList.Count)];
        }
        
        return null;
    }
    
    /// <summary>
    /// 寻找最远的N个目标
    /// </summary>
    private List<BaseUnit> FindFarthestTargets(int count)
    {
        List<BaseUnit> targets = new List<BaseUnit>();
        List<float> distances = new List<float>();
        
        // 获取所有怪物单位
        var monsterUnits = BattleManager.instance.monsterUnitManager.unitMap;
        
        foreach (var kvp in monsterUnits)
        {
            var monster = kvp.Value;
            if (monster == null || monster.isDie) continue;
            
            float distance = Vector2.Distance(posVec, monster.posVec);
            
            // 插入排序，保持距离从大到小
            int insertIndex = 0;
            for (int i = 0; i < distances.Count; i++)
            {
                if (distance > distances[i])
                {
                    insertIndex = i + 1;
                }
                else
                {
                    break;
                }
            }
            
            targets.Insert(insertIndex, monster);
            distances.Insert(insertIndex, distance);
            
            // 保持列表长度不超过count
            if (targets.Count > count)
            {
                targets.RemoveAt(targets.Count - 1);
                distances.RemoveAt(distances.Count - 1);
            }
        }
        
        return targets;
    }
}