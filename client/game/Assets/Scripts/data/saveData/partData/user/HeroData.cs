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
}
