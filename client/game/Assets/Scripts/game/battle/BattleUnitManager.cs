using System.Collections.Generic;
using ShineEngine;
using UnityEngine;

/// <summary>
/// 战斗单位
/// </summary>
public class BattleUnitManager : IManager
{
    // 角色
    public Dictionary<int, BaseUnit> unitMap = new Dictionary<int, BaseUnit>();

    // 可销毁的单位
    public SList<BaseUnit> removeList = new SList<BaseUnit>();
    
    /// <summary>
    /// 帧刷新
    /// </summary>
    /// <param name="delay"></param>
    public virtual void onUpdate(float delay)
    {
        removeList.clear();
        foreach (var kv in unitMap)
        {
            if (kv.Value.canDestroy)
            {
                if (kv.Value.isMonster)
                {
                    removeList.add(kv.Value);    
                }
            }
            else
            {
                kv.Value.onUpdate(delay);    
            }
        }
        
        foreach (var tmpUnit in removeList)
        {
            if (unitMap.TryGetValue(tmpUnit.unitSerialId, out var unit))
            {
                unit.onDestory();
            }
            unitMap.Remove(tmpUnit.unitSerialId);
        }
    }
    
    /// <summary>
    /// 设置战斗单位死亡
    /// </summary>
    /// <param name="unitSerialId"></param>
    public void setDead(int unitSerialId)
    {
        if (unitMap.TryGetValue(unitSerialId, out var unit))
        {
            unit.dynamicData.dead = true;
        }
    }
    
    /// <summary>
    /// 是否所有单位死亡
    /// </summary>
    /// <returns></returns>
    public bool isAllDead()
    {
        foreach (var kv in unitMap)
        {
            if (kv.Value.dynamicData.dead == false)
            {
                return false;
            }
        }

        return true;
    }
    
    /// <summary>
    /// 指定单位是否死亡
    /// </summary>
    /// <param name="heroId"></param>
    /// <returns></returns>
    public bool isDead(int unitSerialId)
    {
        if (unitMap.TryGetValue(unitSerialId, out var unitObj))
        {
            return unitObj.dynamicData.dead;
        }
        return true;
    }

    /// <summary>
    /// 获取战斗单位
    /// </summary>
    /// <param name="serialId"></param>
    /// <returns></returns>
    public BaseUnit getUnitBySerialId(int serialId)
    {
        if (unitMap.TryGetValue(serialId, out var unit))
        {
            return unit;
        }

        return null;
    }

    /// <summary>
    /// 移除单位
    /// </summary>
    /// <param name="unit"></param>
    public void removeUnit(BaseUnit unit)
    {
        if (unit != null)
        {
            unitMap.Remove(unit.unitSerialId);
            
            unit.onDestory();
        }
    }
    
    /// <summary>
    /// 销毁单位
    /// </summary>
    /// <param name="slot"></param>
    public virtual void clear()
    {
        foreach (var kv in unitMap)
        {
            kv.Value.onDestory();
        }
        unitMap.Clear();
    }
}

/// <summary>
/// 创建战斗单位参数
/// </summary>
public class CreateBattleUnitParam
{
    // 单位Id
    public int unitId;
    
    // 位置参数
    public PathPosParam posParam;

    // 目标位置参数
    public PathPosParam targetPosParam;
    
    // 属性
    public List<AttributeKVData> attrKvList = new List<AttributeKVData>();

    // 位置
    public Vector2 pos;
    
    // 移动速度 
    public float moveSpeed;

    // 站台移动速度
    public float stationMoveSpeed;
    
    // 技能Id
    public List<int> skillIdList;
    
    // 发射位置
    public Vector2[] firePosArr;

    // 子弹发射位置
    public Vector2[] bulletPosArr;
    
    // npc类型
    public int npcType;

    // 第几站
    public int platform;

    // 射程
    public float atkRange;
}