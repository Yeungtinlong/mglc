
using MemoryPack;
using ShineEngine;

/// <summary>
/// 玩家信息数据
/// </summary>
[MemoryPackable,UnityEngine.Scripting.Preserve]
public partial class PlayerInfoData
{
    /// <summary>
    /// 玩家名称
    /// </summary>
    public string name;

    /// <summary>
    /// 玩家头像
    /// </summary>
    public string avatar;

}