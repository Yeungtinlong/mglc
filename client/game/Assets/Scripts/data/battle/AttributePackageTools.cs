using System;
using ShineEngine;

public class AttributePackageTools
{
    public static void initConfig()
    {
        AttributePackage.size = GAttributeType.size;
        AttributePackage.mergeHandle = new IAttributeMergeHandle[AttributePackage.EnumAttributeCalculateType.size];
        AttributePackage.mergeHandle[AttributePackage.EnumAttributeCalculateType.mulValue] = new MulMergeHandle();
        AttributePackage.mergeHandle[AttributePackage.EnumAttributeCalculateType.equivalentMulValue] = new EquivalentMulMergeHandle();
        AttributePackage.mergeHandle[AttributePackage.EnumAttributeCalculateType.addValue] = new AddMergeHandle();
        AttributePackage.mergeHandle[AttributePackage.EnumAttributeCalculateType.subValue] = new SubMergeHandle();
        AttributePackage.mergeHandle[AttributePackage.EnumAttributeCalculateType.addMax] = new AddMaxMergeHandle();
        AttributePackage.mergeHandle[AttributePackage.EnumAttributeCalculateType.mulMax] = new MulMaxMergeHandle();
        AttributePackage.mergeHandle[AttributePackage.EnumAttributeCalculateType.addMin] = new AddMinMergeHandle();
        AttributePackage.mergeHandle[AttributePackage.EnumAttributeCalculateType.mulMin] = new MulMinMergeHandle();

        GAttributeConfig[] dataArr = GAttributeConfig.getGDic();
        AttributePackage.ownLinkCfg = new int[dataArr.Length][];
        AttributePackage.otherLinkCfg = new int[dataArr.Length][];
        AttributePackage.attributeMergeTypeArr = new int[dataArr.Length]; 
        AttributePackage.attributeAddRuleArr = new int[dataArr.Length];
        int index = 0;

        IntObjectMap<SList<int>> tmpMap = new IntObjectMap<SList<int>>();

        for (; index < dataArr.Length; index++)
        {
            GAttributeConfig cfg = dataArr[index];
            if (cfg != null && dataArr[index].linkType == EnumAttributeLinkType.own)
            {
                AttributePackage.ownLinkCfg[cfg.id] = cfg.linkTargets;
                int indey = 0;
                for (; indey < cfg.linkTargets.Length; indey++)
                {
                    if (!tmpMap.contains(cfg.linkTargets[indey]))
                    {
                        tmpMap[cfg.linkTargets[indey]] = new SList<int>();
                    }

                    tmpMap[cfg.linkTargets[indey]].add(cfg.id);
                }
            }
            else if (cfg != null && dataArr[index].linkType == EnumAttributeLinkType.other)
            {
                AttributePackage.otherLinkCfg[cfg.id] = cfg.linkTargets;
            }

            if (cfg != null)
            {
                AttributePackage.attributeMergeTypeArr[cfg.id] = cfg.attributeMergeType;
                AttributePackage.attributeAddRuleArr[cfg.id] = cfg.mergeType;
            }
        }

        AttributePackage.ownReverseLinkCfg = new int[dataArr.Length][];
        tmpMap.forEach(((i, ints) =>
        {
            if (i != null)
            {
                AttributePackage.ownReverseLinkCfg[i] = ints.toArray();
            }
        }));

        index = 0;
        for (; index < AttributePackage.ownReverseLinkCfg.Length; index++)
        {
            if (AttributePackage.ownReverseLinkCfg[index] == null)
            {
                AttributePackage.ownReverseLinkCfg[index] = Array.Empty<int>();
            }
        }

        AttributePackage.defaultMaxValue = new double[AttributePackage.size];
        AttributePackage.defaultMinValue = new double[AttributePackage.size];
        AttributePackage.defaultValue = new double[AttributePackage.size];
        for (var i = 0; i < AttributePackage.size; i++)
        {
            GAttributeConfig config = GAttributeConfig.getG(i);
            if (config != null)
            {
                float maxValue = string.IsNullOrEmpty(config.valueMax)
                    ? float.MaxValue
                    : float.Parse(config.valueMax);
                float minValue = string.IsNullOrEmpty(config.valueMin)
                    ? float.MinValue
                    : float.Parse(config.valueMin);
                AttributePackage.defaultMaxValue[i] = maxValue;
                AttributePackage.defaultMinValue[i] = minValue;

                if (string.IsNullOrEmpty(config.defaultValue))
                {
                    if (config.mergeType == AttributePackage.EnumAttributeMargeType.max)
                    {
                        AttributePackage.defaultValue[i] = minValue;
                    }
                    else if (config.mergeType == AttributePackage.EnumAttributeMargeType.min)
                    {
                        AttributePackage.defaultValue[i] = maxValue;
                    }
                    else
                    {
                        AttributePackage.defaultValue[i] = 0;
                    }
                }
                else
                {
                    AttributePackage.defaultValue[i] = float.Parse(config.defaultValue);
                }
            }
        }
    }
}