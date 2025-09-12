using System.Collections.Generic;
using MemoryPack;

[MemoryPackable, UnityEngine.Scripting.Preserve]
public partial class ChapterItemData
{
    // 章节Id
    public int chapterId;

    // 星数
    public int star;

    // 已领星级奖励
    public List<int> rewardStarList;
}