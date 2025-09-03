using ShineEngine;
using UnityEngine;

/// <summary>
/// 战斗单位
/// </summary>
public class BattleUnitManager : IManager
{
    // 角色
    public SMap<int, BaseUnit> unitMap = new SMap<int, BaseUnit>();
    
    /// <summary>
    /// 设置所有单位为战斗状态
    /// </summary>
    public void setAllUnitIsBattleing(bool isBattleing)
    {
        foreach (var unitObj in unitMap)
        {
            unitObj.dynamicData.isBattleing = isBattleing;
        }
    }
    
    /// <summary>
    /// 帧刷新
    /// </summary>
    /// <param name="delay"></param>
    public void onUpdate(float delay)
    {
        foreach (var unitObj in unitMap)
        {
            unitObj.onUpdate(delay);
        }
    }
    
    /// <summary>
    /// 是否所有单位死亡
    /// </summary>
    /// <returns></returns>
    public bool isAllDead()
    {
        foreach (var unitOj in unitMap)
        {
            if (unitOj.dynamicData.dead == false)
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
        if (unitMap.tryGetValue(unitSerialId, out var unitObj))
        {
            return unitObj.dynamicData.dead;
        }
        return true;
    }
    
    /// <summary>
    /// 销毁单位
    /// </summary>
    /// <param name="slot"></param>
    public void clear()
    {
        foreach (var unitObj in unitMap)
        {
            unitObj.onDestory();
        }
        
        unitMap.clear();
    }
}

/// <summary>
/// 创建战斗单位参数
/// </summary>
public class CreateBattleUnitParam
{
    // 单位Id
    public int unitId;
    
    // 战斗单位
    public GameObject unitObj;
    
    // 位置参数
    public PathPosParam posParam;

    // 目标位置参数
    public PathPosParam targetPosParam;
}