using System.Collections.Generic;
using MemoryPack;
using ShineEngine;

/// <summary>
/// 广告播放记录
/// </summary>
[MemoryPackable,UnityEngine.Scripting.Preserve]
public partial class ADRecordData
{
    /// <summary>
    /// 当日观看次数
    /// </summary>
    public int dayCount = 0;

    /// <summary>
    /// 总观看次数
    /// </summary>
    public int totalCount = 0;

    /// <summary>
    /// 最后观看时间
    /// </summary>
    public long lastTime = 0;

    /// <summary>
    /// 刷新时间(日刷新 时间戳)
    /// </summary>
    public long lastDayRefreshTime = 0;

    /// <summary>
    /// 当日广告券发放数量
    /// </summary>
    public int dayAdScrollCount = 0;
}

/// <summary>
/// 广告数据
/// </summary>

[MemoryPackable,UnityEngine.Scripting.Preserve]
public partial class ADData
{
    /// <summary>
    /// 记录广告数据
    /// </summary>
    public ADRecordData recordData = new ADRecordData();

    /// <summary>
    /// 是否免广告
    /// </summary>
    public bool isFreeAd = false;

    /// <summary>
    /// 日广告上限次数
    /// </summary>
    public Dictionary<int, int> recordDayCount = new Dictionary<int, int>();
}