using System;
using ShineEngine;

public struct BattlePlayerEventItem : ISerializationData
{
    /// <summary>
    /// 所属阵营
    /// </summary>
    public int side { get; set; }

    /// <summary>
    /// 事件类型
    /// </summary>
    public int type { get; set; }

    /// <summary>
    /// 事件参数
    /// </summary>
    public double[] eventParams { get; set; }

    public void serialize(BytesWriteStream writeStream)
    {
        writeStream.writeInt(side);
        writeStream.writeInt(type);
        writeStream.writeInt(eventParams.Length);
        foreach (var eventParam in eventParams)
        {
            writeStream.writeDouble(eventParam);
        }
    }

    public void deserialize(BytesReadStream readStream)
    {
        side = readStream.readInt();
        type = readStream.readInt();
        int length = readStream.readInt();
        eventParams = new double[length];
        for (int i = 0; i < length; i++)
        {
            eventParams[i] = readStream.readDouble();
        }
    }
}