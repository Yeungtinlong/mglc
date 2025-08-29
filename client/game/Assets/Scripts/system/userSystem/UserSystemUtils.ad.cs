
/// <summary>
/// 广告
/// </summary>
public static partial class UserSystemUtils
{
    /// <summary>
    /// 快速挂机
    /// </summary>
    /// <returns>0广告已用完 1广告 2钻石</returns>
    public static int getAdIdleQuickResult()
    {
        var haveTimes = GameC.ad.haveTimes(GAdvertType.IdleQuick);
        if (haveTimes <= 0) return 0;

        var adConfig = GAdvertTypeConfig.getG(GAdvertType.IdleQuick);
        if (adConfig.dayCount - haveTimes < adConfig.adCount)
        {
            return 1;
        }

        return 2;
    }

    /// <summary>
    /// 广告今日播放次数
    /// </summary>
    /// <param name="adPoint"></param>
    /// <returns></returns>
    public static int getAdDayCount(int adPoint)
    {
        var adData = GPlayer.data.user.adData;
        if (!adData.recordDayCount.TryGetValue(adPoint, out var count))
        {
            adData.recordDayCount[adPoint] = count;
        }
        return count;
    }

    /// <summary>
    /// 需要资源
    /// </summary>
    /// <param name="adPoint"></param>
    /// <returns></returns>
    public static int getAdResCount(int adPoint)
    {
        return GAdvertTypeConfig.getG(adPoint).price;
    }

    /// <summary>
    /// 更新广告数据
    /// </summary>
    /// <param name="adPoint"></param>
    public static void updateAdData(int adPoint)
    {
        var recordDayCount = GPlayer.data.user.adData.recordDayCount;
        if (!recordDayCount.TryGetValue(adPoint, out var tmpCount))
        {
            recordDayCount.Add(adPoint, 0);
        }
        
        recordDayCount[adPoint]++;
        ADRecordData recordData = GPlayer.data.user.adData.recordData;
        var tmpCurTime = GPlayer.data.user.timeData.curServerTime;
        recordData.lastTime = tmpCurTime;
        recordData.dayCount++;
        recordData.totalCount++;
    }

    /// <summary>
    /// 重置广告数据
    /// </summary>
    public static void resetAdData()
    {
        GPlayer.data.user.adData.recordDayCount.Clear();
    }
}