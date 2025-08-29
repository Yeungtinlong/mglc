using System;


/// <summary>
/// 属性包对象
/// </summary>
public partial class AttributePackage
{

    /// <summary>
    /// 属性对象
    /// </summary>
    private AttributeData[] _values = new AttributeData[size];

    /// <summary>
    /// 获取指定属性
    /// </summary>
    /// <param name="type"></param>
    public double this[int type] => _values[type].value;
    
    /// <summary>
    /// 指定属性基础值
    /// </summary>
    /// <param name="type"></param>
    /// <returns></returns>
    public double baseValue(int type) => _values[type].baseValue;

    public AttributePackage()
    {
        
        Buffer.BlockCopy(defaultValue, 0, _curMaxValue, 0, defaultValue.Length * 8);
        Buffer.BlockCopy(defaultValue, 0, _curMinValue, 0, defaultValue.Length * 8);

        for (var i = 0; i < _values.Length; i++)
        {
            _values[i] = new AttributeData(defaultValue[i], defaultMinValue[i], defaultMaxValue[i]);
        }
    }
    
    public void clear()
    {
        for (var i = 0; i < _values.Length; i++)
        {
            _values[i].clear();
            _values[i].setMaxValue(defaultMaxValue[i]);
            _values[i].setMinValue(defaultMinValue[i]);
        }
        _recordDict.clear();
        Buffer.BlockCopy(defaultValue, 0, _curMaxValue, 0, defaultMaxValue.Length * 8);
        Buffer.BlockCopy(defaultValue, 0, _curMinValue, 0, defaultMinValue.Length * 8);
    }


    /// <summary>
    /// 合并一个属性
    /// </summary>
    /// <param name="tag"></param>
    /// <param name="value"></param>
    public int addAttribute(int type, double value)
    {
        if (type >= size)
        {
            throw new Exception("添加了不存在的属性 tag:" + type);
        }

        int serialID = addRecord(type, ref value);

        doAddAttribute(type, value);

        return serialID;
    }

    /// <summary>
    /// 删除一个已经添加的属性
    /// </summary>
    /// <param name="serialID"></param>
    /// <returns></returns>
    public bool removeAttribute(int serialID)
    {
        removeRecord(serialID,out var type,out var value);
        if (type == 0)
        {
            throw new Exception("找不到对应属性添加记录 _serialID:" + serialID);
        }

        doRemoveAttribute(type, value);
        return true;
    }

    private void doAddAttribute(int type, double value)
    {
        doChangeAttribute(type, () =>
        {
            if (attributeAddRuleArr[type] == EnumAttributeMargeType.max || attributeAddRuleArr[type] == EnumAttributeMargeType.min)
            {
                _values[type].setBaseValue(value);
            }
            else if(attributeAddRuleArr[type] == EnumAttributeMargeType.add)
            {
                _values[type].addBaseValue(value);
            }
            else
            {
                throw new Exception("[AttributePackage] 不支持的属性合并方式 类型：" + type + " 合并方式：" + attributeAddRuleArr[type]);
            }
        });
    }

    private void doRemoveAttribute(int type, double value)
    {
        doChangeAttribute(type, () =>
        {
            if (attributeAddRuleArr[type] == EnumAttributeMargeType.max || attributeAddRuleArr[type] == EnumAttributeMargeType.min)
            {
                _values[type].setBaseValue(value);
            }
            else
            {
                _values[type].addBaseValue(-value);
            }
        });
    }
    
    /// <summary>
    /// 变化指定数据
    /// </summary>
    /// <param name="type"></param>
    /// <param name="handle"></param>
    private void doChangeAttribute(int type,Action handle)
    {
        removeMergeAttribute(type);
        handle();
        bindMergeAttribute(type);
    }
    
    /// <summary>
    /// 处理合并属性
    /// </summary>
    /// <param name="type"></param>
    /// <param name="value"></param>
    private void removeMergeAttribute(int type)
    {
        removeMergeAttributeWithChild(type);

        int index = 0;
        int targetTag;
        int[] links = ownReverseLinkCfg[type];
        if (links != null && links.Length > 0)
        {
            for (; index < links.Length; index++)
            {
                targetTag = links[index];
                if (mergeHandle[attributeMergeTypeArr[targetTag]] != null)
                {
                    mergeHandle[attributeMergeTypeArr[targetTag]]
                        .onReverseMerge(ref _values[type], ref _values[targetTag]);
                }
            }
        }
    }

    /// <summary>
    /// 移除对子结构的影响
    /// </summary>
    /// <param name="type"></param>
    private void removeMergeAttributeWithChild(int type)
    {
        int index = 0;
        int targetTag;

        int[] links = ownLinkCfg[type];
        if (links != null && links.Length > 0)
        {
            for (; index < links.Length; index++)
            {
                targetTag = links[index];
                removeMergeAttributeWithChild(targetTag);
                mergeHandle[attributeMergeTypeArr[type]].onReverseMerge(ref _values[targetTag], ref _values[type]);
            }
        }
    }

    private void bindMergeAttribute(int type)
    {
        int index = 0;
        int targetTag;
        int[] links = ownReverseLinkCfg[type];
        if (links != null && links.Length > 0)
        {
            for (; index < links.Length; index++)
            {
                targetTag = links[index];
                if (mergeHandle[attributeMergeTypeArr[targetTag]] != null)
                {
                    mergeHandle[attributeMergeTypeArr[targetTag]]
                        .onMerge(ref _values[type], ref _values[targetTag]);
                }
            }
        }

        bindMergeAttributeWithChild(type);
    }

    private void bindMergeAttributeWithChild(int type)
    {
        int index = 0;
        int targetTag;
        int[] links = ownLinkCfg[type];
        if (links != null && links.Length > 0)
        {
            for (; index < links.Length; index++)
            {
                targetTag = links[index];
                mergeHandle[attributeMergeTypeArr[type]].onMerge(ref _values[targetTag], ref _values[type]);
                bindMergeAttributeWithChild(targetTag);
            }
        }
    }
}