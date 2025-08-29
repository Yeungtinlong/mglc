/// <summary>
/// 乘最大值 合并方式
/// </summary>
public class MulMaxMergeHandle : IAttributeMergeHandle
{
    public void onMerge(ref AttributeData srcData, ref AttributeData linkData)
    {
        srcData.mulMaxValue(1 + linkData.value);
    }

    public void onReverseMerge(ref AttributeData srcData, ref AttributeData linkData)
    {
        srcData.mulMaxValue(1 / (1 + linkData.value));
    }
}