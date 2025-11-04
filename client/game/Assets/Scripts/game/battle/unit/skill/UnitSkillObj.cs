using System;

/// <summary>
/// 技能对象
/// </summary>
public class UnitSkillObj
{
    // 冷却时间
    public double cooldown;

    // 技能
    public GBattleSkillConfig skillConfig;
    
    // 发射器
    public BaseEmiter emiter;

    // 发射器
    public BaseEmiter[] emiterArr;
    
    // 技能类型
    public int skillType;

    // 自动释放
    public bool autoCast;

    // 是否手动释放了
    public bool isManual;

    // 被动释放计数
    public int bdCastCount;

    // 所属单位对象
    public BaseUnit unit;
    
    public Action pgOverCb;
    public Action bdOverCb;
    public Action dzOverCb;
    
    /// <summary>
    /// 是否可释放
    /// </summary>
    /// <returns></returns>
    public bool isCanCast()
    {
        return isPg() || // 普攻自动释放
               isBd() || // 被动自动释放
               (isDz() && autoCast) || // 自动释放
               (isDz() && isManual); // 手动释放
    }

    /// <summary>
    /// 是否普攻技能
    /// </summary>
    /// <returns></returns>
    public bool isPg()
    {
        return skillType == EnumBattleSkillType.pg;
    }
    
    /// <summary>
    /// 是否被动技能
    /// </summary>
    /// <returns></returns>
    public bool isBd()
    {
        return skillType == EnumBattleSkillType.bd;
    }
    
    /// <summary>
    /// 是否大招技能
    /// </summary>
    /// <returns></returns>
    public bool isDz()
    {
        return skillType == EnumBattleSkillType.dz;
    }

    /// <summary>
    /// 技能释放完成
    /// </summary>
    public void castOver()
    {
        if (isPg())
        {
            pgOverCb?.Invoke();
        }
        else if (isBd())
        {
            bdOverCb?.Invoke();
        }
        else if (isDz())
        {
            dzOverCb?.Invoke();
        }
    }
}