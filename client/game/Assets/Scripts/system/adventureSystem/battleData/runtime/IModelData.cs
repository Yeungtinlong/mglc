using System;
using System.Buffers.Text;
using System.Diagnostics;
using ShineEngine;

public abstract class IModelData : ISerializationData
{
    /// <summary>
    /// 生成压缩json数据
    /// </summary>
    /// <returns></returns>
    public string toJson()
    {
        Stopwatch swatch = new Stopwatch();
        swatch.Start();

        BytesWriteStream bws = new BytesWriteStream();
        serialize(bws);
        byte[] byteData = bws.getByteArray();

        swatch.Stop();
        float serializeTime = swatch.ElapsedTicks * 1.0f / Stopwatch.Frequency;
        swatch.Restart();

        byteData = BytesUtils.compressByteArr(byteData, 0, byteData.Length);

        swatch.Stop();
        float compressTime = swatch.ElapsedTicks * 1.0f / Stopwatch.Frequency;
        swatch.Restart();

        string encodeStr = Convert.ToBase64String(byteData);
        Ctrl.log("CPU耗时:" + "serializeTime:" + serializeTime + " 秒 " + "compressTime:" + compressTime + " 秒 数据长度" + encodeStr.Length);
        return encodeStr;
    }

    /// <summary>
    /// 从json恢复数据
    /// </summary>
    /// <param name="jsonStr"></param>
    public void fromJson(string jsonStr)
    {
        byte[] data = Convert.FromBase64String(jsonStr);
        data = BytesUtils.uncompressByteArr(data, 0, data.Length);

        BytesReadStream brs = new BytesReadStream(data);
        deserialize(brs);
    }

    public abstract void serialize(BytesWriteStream writeStream);

    public abstract void deserialize(BytesReadStream readStream);
}