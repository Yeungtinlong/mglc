/// <summary>
/// 加属性最小值 合并方式
/// </summary>
public class AddMinMergeHandle : IAttributeMergeHandle
{
    public void onMerge(ref AttributeData srcData, ref AttributeData linkData)
    {
        srcData.addMinValue(linkData.value);
    }

    public void onReverseMerge(ref AttributeData srcData, ref AttributeData linkData)
    {
        srcData.addMinValue(-linkData.value);
    }
}