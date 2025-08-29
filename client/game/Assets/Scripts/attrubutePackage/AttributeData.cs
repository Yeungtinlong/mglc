using System;
using System.Text;
using ShineEngine;


public partial struct AttributeData : ISerializationData
{
    private int _actionSerialID;

    private double _useValue;
    private double _value;
    private double _maxValue;
    private double _minValue;
    private double _baseValue;

    private double _addTotalValue;
    private double _mulTotalValue;
    private double _maxTotalValue;
    private double _minTotalValue;

    private AttributeArrayMap _actionDict;

    /// <summary>
    /// 获取可用value
    /// </summary>
    public double value => _useValue;

    /// <summary>
    /// 实际值
    /// </summary>
    public double originalValue => _value;

    /// <summary>
    /// 基础值
    /// </summary>
    public double baseValue => _baseValue;

    public AttributeData(double scrValue, double minValue, double maxValue) : this(scrValue)
    {
        _maxValue = maxValue;
        _minValue = minValue;
        _maxTotalValue = _maxValue;
        _minTotalValue = _minValue;
    }

    private AttributeData(double scrValue)
    {
        _baseValue = scrValue;
        _useValue = scrValue;
        _value = scrValue;
        _actionDict = new AttributeArrayMap(AttributePackage.defaultActionLen);
        _maxValue = int.MaxValue;
        _minValue = int.MinValue;
        _addTotalValue = _baseValue;
        _mulTotalValue = 1;
        _maxTotalValue = _maxValue;
        _minTotalValue = _minValue;
        _actionSerialID = 1;
    }

    public AttributeData clone()
    {
        AttributeData newData = this;
        newData._actionDict = _actionDict.clone();
        return newData;
    }

    public void serialize(BytesWriteStream writeStream)
    {
        writeStream.writeInt(_actionSerialID);
        writeStream.writeDouble(_useValue);
        writeStream.writeDouble(_value);
        writeStream.writeDouble(_maxValue);
        writeStream.writeDouble(_minValue);
        writeStream.writeDouble(_baseValue);
        writeStream.writeDouble(_addTotalValue);
        writeStream.writeDouble(_mulTotalValue);
        writeStream.writeDouble(_maxTotalValue);
        writeStream.writeDouble(_minTotalValue);
        _actionDict.serialize(writeStream);
    }

    public void deserialize(BytesReadStream readStream)
    {
        _actionSerialID = readStream.readInt();
        _useValue = readStream.readDouble();
        _value = readStream.readDouble();
        _maxValue = readStream.readDouble();
        _minValue = readStream.readDouble();
        _baseValue = readStream.readDouble();
        _addTotalValue = readStream.readDouble();
        _mulTotalValue = readStream.readDouble();
        _maxTotalValue = readStream.readDouble();
        _minTotalValue = readStream.readDouble();
        _actionDict.deserialize(readStream);
    }

    public int addAction(int type, double value)
    {
        _actionDict.add(_actionSerialID, type, value);

        if (type == AttributePackage.EnumAttributesAction.ADD)
        {
            _addTotalValue += value;
        }
        else if (type == AttributePackage.EnumAttributesAction.MUL)
        {
            _mulTotalValue *= value;
        }
        else if (type == AttributePackage.EnumAttributesAction.MAX)
        {
            _maxTotalValue += value;
        }
        else if (type == AttributePackage.EnumAttributesAction.MIN)
        {
            _minTotalValue += value;
        }


        refreshValue();
        return _actionSerialID++;
    }

    public void removeAction(int serialID)
    {
        _actionDict.remove(serialID, out var type, out var typeValue);

        if (type == AttributePackage.EnumAttributesAction.ADD)
        {
            _addTotalValue -= typeValue;
        }
        else if (type == AttributePackage.EnumAttributesAction.MUL)
        {
            if (_mulTotalValue == value) _mulTotalValue = 1;
            else _mulTotalValue /= typeValue;
        }
        else if (type == AttributePackage.EnumAttributesAction.MAX)
        {
            _maxTotalValue -= typeValue;
        }
        else if (type == AttributePackage.EnumAttributesAction.MIN)
        {
            _minTotalValue -= typeValue;
        }
        else
        {
            return;
        }

        refreshValue();
    }

    public void clear()
    {
        _baseValue = 0;
        _useValue = 0;
        _value = 0;
        _maxValue = int.MaxValue;
        _minValue = int.MinValue;
        _addTotalValue = _baseValue;
        _mulTotalValue = 1;
        _maxTotalValue = _maxValue;
        _minTotalValue = _minValue;
        _actionSerialID = 1;
        _actionDict.clear();
        _addTotalValue = _baseValue;
        _mulTotalValue = 1;
        _maxTotalValue = _maxValue;
        refreshValue();
    }

    private void refreshValue()
    {
        _value = _addTotalValue * _mulTotalValue;
        _useValue = _value;
        if (_useValue > _maxTotalValue)
        {
            _useValue = _maxTotalValue;
        }

        if (_useValue < _minTotalValue)
        {
            _useValue = _minTotalValue;
        }
    }

    /// <summary>
    /// 获取动作详细信息
    /// </summary>
    /// <returns></returns>
    public string getActionsInfo()
    {
        StringBuilder sb = new StringBuilder();

        string[] typeDes = new[]
        {
            "",
            "加",
            "乘",
            "最大值",
        };
        _actionDict.forEach(((l, i, arg3) => { sb.AppendFormat("( serialID:{0} {1} {2} ) ", l, typeDes[i], arg3); }));
        return sb.ToString();
    }
}