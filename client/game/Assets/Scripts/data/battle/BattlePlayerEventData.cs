using System;
using ShineEngine;

public struct BattlePlayerEventData : ISerializationData
{
    /// <summary>
    /// 单位id
    /// </summary>
    public int unitId { get; set; }
    
    /// <summary>
    /// 站位索引
    /// </summary>
    public int posStationIndex { get; set; }
    
    /// <summary>
    /// 所属阵营
    /// </summary>
    public int npcType { get; set; }

    /// <summary>
    /// 时间点
    /// </summary>
    public int timePoint { get; set; }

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
        writeStream.writeInt(unitId);
        writeStream.writeInt(posStationIndex);
        writeStream.writeInt(npcType);
        writeStream.writeInt(timePoint);
        writeStream.writeInt(type);
        writeStream.writeInt(eventParams.Length);
        foreach (var eventParam in eventParams)
        {
            writeStream.writeDouble(eventParam);
        }
    }

    public void deserialize(BytesReadStream readStream)
    {
        unitId = readStream.readInt();
        posStationIndex = readStream.readInt();
        npcType = readStream.readInt();
        timePoint = readStream.readInt();
        type = readStream.readInt();
        int length = readStream.readInt();
        eventParams = new double[length];
        for (int i = 0; i < length; i++)
        {
            eventParams[i] = readStream.readDouble();
        }
    }

    public static BattlePlayerEventData zero()
    {
        return new BattlePlayerEventData
        {
            unitId = 0,
            posStationIndex = 0,
            npcType = 0,
            timePoint = 0,
            type = 0,
            eventParams = new double[0]
        };
    }
}