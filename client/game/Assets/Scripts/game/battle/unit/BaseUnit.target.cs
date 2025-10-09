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
        var tmpList = new List<BaseUnit>();
        foreach (var kv in BattleManager.instance.getAllMonsterUnit())
        {
            if (kv.Value.isDie || !kv.Value.isEntry)
            {
                continue;
            }
            
            tmpList.Add(kv.Value);
        }

        if (tmpList.Count > 0)
        {
            var startPos = posVec;
            tmpList.Sort((a, b) => (a.posVec - startPos).sqrMagnitude.CompareTo((b.posVec - startPos).sqrMagnitude));
            return tmpList[0];
        }
        
        return null;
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
}