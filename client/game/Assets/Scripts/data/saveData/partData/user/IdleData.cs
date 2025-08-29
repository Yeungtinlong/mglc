using System.Collections.Generic;
using MemoryPack;

/// <summary>
/// 巡逻数据
/// </summary>
[MemoryPackable,UnityEngine.Scripting.Preserve]
public partial class IdleData
{
    // 上次领取奖励时间
    public long lastReceiveRewardTime = 0;

    // 上次计算奖励时间
    public long lastRewardTime = 0;
    
    // 上次计算法宝奖励时间
    public long lastRewardEquipTime = 0;

    // 资源数据(地点通过后需要临时存一下)
    public List<RewardData> tmpResDataList = new ();
    
    // 法宝数据 
    public List<RewardData> tmpEquipDataList = new ();
}