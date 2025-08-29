using MemoryPack;

[MemoryPackable,UnityEngine.Scripting.Preserve]
public partial class RewardData
{
    /// <summary>
    /// 奖励类型
    /// </summary>
    public int rewardType;
    
    /// <summary>
    /// 奖励资源id
    /// </summary>
    public int rewardResId;
    
    /// <summary>
    /// 奖励数量
    /// </summary>
    public int rewardNum;
    
    public EquipData equipData;
}