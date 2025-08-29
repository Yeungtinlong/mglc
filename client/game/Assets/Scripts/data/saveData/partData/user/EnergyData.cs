
using ShineEngine;

public class EnergyData
{
    /// <summary>
    /// 体力数
    /// </summary>
    public SafeInt count = 0;

    /// <summary>
    /// 记录恢复时间
    /// </summary>
    public long useTime = 0;
    
    public EnergyData(SafeInt count, long useTime)
    {
        this.count = count;
        this.useTime = useTime;
    }

    public EnergyData()
    {
    }
}
