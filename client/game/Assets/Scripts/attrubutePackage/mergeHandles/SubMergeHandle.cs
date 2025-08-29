/// <summary>
/// 减属性 合并方式
/// </summary>
public class SubMergeHandle : IAttributeMergeHandle
{
    public void onMerge(ref AttributeData srcData, ref AttributeData linkData)
    {
        srcData.addBaseValue(-linkData.value);
    }

    public void onReverseMerge(ref AttributeData srcData, ref AttributeData linkData)
    {
        srcData.addBaseValue(linkData.value);
    }
}