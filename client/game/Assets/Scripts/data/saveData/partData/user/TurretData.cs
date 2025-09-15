using System.Collections.Generic;
using MemoryPack;
using ShineEngine;

/// <summary>
/// 炮台数据
/// </summary>
[MemoryPackable,UnityEngine.Scripting.Preserve]
public partial class TurretData
{
    // 炮台数据
    public Dictionary<int, TurretItemData> turretItemDict = new();
}

/// <summary>
/// 单个炮台数据
/// </summary>
[MemoryPackable,UnityEngine.Scripting.Preserve]
public partial class TurretItemData
{
    // id
    public SafeInt id;

    // 等级
    public SafeInt level;
}