using MemoryPack;
using ShineEngine;

[MemoryPackable,UnityEngine.Scripting.Preserve]
public partial class BaseResData : BaseSaveData
{
    // 资源Id
    public int resID;
    
    // 奖励数量
    public long count;
}