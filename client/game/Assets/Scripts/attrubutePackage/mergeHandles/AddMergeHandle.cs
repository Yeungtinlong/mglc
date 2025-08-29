/// <summary>
/// 加属性 合并方式
/// </summary>
public class AddMergeHandle : IAttributeMergeHandle
{
    public void onMerge(ref AttributeData srcData, ref AttributeData linkData)
    {
        srcData.addBaseValue(linkData.value);
    }

    public void onReverseMerge(ref AttributeData srcData, ref AttributeData linkData)
    {
        srcData.addBaseValue(-linkData.value);
    }
}