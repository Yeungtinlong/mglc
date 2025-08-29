using System;
using ShineEngine;

public struct AttributeArrayMap : ISerializationData
{
    private int _curIndex;

    public int[] _serialIDArr;
    private int[] _typeArr;
    private double[] _valueArr;

    public AttributeArrayMap(int len)
    {
        _curIndex = 0;
        _serialIDArr = new int[len];
        _typeArr = new int[len];
        _valueArr = new double[len];
    }

    public AttributeArrayMap clone()
    {
        AttributeArrayMap newObj = this;
        newObj._serialIDArr = new int[_serialIDArr.Length];
        Buffer.BlockCopy(_serialIDArr, 0, newObj._serialIDArr, 0, _serialIDArr.Length * 4);

        newObj._typeArr = new int[_typeArr.Length];
        Buffer.BlockCopy(_typeArr, 0, newObj._typeArr, 0, _typeArr.Length * 4);

        newObj._valueArr = new double[_valueArr.Length];
        Buffer.BlockCopy(_valueArr, 0, newObj._valueArr, 0, _valueArr.Length * 8);

        return newObj;
    }

    public void serialize(BytesWriteStream writeStream)
    {
        writeStream.writeInt(_curIndex);
        writeStream.writeInt(_serialIDArr.Length);
        foreach (var i in _serialIDArr)
        {
            writeStream.writeInt(i);
        }
        writeStream.writeInt(_typeArr.Length);
        foreach (var i in _typeArr)
        {
            writeStream.writeInt(i);
        }
        writeStream.writeInt(_valueArr.Length);
        foreach (var i in _valueArr)
        {
            writeStream.writeDouble(i);
        }
    }

    public void deserialize(BytesReadStream readStream)
    {
        _curIndex = readStream.readInt();
        {
            int count = readStream.readInt();
            _serialIDArr = new int[count];
            for (int i = 0; i < count; i++)
            {
                _serialIDArr[i] = readStream.readInt();
            }
        }
        {
            int count = readStream.readInt();
            _typeArr = new int[count];
            for (int i = 0; i < count; i++)
            {
                _typeArr[i] = readStream.readInt();
            }
        }
        {
            int count = readStream.readInt();
            _valueArr = new double[count];
            for (int i = 0; i < count; i++)
            {
                _valueArr[i] = readStream.readInt();
            }
        }
    }

    public void add(int serialID, int type, double value)
    {
        if (_curIndex == _serialIDArr.Length)
        {
            int srcLen = _serialIDArr.Length;
            int newLen = _serialIDArr.Length * 2;

            var tmpSerialIDArr = new int[newLen];
            Buffer.BlockCopy(_serialIDArr, 0, tmpSerialIDArr, 0, srcLen * 4);
            _serialIDArr = tmpSerialIDArr;

            var tmpTypeArr = new int[newLen];
            Buffer.BlockCopy(_typeArr, 0, tmpTypeArr, 0, srcLen * 4);
            _typeArr = tmpTypeArr;

            var tmpValueArr = new double[newLen];
            Buffer.BlockCopy(_valueArr, 0, tmpValueArr, 0, srcLen * 8);
            _valueArr = tmpValueArr;
        }

        _serialIDArr[_curIndex] = serialID;
        _typeArr[_curIndex] = type;
        _valueArr[_curIndex] = value;
        _curIndex++;
    }

    public bool remove(int serialID, out int type, out double value)
    {
        int targetIndex = _curIndex - 1;
        for (; targetIndex >= 0; targetIndex--)
        {
            if (_serialIDArr[targetIndex] == serialID)
            {
                break;
            }
        }

        if (targetIndex < 0)
        {
            type = default;
            value = default;
            return false;
        }

        type = _typeArr[targetIndex];
        value = _valueArr[targetIndex];

        if (_curIndex != targetIndex)
        {
            _serialIDArr[targetIndex] = _serialIDArr[_curIndex - 1];
            _typeArr[targetIndex] = _typeArr[_curIndex - 1];
            _valueArr[targetIndex] = _valueArr[_curIndex - 1];
        }

        _curIndex--;
        return true;
    }

    public void forEach(Action<int, int, double> call)
    {
        if (_serialIDArr == null)
        {
            return;
        }
        int index = 0;
        for (; index < _curIndex; index++)
        {
            call(_serialIDArr[index], _typeArr[index], _valueArr[index]);
        }
    }
    
    public void some(Func<int, int, double,bool> call)
    {
        if (_serialIDArr == null)
        {
            return;
        }
        int index = 0;
        for (; index < _curIndex; index++)
        {
            if (call(_serialIDArr[index], _typeArr[index], _valueArr[index]))
            {
                return;
            }
        }
    }

    public void clear()
    {
        _curIndex = 0;
    }
}