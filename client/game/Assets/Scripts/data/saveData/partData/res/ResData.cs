using System;
using ShineEngine;
using MemoryPack;
[MemoryPackable,UnityEngine.Scripting.Preserve]
public partial class ResData : BaseResData
{
    public ResData()
    {
    }
    
    [MemoryPackConstructor]
    public ResData(SafeInt resID, long count)
    {
        base.resID = resID;
        base.count = count;
    }
    
    /// <summary>
    /// 红点状态
    /// </summary>
    public int redPointState;
    
    /// <summary>
    /// 是否显示红点
    /// </summary>
    /// <returns></returns>
    public bool isShowRedPoint()
    {
        return redPointState == 0;
    }
    
    /// <summary>
    /// 更新红点状态
    /// </summary>
    public void updateRedPointState()
    {
        redPointState = 1;
    }
}