using MemoryPack;
using ShineEngine;

/// <summary>
/// 登录活动信息
/// </summary>
[MemoryPackable,UnityEngine.Scripting.Preserve]
public partial class LoginActivityInfoData : BaseSaveData
{
    /// <summary>
    /// 登陆活动类型
    /// </summary>
    public int loginActivityType;

    /// <summary>
    /// 进度
    /// </summary>
    public SafeInt progress;

    /// <summary>
    /// 总进度
    /// </summary>
    public SafeInt totalprogress;

    /// <summary>
    /// 是否完成
    /// </summary>
    public bool isFinish;

    /// <summary>
    /// 是否查看
    /// </summary>
    public bool isWatch;

    /// <summary>
    /// 开始时间
    /// </summary>
    public long startTime;
}