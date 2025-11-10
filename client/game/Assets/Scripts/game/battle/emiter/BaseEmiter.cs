using System.Collections.Generic;
using ShineEngine;
using UnityEngine;

public class BaseEmiter : IEmiter
{
    // id
    public int id;
    
    // 发射位置
    public Vector2 firePos;
    
    // 子弹发射位置
    public Vector2 bulletPos;
    
    // 发射速度
    public float fireRate = 3f;
    
    // 下次发射时间
    public float nextFireTime = 0f;

    // 战斗单位
    public BaseUnit unit;

    // 目标对象列表
    public SList<BaseUnit> targetUnitList;

    // 子弹Id
    public int bulletId;

    // 移动速度
    public float moveSpeed;

    // 伤害类型 1普攻 2被动 3大招
    public int damageType = BattleDamageType.none;

    // 技能对象
    public UnitSkillObj skillObj;

    // 伤害比例
    public float atkRate = 1F;
    
    // 施法特效Id
    public int bulletEffectSerialId;

    // 如果是多发射器，该发射器的索引
    public int emitIndex;

    // 子弹飞行范围
    public float bulletFlyMaxRange;

    // 目标Id
    public int targeUnitSerialId;
    
    /// <summary>
    /// 帧更新
    /// </summary>
    /// <param name="delay"></param>
    public virtual void update(float delay)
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
    /// 重置数据
    /// </summary>
    public virtual void resetData()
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
    
    /// <summary>
    /// 随机一个方向向量
    /// </summary>
    /// <returns></returns>
    public static Vector2 randomDir()
    {
        return Random.insideUnitCircle.normalized;
    }
}