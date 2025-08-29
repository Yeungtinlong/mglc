using System;


/// <summary>
/// 属性包对象
/// </summary>
public partial class AttributePackage
{
    
    /// <summary>
    /// 
    /// </summary>
    /// <param name="type"></param>
    /// <param name="handle"></param>
    private void poopseMergeTo(AttributePackage target,bool isReverseMerge,int opposeType = EnumAttributeOpposeMargeType.all,bool[] excludeFlags = null)
    {
        int index = 0;
        int indey = 0;
        IAttributeMergeHandle handle = null;
        int[] targets = null;
        for (; index < otherLinkCfg.Length; index++)
        {
            targets = otherLinkCfg[index];
            if (targets == null || (excludeFlags != null && excludeFlags[index]))
            {
                continue;
            }
            handle = mergeHandle[attributeMergeTypeArr[index]];
            indey = 0;
            for (; indey < targets.Length; indey++)
            {
                int targetType = targets[indey];

                if (opposeType == EnumAttributeOpposeMargeType.all || opposeType == EnumAttributeOpposeMargeType.other)
                {
                    //我 改变 它
                    target.doChangeAttribute(targetType, () =>
                    {
                        if (isReverseMerge)
                        {
                            handle.onReverseMerge(ref target._values[targetType], ref _values[index]);
                        }
                        else
                        {
                            handle.onMerge(ref target._values[targetType], ref _values[index]);
                        }
                    });
                }

                if (opposeType == EnumAttributeOpposeMargeType.all || opposeType == EnumAttributeOpposeMargeType.own)
                {
                    //它 改变 我
                    doChangeAttribute(targetType, () =>
                    {
                        if (isReverseMerge)
                        {
                            handle.onReverseMerge(ref _values[targetType], ref target._values[index]);
                        }
                        else
                        {
                            handle.onMerge(ref _values[targetType], ref target._values[index]);
                        }
                    });
                }
                
            }
        }
    }
    
    /// <summary>
    /// 对立合并
    /// </summary>
    /// <param name="pkg1"> 数据包A </param>
    /// <param name="pkg2"> 数据包B </param>
    /// <param name="mergeOver"> 合并完成回调 </param>
    /// <param name="exclude"> 要排除合并的属性组 </param>
    public static void handleOpposeMerge(AttributePackage pkg1,AttributePackage pkg2,Action mergeOver,int opposeType = EnumAttributeOpposeMargeType.all,bool[] excludeFlags = null)
    {
        pkg1.poopseMergeTo(pkg2,false,opposeType,excludeFlags);
        mergeOver();
        pkg1.poopseMergeTo(pkg2,true,opposeType,excludeFlags);
    }
}