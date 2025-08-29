/// <summary>
/// 乘属性 合并方式
/// </summary>
public class MulMergeHandle : IAttributeMergeHandle
{
    public void onMerge(ref AttributeData srcData, ref AttributeData linkData)
    {
        srcData.mulBaseValue(1 + linkData.value);
    }

    public void onReverseMerge(ref AttributeData srcData, ref AttributeData linkData)
    {
        srcData.mulBaseValue(1 / (1 + linkData.value));
    }
}