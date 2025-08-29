

/// <summary>
/// 属性包对象
/// </summary>
public partial class AttributePackage
{
    /// <summary>
    /// 添加属性行为
    /// </summary>
    /// <param name="serialID"></param>
    /// <param name="type"></param>
    /// <param name="value"></param>
    public int addAction(int attributeType, int actionType, double actionValue)
    {
        removeMergeAttribute(attributeType);
        int result = _values[attributeType].addAction(actionType, actionValue);
        bindMergeAttribute(attributeType);
        return  result;
    }

    /// <summary>
    /// 移除属性行为
    /// </summary>
    /// <param name="attributeType"></param>
    /// <param name="serialID"></param>
    public void removeAction(int attributeType, int serialID)
    {
        removeMergeAttribute(attributeType);
        _values[attributeType].removeAction(serialID);
        bindMergeAttribute(attributeType);
    }
}