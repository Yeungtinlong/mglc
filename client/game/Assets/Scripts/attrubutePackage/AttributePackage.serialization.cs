using System;
using System.Collections.Generic;
using System.Text;
using ShineEngine;

/// <summary>
/// 属性包对象
/// </summary>
public partial class AttributePackage : ISerializationData
{
    private string tag = "";

    public AttributePackage(string tag = "") : this()
    {
        this.tag = tag;
    }

    /// <summary>
    /// 遍历属性包(遍历获取当前最终值)
    /// </summary>
    public void forEach(Action<int, double> call)
    {
        int len = _values.Length;
        int index = 1; //shine框架不支持0的索引，这里强制从1开始，属性不支持配置0类型
        for (; index < len; index++)
        {
            call(index, _values[index].value);
        }
    }

    /// <summary>
    /// 遍历属性包(遍历获取当前原始值)
    /// </summary>
    public void forEachBase(Action<int, double> call)
    {
        int len = _values.Length;
        int index = 1; //shine框架不支持0的索引，这里强制从1开始，属性不支持配置0类型
        for (; index < len; index++)
        {
            call(index, _values[index].baseValue);
        }
    }

    /// <summary>
    /// 遍历属性包(遍历获取原始值)
    /// </summary>
    public void forEachOriginal(Action<int, double> call)
    {
        int len = _values.Length;
        int index = 1; //shine框架不支持0的索引，这里强制从1开始，属性不支持配置0类型
        for (; index < len; index++)
        {
            call(index, _values[index].originalValue);
        }
    }


    /// <summary>
    /// 克隆方法
    /// </summary>
    /// <returns></returns>
    public AttributePackage clone()
    {
        AttributePackage newPack = new AttributePackage(tag);
        newPack._values = new AttributeData[_values.Length];

        int index = 0;
        for (; index < newPack._values.Length; index++)
        {
            newPack._values[index] = _values[index].clone();
        }

        newPack._recordDict = _recordDict.clone();

        newPack._curMaxValue = new double[_curMaxValue.Length];
        Buffer.BlockCopy(_curMaxValue, 0, newPack._curMaxValue, 0, _curMaxValue.Length * 8);

        newPack._curMinValue = new double[_curMinValue.Length];
        Buffer.BlockCopy(_curMinValue, 0, newPack._curMinValue, 0, _curMinValue.Length * 8);

        
        newPack._actionSerialID = _actionSerialID;

        return newPack;
    }

    public void serialize(BytesWriteStream writeStream)
    {
        writeStream.writeUTF(tag);
        writeStream.writeInt(_values.Length);
        foreach (var attributeData in _values)
        {
            attributeData.serialize(writeStream);
        }
        _recordDict.serialize(writeStream);
        writeStream.writeInt(_curMaxValue.Length);
        foreach (var f in _curMaxValue)
        {
            writeStream.writeDouble(f);
        }
        writeStream.writeInt(_curMinValue.Length);
        foreach (var f in _curMinValue)
        {
            writeStream.writeDouble(f);
        }
        writeStream.writeInt(_actionSerialID);
    }

    public void deserialize(BytesReadStream readStream)
    {
        tag = readStream.readUTF();
        int len = readStream.readInt();
        _values = new AttributeData[len];
        foreach (var attributeData in _values)
        {
            attributeData.deserialize(readStream);
        }
        _recordDict.deserialize(readStream);

        int maxCount = readStream.readInt();
        _curMaxValue = new double[maxCount];
        for (int index = 0; index < _curMaxValue.Length; index++)
        {
            _curMaxValue[index] =  readStream.readDouble();
        }
        
        int minCount = readStream.readInt();
        _curMinValue = new double[minCount];
        for (int index = 0; index < _curMinValue.Length; index++)
        {
            _curMinValue[index] =  readStream.readDouble();
        }
        _actionSerialID = readStream.readInt();
    }

    /// <summary>
    /// 获得原始值组
    /// </summary>
    /// <returns></returns>
    public Dictionary<int, double> getOriginalValues()
    {
        Dictionary<int, double> dict = new Dictionary<int, double>();
        forEachOriginal(((i, f) => { dict[i] = f; }));
        return dict;
    }

    public string getMD5()
    {
        StringBuilder sb = new StringBuilder();
        int index = 0;
        for (; index < _values.Length; index++)
        {
            sb.Append(this[index]);
            sb.Append(_values[index].getActionsInfo());
        }
        return StringUtils.md5(sb.ToString());
    }

    /// <summary>
    /// 显示全部属性
    /// </summary>
    public string showInfo(string info = "")
    {
        StringBuilder sb = new StringBuilder();
        sb.AppendLine("全部属性信息:" + this.tag + "（点击查看详情） " + info);
        int index = 0;
        for (; index < _values.Length; index++)
        {
            // GAttributeConfig fac = GAttributeConfig.getG(index);
            // if (fac != null)
            // {
            //     
            // }
            string actionStr = _values[index].getActionsInfo();
            if (string.IsNullOrEmpty(actionStr))
            {
                actionStr = "无";
            }
            
            sb.AppendFormat(
                "<color=#ff0000>{0}</color> 当前值: <color=#00ff00>{1}</color> 原始值:<color=#ffff00>{1}</color> 修改记录:[ {3} ]\n",
                "--", this[index], _values[index].originalValue, actionStr);
        }

        return sb.ToString();
    }
}