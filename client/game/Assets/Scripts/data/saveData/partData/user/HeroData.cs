using System.Collections.Generic;
using MemoryPack;
using ShineEngine;

/// <summary>
/// 英雄数据
/// </summary>
[MemoryPackable,UnityEngine.Scripting.Preserve]
public partial class HeroData
{
    // 英雄数据
    public Dictionary<int, HeroItemData> heroItemDict = new();
}

/// <summary>
/// 单个英雄数据
/// </summary>
[MemoryPackable,UnityEngine.Scripting.Preserve]
public partial class HeroItemData
{
    // id
    public SafeInt id;

    // 等级
    public SafeInt level;

    // 上阵位置
    public SafeInt pos;
}

/// <summary>
/// 临时英雄数据(不持久化)
/// </summary>
public class TmpHeroItemData
{
    // 普攻技能等级
    public int pgLevel;
    // 被动技能等级
    public int bdLevel;
    // 大招技能等级
    public int dzLevel;
    // 伤害值
    public int damageVal;
}
