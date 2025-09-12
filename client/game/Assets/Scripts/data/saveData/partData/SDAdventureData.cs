using System.Collections.Generic;
using MemoryPack;
[MemoryPackable,UnityEngine.Scripting.Preserve]
public partial class SDAdventureData : BaseSaveData
{
    // 章节数据
    public Dictionary<int, ChapterItemData> chapterItemDict = new ();

    // 下一章节Id
    public int nextChapterId = 1;
}