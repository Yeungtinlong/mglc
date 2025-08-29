using System.Collections.Generic;
using ShineEngine;

public class DynamicDataSimpleAI : ISerializationData
{
    // 攻击结束剩余时间
    public double atkLeftTime = 0;
    
    /// <summary>
    /// 目标数据
    /// </summary>
    public DynamicDataTargetData targetData;

    public void serialize(BytesWriteStream writeStream)
    {
        writeStream.writeDouble(atkLeftTime);
    }

    public void deserialize(BytesReadStream readStream)
    {
        atkLeftTime = readStream.readDouble();
    }
}