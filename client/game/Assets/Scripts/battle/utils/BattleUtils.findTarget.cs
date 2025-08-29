using System;
using System.Collections.Generic;

/// <summary>
/// 战斗工具类
/// </summary>
public static partial class BattleUtils
{
    /// <summary>
    /// 更新目标单位
    /// </summary>
    /// <param name="unit">单位</param>
    /// <param name="targetData">要更新的目标数据</param>
    /// <param name="targetConfig">目标配置</param>
    /// <param name="distanceEx">是否可扩大索敌范围</param>
    /// <returns></returns>
    public static List<ChaState> updateTargetUnit(int uniqueKey, ChaState unit, DynamicDataTargetData targetData,
        GBattleTargetConfig targetConfig, bool distanceEx = false)
    {
        var selectTargetType = targetConfig == null
            ? EnumBattleSelectTargetType.defauletTarget
            : targetConfig.selectTargetType;
        if (selectTargetType == EnumBattleSelectTargetType.reSelectTarget)
        {
            //重置默认目标
            targetData.defaultTargetUnits = findTargetHandle(unit, targetConfig, distanceEx);
            return targetData.defaultTargetUnits;
        }
        else if (selectTargetType == EnumBattleSelectTargetType.uniqueTarget)
        {
            //如果不存在唯一目标，或者唯一目标已死亡，则重新寻找
            if (!targetData.skillUniqueTargetUnitDic.ContainsKey(uniqueKey) || !hasValidTarget(targetData.skillUniqueTargetUnitDic[uniqueKey]))
            {
                //重置唯一目标
                var targetUnits = findTargetHandle(unit, targetConfig, distanceEx);
                targetData.skillUniqueTargetUnitDic[uniqueKey] = targetUnits;
            }

            return targetData.skillUniqueTargetUnitDic[uniqueKey];
        }
        else
        {
            //目标是否有效
            if (!hasValidTarget(targetData.defaultTargetUnits))
            {
                //重置默认目标
                targetData.defaultTargetUnits = findTargetHandle(unit, targetConfig, distanceEx);
            }

            return targetData.defaultTargetUnits;
        }
    }

    /// <summary>
    /// 查找符合条件的单位
    /// </summary>
    /// <param name="unit"></param>
    /// <param name="targetConfig"></param>
    /// <returns></returns>
    public static List<ChaState> findTargetHandle(ChaState unit, GBattleTargetConfig targetConfig,
        bool distanceEx = false)
    {
        List<ChaState> targetUnitList = new();
        if (targetConfig.campType == EnumBattleCampType.self)
        {
            targetUnitList.Add(unit);
            return targetUnitList;
        }

        var monsterCharacters = unit.sceneVariants().monsterManager.unitCharacters;
        var heroCharacters = unit.sceneVariants().heroManager.unitCharacters;
        if (unit.npcType == NPCType.monster)
        {
            (monsterCharacters, heroCharacters) = (heroCharacters, monsterCharacters);
        }

        var unitCharacters = targetConfig.campType == EnumBattleCampType.monster
            ? monsterCharacters
            : heroCharacters;

        // 符合基础条件的单位
        var filterUnitList = new List<ChaState>();
        // 筛选目标
        foreach (var tmpUnit in unitCharacters)
        {
            if (tmpUnit.Value.dynamicData.dead)
                continue;
            if (targetConfig.campType == EnumBattleCampType.heroNotSelf && tmpUnit.Value.unitId == unit.unitId)
                continue;
            if (targetConfig.unitType.Length > 0)
            {
                int len = targetConfig.unitType.Length;
                bool isMatch = false;
                for (int i = 0; i < len; i++)
                {
                    if (tmpUnit.Value.unitType == targetConfig.unitType[i])
                    {
                        isMatch = true;
                        break;
                    }
                }

                if (!isMatch) continue;
            }

            filterUnitList.Add(tmpUnit.Value);
        }

        if (filterUnitList.Count == 0)
        {
            return filterUnitList;
        }

        // 筛选距离
        targetUnitList = filterDistanceUnitList(filterUnitList, targetConfig.targetDistance, distanceEx);
        if (targetUnitList.Count == 0)
        {
            return targetUnitList;
        }

        // 将符合条件的单位排序,并返回指定数量单位
        targetUnitList = sortTargetUnitList(unit, targetUnitList, targetConfig.sortType, targetConfig.targetNum);

        return targetUnitList;
    }

