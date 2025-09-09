
using MemoryPack;
using ShineEngine;

[MemoryPackable, UnityEngine.Scripting.Preserve]
public partial class EnergyData
{
    /// <summary>
    /// 体力数
    /// </summary>
    public SafeInt count = 0;

    /// <summary>
    /// 上次恢复时间
    /// </summary>
    public long lastRecoverTime = 0;
}
