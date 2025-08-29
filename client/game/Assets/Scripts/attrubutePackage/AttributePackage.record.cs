using System;


/// <summary>
/// 属性包对象
/// </summary>
public partial class AttributePackage
{
    private int _actionSerialID = 1;

    /// <summary>
    /// 记录容器
    /// </summary>
    private AttributeArrayMap _recordDict = new (defaultRecordLen);

    /// <summary>
    /// 记录最大值
    /// </summary>
    private double[]  _curMaxValue = new double[size];
    
    /// <summary>
    /// 记录最小值
    /// </summary>
    private double[] _curMinValue = new double[size];

    /// <summary>
    /// 添加记录
    /// </summary>
    /// <param name="type"></param>
    /// <param name="value"></param>
    /// <returns></returns>
    private int addRecord(int type, ref double value)
    {
        _recordDict.add(_actionSerialID,type,value);
        if (attributeAddRuleArr[type] == EnumAttributeMargeType.max)
        {
            if (_curMaxValue[type] < value)
            {
                _curMaxValue[type] = value;
            }
            else
            {
                value = _curMaxValue[type];
            }
        }
        else if (attributeAddRuleArr[type] == EnumAttributeMargeType.min)
        {
            if (_curMinValue[type] > value)
            {
                _curMinValue[type] = value;
            }
            else
            {
                value = _curMinValue[type];
            }
        }
        return _actionSerialID++;
    }

    /// <summary>
    /// 移除记录
    /// </summary>
    /// <param name="serialID"></param>
    /// <returns></returns>
    private void removeRecord(int serialID,out int type,out double value)
    {
        _recordDict.remove(serialID,out type,out value);
        int tmpOutType = type;
        if (type != 0)
        {
            if (attributeAddRuleArr[type] == EnumAttributeMargeType.max)
            {
                if (_curMaxValue[type] <= value)
                {
                    double lastMaxValue = 0;
                    bool isDefaultValue = true;
                    _recordDict.forEach(((tmpSerialID, tmpType, tmpValue) =>
                    {
                        if (tmpType == tmpOutType)
                        {
                            if (isDefaultValue)
                            {
                                isDefaultValue = false;
                                lastMaxValue = tmpValue;
                            }
                            else
                            {
                                if (lastMaxValue < tmpValue)
                                {
                                    lastMaxValue = tmpValue;
                                }
                            }
                        }
                    }));
                    _curMaxValue[type] = lastMaxValue;
                    value = lastMaxValue;
                }
                else
                {
                    value = _curMaxValue[type];
                }
            }
            else if (attributeAddRuleArr[type] == EnumAttributeMargeType.min)
            {
                if (_curMinValue[type] >= value)
                {
                    double lastMinValue = 0;
                    bool isDefaultValue = true;
                    _recordDict.forEach(((tmpSerialID, tmpType, tmpValue) =>
                    {
                        if (tmpType == tmpOutType)
                        {
                            if (isDefaultValue)
                            {
                                isDefaultValue = false;
                                lastMinValue = tmpValue;
                            }
                            else
                            {
                                if (lastMinValue > tmpValue)
                                {
                                    lastMinValue = tmpValue;
                                }
                            }
                        }
                    }));
                    _curMinValue[type] = lastMinValue;
                    value = lastMinValue;
                }
                else
                {
                    value = _curMinValue[type];
                }
            }
        }
    }
    
}