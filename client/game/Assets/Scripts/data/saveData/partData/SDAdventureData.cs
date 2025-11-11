using System.Collections.Generic;
using MemoryPack;
[MemoryPackable,UnityEngine.Scripting.Preserve]
public partial class SDAdventureData : BaseSaveData
{
    // 章节数据
    public Dictionary<int, LevelItemData> levelItemDict = new ();

    // 下一关Id(关卡Id)
    public int nextLevelId = 101;

    // 怪物Id
    public List<int> monsterIdList = new();
}