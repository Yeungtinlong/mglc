using MemoryPack;
using ShineEngine;

/// <summary>
/// 用户时间数据
/// </summary>
[MemoryPackable,UnityEngine.Scripting.Preserve]
public partial class SDTimeData
{
    /// <summary>
    /// 注册时间
    /// </summary>
    public long registerTime = 0;
    
    /// <summary>
    /// 当前时间
    /// </summary>
    public long curServerTime = 0;
}