using ShineEngine;

/// <summary>
/// 体力数据
/// </summary>
public class PowerData : BaseSaveData
{
    public PowerData()
    {
        
    }

    public PowerData(int count, long useTime)
    {
        this.count = count;
        this.lastRecoverTime = useTime;
    }

    /// <summary>
    /// 体力值
    /// </summary>
    public int count;
    /// <summary>
    /// 上次进入自动恢复时间点
    /// </summary>
    public long lastRecoverTime;

    /// <summary>
    /// 上次发送体力恢复请求时间
    /// </summary>
    public long lastSendTime;
}