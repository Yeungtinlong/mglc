using System.Collections.Generic;
using ShineEngine;

public class DynamicDataTargetData : ISerializationData
{
    /// <summary>
    /// 默认目标
    /// </summary>
    public List<ChaState> defaultTargetUnits = null;
    
    /// <summary>
    /// 每个技能独有目标
    /// </summary>
    public Dictionary<int,List<ChaState>> skillUniqueTargetUnitDic = new ();

    public void serialize(BytesWriteStream writeStream)
    {
    }

    public void deserialize(BytesReadStream readStream)
    {
    }
}