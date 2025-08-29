/// <summary>
/// 乘最小值 合并方式
/// </summary>
public class MulMinMergeHandle : IAttributeMergeHandle
{
    public void onMerge(ref AttributeData srcData, ref AttributeData linkData)
    {
        srcData.mulMinValue(1 + linkData.value);
    }

    public void onReverseMerge(ref AttributeData srcData, ref AttributeData linkData)
    {
        srcData.mulMinValue(1 / (1 + linkData.value));
    }
}