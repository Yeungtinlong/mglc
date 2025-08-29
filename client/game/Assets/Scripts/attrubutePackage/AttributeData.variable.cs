using System;

/// <summary>
/// 属性变化部分
/// </summary>
public partial struct AttributeData
{
    /// <summary>
    /// 添加原始值
    /// </summary>
    /// <param name="value"></param>
    public void addBaseValue(double value)
    {
        _addTotalValue -= _baseValue;
        _baseValue += value;
        _addTotalValue += _baseValue;
        refreshValue();
    }
    
    /// <summary>
    /// 设置原始值
    /// </summary>
    /// <param name="value"></param>
    public void setBaseValue(double value)
    {
        _addTotalValue -= _baseValue;
        _baseValue = value;
        _addTotalValue += _baseValue;
        refreshValue();
    }
    
    /// <summary>
    /// 乘变化原始值
    /// </summary>
    /// <param name="value"></param>
    public void mulBaseValue(double value)
    {
        _addTotalValue -= _baseValue;
        _baseValue *= value;
        _addTotalValue += _baseValue;
        refreshValue();
    }
    
    /// <summary>
    /// 添加最大值
    /// </summary>
    /// <param name="value"></param>
    public void addMaxValue(double value)
    {
        _maxTotalValue -= _maxValue;
        _maxValue += value;
        _maxTotalValue += _maxValue;
        refreshValue();
    }
    
    /// <summary>
    /// 设置最大值
    /// </summary>
    /// <param name="value"></param>
    public void setMaxValue(double value)
    {
        _maxTotalValue -= _maxValue;
        _maxValue = value;
        _maxTotalValue += _maxValue;
        refreshValue();
    }
    
    /// <summary>
    /// 乘变化最大值
    /// </summary>
    /// <param name="value"></param>
    public void mulMaxValue(double value)
    {
        _maxTotalValue -= _maxValue;
        _maxValue *= value;
        _maxTotalValue += _maxValue;
        refreshValue();
    }
    
    /// <summary>
    /// 添加最小值
    /// </summary>
    /// <param name="value"></param>
    public void addMinValue(double value)
    {
        _minTotalValue -= _minValue;
        _minValue += value;
        _minTotalValue += _minValue;
        refreshValue();
    }
    
    /// <summary>
    /// 设置最小值
    /// </summary>
    /// <param name="value"></param>
    public void setMinValue(double value)
    {
        _minTotalValue -= _minValue;
        _minValue = value;
        _minTotalValue += _minValue;
        refreshValue();
    }
    
    /// <summary>
    /// 乘变化最小值
    /// </summary>
    /// <param name="value"></param>
    public void mulMinValue(double value)
    {
        _minTotalValue -= _minValue;
        _minValue *= value;
        _minTotalValue += _minValue;
        refreshValue();
    }
} 