using System.Collections.Generic;
using MemoryPack;

/// <summary>
/// 成就
/// </summary>
[MemoryPackable,UnityEngine.Scripting.Preserve]
public partial class AchievementData
{
    // 成就
    public Dictionary<int, AchievementItemData> itemDict = new Dictionary<int, AchievementItemData>();
}

/// <summary>
/// 成就条目数据
/// </summary>
[MemoryPackable,UnityEngine.Scripting.Preserve]
public partial class AchievementItemData
{
    // 类型
    public int type;
    
    // 进度
    public int pro;
}