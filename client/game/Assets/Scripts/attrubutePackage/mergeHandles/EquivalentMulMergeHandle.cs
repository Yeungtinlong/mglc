/// <summary>
/// 等价 乘属性 合并方式
/// </summary>
public class EquivalentMulMergeHandle : IAttributeMergeHandle
{
    public void onMerge(ref AttributeData srcData, ref AttributeData linkData)
    {
        if (linkData.value >= 0)
        {
            srcData.mulBaseValue(1 + linkData.value);
        }
        else
        {
            srcData.mulBaseValue(1  / (1 - linkData.value));

        }
    }

    public void onReverseMerge(ref AttributeData srcData, ref AttributeData linkData)
    {
        if (linkData.value >= 0)
        {
            srcData.mulBaseValue(1 / (1 + linkData.value));
        }
        else
        {
            srcData.mulBaseValue(1 - linkData.value);
        }
    }
}