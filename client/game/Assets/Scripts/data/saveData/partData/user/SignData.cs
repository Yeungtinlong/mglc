using MemoryPack;
using ShineEngine;

[MemoryPackable,UnityEngine.Scripting.Preserve]
public partial class SignData
{
    /// <summary>
    /// 签到天数
    /// </summary>
    public SafeInt days = 1;

    /// <summary>
    /// 连续签到的天数
    /// </summary>
    public SafeInt continuousDays = 0;

    /// <summary>
    /// 签到时间
    /// </summary>
    public long signTime = 0;

    /// <summary>
    /// 3,5,7天额外奖励是否领取
    /// </summary>
    public int val3 = 0;
    public int val5 = 0;
    public int val7 = 0;
}