    /// <summary>
    /// 筛选距离单位列表
    /// </summary>
    /// <param name="unitList"></param>
    /// <param name="distance"></param>
    /// <returns></returns>
    public static List<ChaState> filterDistanceUnitList(List<ChaState> unitList, int distance, bool distanceEx = false)
    {
        var resultList = new List<ChaState>();
        int i = 0;
        int len = unitList.Count;
        for (i = 0; i < len; i++)
        {
            var unit = unitList[i];
            var dis1 = BattleUtils.getDistance(unit, unit);
            if (dis1 <= distance)
            {
                resultList.Add(unit);
            }
        }

        if (resultList.Count == 0 && distanceEx)
        {
            return filterDistanceUnitList(unitList, distance * 2);
        }

        return resultList;
    }

    /// <summary>
    /// 排序目标单位列表
    /// </summary>
    /// <param name="unitList"></param>
    /// <param name="sortType"></param>
    /// <returns></returns>
    public static List<ChaState> sortTargetUnitList(ChaState unit, List<ChaState> unitList, int sortType,
        int targetCount)
    {
        if (targetCount == -1 || unitList.Count <= targetCount)
            return unitList;

        var resultList = new List<ChaState>();
        if (sortType == EnumBattleSelectTargetSortType.random)
        {
            for (int i = 0; i < targetCount; i++)
            {
                var randomIndex = (int)unit.sceneVariants().random(0, unitList.Count);
                resultList.Add(unitList[randomIndex]);
                unitList.RemoveAt(randomIndex);
                return resultList;
            }
        }

        switch (sortType)
        {
            case EnumBattleSelectTargetSortType.distanceNear:
                unitList.Sort((a, b) =>
                {
                    var dis1 = BattleUtils.getDistance(a, unit);
                    var dis2 = BattleUtils.getDistance(b, unit);
                    return dis1.CompareTo(dis2);
                });
                break;
            case EnumBattleSelectTargetSortType.distanceFar:
                unitList.Sort((a, b) =>
                {
                    var dis1 = BattleUtils.getDistance(a, unit);
                    var dis2 = BattleUtils.getDistance(b, unit);
                    return dis2.CompareTo(dis1);
                });
                break;
            case EnumBattleSelectTargetSortType.attackHigh:
                unitList.Sort((a, b) =>
                {
                    var hp1 = a.pkg[GAttributeType.Physics];
                    var hp2 = b.pkg[GAttributeType.Physics];
                    return hp2.CompareTo(hp1);
                });
                break;
            case EnumBattleSelectTargetSortType.hpHigh:
                unitList.Sort((a, b) =>
                {
                    var hp1 = a.property.resourece.hp;
                    var hp2 = b.property.resourece.hp;
                    return hp2.CompareTo(hp1);
                });
                break;
            case EnumBattleSelectTargetSortType.hpLow:
                unitList.Sort((a, b) =>
                {
                    var hp1 = a.property.resourece.hp;
                    var hp2 = b.property.resourece.hp;
                    return hp1.CompareTo(hp2);
                });
                break;
        }

        for (int i = 0; i < targetCount; i++)
        {
            resultList.Add(unitList[i]);
        }

        return resultList;
    }

    /// <summary>
    /// 是否有有效目标
    /// </summary>
    /// <param name="targetUnitList"></param>
    /// <returns></returns>
    public static bool hasValidTarget(List<ChaState> targetUnitList)
    {
        if (targetUnitList == null || targetUnitList.Count == 0)
            return false;
        int i = 0;
        int len = targetUnitList.Count;
        for (i = 0; i < len; i++)
        {
            var targetUnit = targetUnitList[i];
            if (isTargetValid(targetUnit))
            {
                return true;
            }
        }

        return false;
    }

    /// <summary>
    /// 清空目标
    /// </summary>
    /// <param name="targetData"></param>
    /// <param name="targetConfig"></param>
    public static void clearTargetHandle(int uniqueKey, DynamicDataTargetData targetData,
        GBattleTargetConfig targetConfig)
    {
        if (targetConfig.cleanTargetType == EnumBattleClearTargetType.none)
        {
            return;
        }

        if (targetConfig.cleanTargetType == EnumBattleClearTargetType.clearDefaultTarget &&
            targetData.defaultTargetUnits != null)
        {
            targetData.defaultTargetUnits.Clear();
            return;
        }

        if (targetConfig.cleanTargetType == EnumBattleClearTargetType.clearUniqueTarget)
        {
            if (targetData.skillUniqueTargetUnitDic.ContainsKey(uniqueKey))
            {
                targetData.skillUniqueTargetUnitDic.Remove(uniqueKey);
            }

            return;
        }
    }
}