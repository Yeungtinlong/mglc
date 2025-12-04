using System.Collections.Generic;
using ShineEngine;
using UnityEngine;

public partial class BattleUnitUtils
{
    /// <summary>
    /// 随机选取在射程范围内的N个目标单位
    /// </summary>
    /// <param name="count">需要选取的目标数量</param>
    /// <param name="startPos">起始位置</param>
    /// <param name="range">范围</param>
    /// <returns>随机选取的在射程范围内的目标单位列表</returns>
    public static SList<BaseUnit> findRandomTargets(BaseUnit unit, int count, Vector2 startPos, float range)
    {
        range *= range;
        var unitMap = BattleManager.instance.monsterUnitManager.unitMap;
        var targetList = new SList<BaseUnit>();

        // 收集所有在射程范围内的有效目标单位
        foreach (var kv in unitMap)
        {
            var target = kv.Value;
            if (target.isMonsterCanSelect() && !unit.heroData.noAtkUnitMap.tryGetValue(target.unitId, out var _))
            {
                // 检查目标是否在攻击范围内
                float distanceSqr = (target.posVec - startPos).sqrMagnitude;
                if (distanceSqr <= range)
                {
                    targetList.Add(target);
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
}