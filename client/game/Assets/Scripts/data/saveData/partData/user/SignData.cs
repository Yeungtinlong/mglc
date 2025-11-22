using System.Collections.Generic;
using MemoryPack;
using ShineEngine;

[MemoryPackable,UnityEngine.Scripting.Preserve]
public partial class SignData
{
    // 签到天数
    public SafeInt days = 0;

    // 今日是否签到
    public SafeInt isSign = 0;

    // 视频签到天数
    public List<int> videoDaysList = new List<int>();
    
    // 签到次数
    public SafeInt signCount = 0;

    /// <summary>
    /// 今日是否已视频签到
    /// </summary>
    /// <returns></returns>
    public bool isTodayVideoSign()
    {
        return videoDaysList.Contains(days);
    }

    /// <summary>
    /// 今日是否签到
    /// </summary>
    /// <returns></returns>
    public bool isTodaySign()
    {
        return isSign == 1;
    }

    /// <summary>
    /// 是否首轮签到
    /// </summary>
    /// <returns></returns>
    public bool isSignFirst()
    {
        return signCount == 0;
    }
}