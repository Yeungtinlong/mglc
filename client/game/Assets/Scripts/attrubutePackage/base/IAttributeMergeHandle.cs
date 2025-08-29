/// <summary>
/// 属性合并策略接口
/// </summary>
public interface IAttributeMergeHandle
{
    void onMerge(ref AttributeData srcData,ref AttributeData linkData);

    void onReverseMerge(ref AttributeData srcData,ref AttributeData linkData);
}