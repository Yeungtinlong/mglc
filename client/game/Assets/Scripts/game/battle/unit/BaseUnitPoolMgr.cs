using ShineEngine;

public class BaseUnitPoolMgr
{
    public UnitObjectPool unitPool = new UnitObjectPool();
    
    /// <summary>
    /// 获取战斗单位
    /// </summary>
    /// <returns></returns>
    public BaseUnit getBaseUnit()
    {
        var unit = unitPool.getOne();
        unit.resetData();
        unit.unitSerialId = BattleManager.instance.getAndIncrSerialId();
        return unit;
    }

    /// <summary>
    /// 回收战斗单位
    /// </summary>
    /// <param name="unit"></param>
    public void backToPool(BaseUnit unit)
    {
        unitPool.back(unit);
    }

    /// <summary>
    /// 销毁对象池
    /// </summary>
    public void destoryBattle()
    {
        unitPool.clear();
    }
}

/// <summary>
/// 单位对象池
/// </summary>
public class UnitObjectPool : ObjectPool<BaseUnit> {
    public UnitObjectPool() : base(() => new BaseUnit(), 512)
    {
        setReleaseFunc(releaseObject);
    }

    /// <summary>
    /// 释放对象
    /// </summary>
    /// <param name="unit"></param>
    public void releaseObject(BaseUnit unit)
    {
        unit.onDestory();
    }
}