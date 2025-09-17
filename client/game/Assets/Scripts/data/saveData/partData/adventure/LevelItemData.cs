using System.Collections.Generic;
using MemoryPack;

[MemoryPackable, UnityEngine.Scripting.Preserve]
public partial class LevelItemData
{
    // 关卡Id
    public int levelId;

    // 星数
    public int star;

    // 已领到星级奖励
    public int rewardStar;
}