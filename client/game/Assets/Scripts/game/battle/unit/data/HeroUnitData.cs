using ShineEngine;
using UnityEngine;

/// <summary>
/// 英雄单位数据
/// </summary>
public class HeroUnitData
{
    // 怒气值
    public int rageVal;

    // 命中技能对象
    public UnitSkillObj hitSkillObj;

    // 普攻计数 
    public int pgAtkCount;

    // 被动/大招释放时间
    public float pgCastTime;
    public float bdCastTime;
    public float dzCastTime;

    // 穿透加成
    public int ctAddCount;

    // 伤害加成
    public float damageAddVal;

    // 增加子弹数
    public int bulletNum;

    // 射程增加
    public float rangeAddVal;

    // 基座伤害加成
    public float pedestalDamageVal;

    // 基座射程加成
    public float pedetalRangeAddVal;

    // 基座攻速加成
    public float pedestalSpeedVal;

    // 定身
    public float dsVal;
    
    // 不能被攻击的单位
    public SMap<int, bool> noAtkUnitMap = new SMap<int, bool>();
    
    /// <summary>
    /// 加怒气值
    /// </summary>
    /// <param name="val"></param>
    public void addRageVal(int val)
    {
        if (rageVal > GConstant.RageMax)
        {
            return;
        }
        
        rageVal += val;
        if (rageVal > GConstant.RageMax)
        {
            rageVal = GConstant.RageMax;
        }
    }

    /// <summary>
    /// 重置怒气值
    /// </summary>
    public void resetRageVal()
    {
        rageVal = 0;
    }

    /// <summary>
    /// 是否可以释放大招
    /// </summary>
    /// <returns></returns>
    public bool isCanCastDz()
    {
        return rageVal >= GConstant.RageMax;
    }

    /// <summary>
    /// 普攻是否释放中
    /// </summary>
    /// <returns></returns>
    public bool isPgCasting()
    {
        if (pgCastTime > 0 && pgCastTime + 5 <= Time.time)
        {
            pgCastTime = 0;
        }

        return pgCastTime > 0;
    }

    
    /// <summary>
    /// 被动是否释放中
    /// </summary>
    /// <returns></returns>
    public bool isBdCasting()
    {
        if (bdCastTime > 0 && bdCastTime + 5 <= Time.time)
        {
            bdCastTime = 0;
        }

        return bdCastTime > 0;
    }
    
    /// <summary>
    /// 大招是否释放中
    /// </summary>
    /// <returns></returns>
    public bool isDzCasting()
    {
        if (dzCastTime > 0 && dzCastTime + 5 <= Time.time)
        {
            dzCastTime = 0;
        }

        return dzCastTime > 0;
    }
}