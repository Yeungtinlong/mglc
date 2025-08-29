/// <summary>
/// 加属性最大值 合并方式
/// </summary>
public class AddMaxMergeHandle : IAttributeMergeHandle
{
    public void onMerge(ref AttributeData srcData, ref AttributeData linkData)
    {
        srcData.addMaxValue(linkData.value);
    }

    public void onReverseMerge(ref AttributeData srcData, ref AttributeData linkData)
    {
        srcData.addMaxValue(-linkData.value);
    }
}