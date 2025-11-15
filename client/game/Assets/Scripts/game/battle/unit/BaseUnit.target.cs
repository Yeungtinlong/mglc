using System.Collections.Generic;
using ShineEngine;
using UnityEngine;

/// <summary>
/// 技能
/// </summary>
public partial class BaseUnit
{
    /// <summary>
    /// 寻找攻击目标
    /// </summary>
    public SList<BaseUnit> findTarget(BattleFindTargetParam param)
    {
        var targetList = new SList<BaseUnit>();
        
        if (param.count == 0 && param.emiter != null)
        {
            var emiterConfig = GBattleEmiterConfig.getG(param.emiter.id);
            param.count = emiterConfig.num; 
        }
        
        if (param.findTargetType == BattleFindTargetType.nearest) // 距离最近
        {
            targetList = findNearestTargets(param);
        }
        else if (param.findTargetType == BattleFindTargetType.random) // 随机目标
        {
            targetList = findRandomTargets(param);
        }
        else if (param.findTargetType == BattleFindTargetType.farthest) // 距离最远
        {
            targetList = findFarthestTargets(param);
        }
        else if (param.findTargetType == BattleFindTargetType.hpHighest) // 血量最高
        {
            targetList = findHpHighestTargets(param);
        }
        else if (param.findTargetType == BattleFindTargetType.hpLowest) // 血量最低
        {
            targetList = findHpLowestTargets(param);
        }
        else if (param.findTargetType == BattleFindTargetType.petFirstRandom) // 宠物优先, 随机选敌
        {
            targetList = findRandomTargets(param);
        }
        else
        {
            var targetUnit = randomOneUnit();
            if (targetUnit != null)
            {
                targetList.Add(targetUnit);    
            }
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
            if (!monster.isMonsterCanSelect())
            {
                continue;
            }
            
            // 在攻击范围以内
            float distanceSqr = (monster.posVec - posVec).sqrMagnitude;
            if (distanceSqr < minDistanceSqr && distanceSqr <= sqrAtkRange)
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
         // 在射程范围内随机一个目标
        var unitMap = BattleManager.instance.monsterUnitManager.unitMap;
        var tmpList = new SList<BaseUnit>();
        foreach (var kv in unitMap)
        {
            if (!kv.Value.isMonsterCanSelect())
            {
                continue;
            }
            
            // 检查目标是否在攻击范围内
            float distanceSqr = (kv.Value.posVec - posVec).sqrMagnitude;
            if (distanceSqr <= sqrAtkRange)
            {
                tmpList.Add(kv.Value);
            }
        }

        if (tmpList.Count > 0)
        {
            return tmpList[Random.Range(0, tmpList.Count)];
        }
        
        return null;
    }
    
    /// <summary>
    /// 寻找最近的N个目标
    /// </summary>
    /// <param name="count">需要寻找的目标数量</param>
    /// <returns>最近的N个目标单位列表</returns>
    private SList<BaseUnit> findNearestTargets(BattleFindTargetParam param)
    {
        int count = param.count;
        
        SList<BaseUnit> targets = new SList<BaseUnit>();
        List<float> distances = new List<float>();
    
        // 获取所有怪物单位
        var monsterUnits = BattleManager.instance.monsterUnitManager.unitMap;
    
        foreach (var kvp in monsterUnits)
        {
            var monster = kvp.Value;
            if (!monster.isMonsterCanSelect() || heroData.noAtkUnitMap.tryGetValue(monster.unitId, out var _))
            {
                continue;
            }
        
            // 检查目标是否在攻击范围内
            float distanceSqr = (monster.posVec - posVec).sqrMagnitude;
            if (!param.isMaxRange)
            {
                if (distanceSqr > sqrAtkRange)
                {
                    continue;
                }    
            }
        
            // 插入排序，保持距离从小到大
            int insertIndex = 0;
            for (int i = 0; i < distances.Count; i++)
            {
                if (distanceSqr < distances[i])
                {
                    insertIndex = i + 1;
                }
                else
                {
                    break;
                }
            }
        
            targets.insert(insertIndex, monster);
            distances.Insert(insertIndex, distanceSqr);
        
            // 保持列表长度不超过count
            if (targets.Count > count)
            {
                targets.remove(0);
                distances.RemoveAt(0);
            }
        }
    
        return targets;
    }
    
    /// <summary>
    /// 寻找最远的N个目标
    /// </summary>
    private SList<BaseUnit> findFarthestTargets(BattleFindTargetParam param)
    {
        var count = param.count;
        
        SList<BaseUnit> targets = new SList<BaseUnit>();
        List<float> distances = new List<float>();
        
        // 获取所有怪物单位
        var monsterUnits = BattleManager.instance.monsterUnitManager.unitMap;
        foreach (var kvp in monsterUnits)
        {
            var monster = kvp.Value;
            if (!monster.isMonsterCanSelect() || heroData.noAtkUnitMap.tryGetValue(monster.unitId, out var _))
            {
                continue;
            }
            
            // 检查目标是否在攻击范围内
            float distanceSqr = (monster.posVec - posVec).sqrMagnitude;

            if (!param.isMaxRange)
            {
                if (distanceSqr > sqrAtkRange)
                {
                    continue;   
                }    
            }
            
            // 插入排序，保持距离从大到小
            int insertIndex = 0;
            for (int i = 0; i < distances.Count; i++)
            {
                if (distanceSqr > distances[i])
                {
                    insertIndex = i + 1;
                }
                else
                {
                    break;
                }
            }
            
            targets.insert(insertIndex, monster);
            distances.Insert(insertIndex, distanceSqr);
            
            // 保持列表长度不超过count
            if (targets.Count > count)
            {
                targets.remove(0);
                distances.RemoveAt(0);
            }
        }
        
        return targets;
    }
    
    /// <summary>
    /// 随机选取在射程范围内的N个目标单位
    /// </summary>
    /// <param name="count">需要选取的目标数量</param>
    /// <returns>随机选取的在射程范围内的目标单位列表</returns>
    private SList<BaseUnit> findRandomTargets(BattleFindTargetParam param)
    {
        var count = param.count;
        
        var unitMap = BattleManager.instance.monsterUnitManager.unitMap;
        var targetList = new SList<BaseUnit>();

        // 收集所有在射程范围内的有效目标单位
        foreach (var kv in unitMap)
        {
            var target = kv.Value;
            
            if (target.isMonsterCanSelect() && !heroData.noAtkUnitMap.tryGetValue(target.unitId, out var _))
            {
                if (param.isMaxRange)
                {
                    targetList.Add(target);
                }
                else
                {
                    // 检查目标是否在攻击范围内
                    float distanceSqr = (target.posVec - posVec).sqrMagnitude;
                    if (distanceSqr <= sqrAtkRange)
                    {
                        targetList.Add(target);
                    }
                }
            }
        }

        // 如果有效目标数量小于等于需要的数量，直接返回所有有效目标
        if (targetList.Count <= count)
        {
            return targetList;
        }

        // 随机选取N个目标
        var randomTargets = new SList<BaseUnit>();
        var randomIndices = new SList<int>();
    
        // 生成不重复的随机索引
        while (randomTargets.Count < count && randomIndices.Count < targetList.Count)
        {
            int randomIndex = Random.Range(0, targetList.Count);
        
            // 确保不会添加重复的索引
            if (!randomIndices.contains(randomIndex))
            {
                randomIndices.Add(randomIndex);
                randomTargets.Add(targetList[randomIndex]);
            }
        }

        return randomTargets;
    }
    
    /// <summary>
    /// 选取在射程范围内的血量最高的N个目标单位
    /// </summary>
    /// <param name="count">需要选取的目标数量</param>
    /// <returns>随机选取的在射程范围内的目标单位列表</returns>
    public SList<BaseUnit> findHpHighestTargets(BattleFindTargetParam param)
    {
        var count = param.count;
        
        SList<BaseUnit> targetList = new SList<BaseUnit>();
        List<float> hpValues = new List<float>();
    
        // 获取所有怪物单位
        var monsterUnits = BattleManager.instance.monsterUnitManager.unitMap;
        foreach (var kvp in monsterUnits)
        {
            var monster = kvp.Value;
            if (!monster.isMonsterCanSelect() || heroData.noAtkUnitMap.tryGetValue(monster.unitId, out var _))
            {
                continue;
            }
        
            // 检查目标是否在攻击范围内
            if (!param.isMaxRange)
            {
                float distanceSqr = (monster.posVec - posVec).sqrMagnitude;
                if (distanceSqr > sqrAtkRange)
                {
                    continue;
                }    
            }
        
            // 按血量从高到低排序
            int insertIndex = 0;
            for (int i = 0; i < hpValues.Count; i++)
            {
                if (monster.hp > hpValues[i])
                {
                    insertIndex = i;
                    break;
                }
                else
                {
                    insertIndex = i + 1;
                }
            }
        
            targetList.insert(insertIndex, monster);
            hpValues.Insert(insertIndex, monster.hp);
            
            // 保持列表长度不超过count
            if (targetList.Count > count)
            {
                targetList.remove(targetList.Count - 1);
                hpValues.RemoveAt(hpValues.Count - 1);
            }
        }
    
        return targetList;
    }
    
    /// <summary>
    /// 选取在射程范围内的血量最低的N个目标单位
    /// </summary>
    /// <param name="count">需要选取的目标数量</param>
    /// <returns>随机选取的在射程范围内的目标单位列表</returns>
    public SList<BaseUnit> findHpLowestTargets(BattleFindTargetParam param)
    {
        var count = param.count;
        SList<BaseUnit> targetList = new SList<BaseUnit>();
        List<float> hpValues = new List<float>();

        // 获取所有怪物单位
        var monsterUnits = BattleManager.instance.monsterUnitManager.unitMap;
        foreach (var kvp in monsterUnits)
        {
            var monster = kvp.Value;
            if (!monster.isMonsterCanSelect() || heroData.noAtkUnitMap.tryGetValue(monster.unitId, out var _))
            {
                continue;
            }

            // 检查目标是否在攻击范围内
            if (!param.isMaxRange)
            {
                float distanceSqr = (monster.posVec - posVec).sqrMagnitude;
                if (distanceSqr > sqrAtkRange)
                {
                    continue;
                }    
            }

            // 按血量从低到高排序
            int insertIndex = 0;
            for (int i = 0; i < hpValues.Count; i++)
            {
                if (monster.hp < hpValues[i])
                {
                    insertIndex = i;
                    break;
                }
                else
                {
                    insertIndex = i + 1;
                }
            }

            targetList.insert(insertIndex, monster);
            hpValues.Insert(insertIndex, monster.hp);

            // 保持列表长度不超过count
            if (targetList.Count > count)
            {
                targetList.remove(targetList.Count - 1);
                hpValues.RemoveAt(hpValues.Count - 1);
            }
        }

        return targetList;
    }
}