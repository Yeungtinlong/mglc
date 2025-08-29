using System;


/// <summary>
/// 属性包对象
/// </summary>
public partial class AttributePackage
{
    /// <summary>
    /// 属性包大小
    /// </summary>
    public static int size;
    
    /// <summary>
    /// 关联关系映射
    /// </summary>
    public static int[][] ownLinkCfg = null;

    /// <summary>
    /// 关联关系映射
    /// </summary>
    public static int[][] ownReverseLinkCfg = null;

    /// <summary>
    /// 对立关联关系映射
    /// </summary>
    public static int[][] otherLinkCfg = null;

    /// <summary>
    /// 关联计算方式
    /// </summary>
    public static int[] attributeMergeTypeArr = null;

    /// <summary>
    /// 合并规则
    /// </summary>
    public static int[] attributeAddRuleArr = null;

    /// <summary>
    /// 默认最大最小值
    /// </summary>
    public static double[] defaultMaxValue = null;
    
    /// <summary>
    /// 默认最小最小值
    /// </summary>
    public static double[] defaultMinValue = null;
    
    /// <summary>
    /// 默认当前值
    /// </summary>
    public static double[] defaultValue = null;
    
    /// <summary>
    /// 合并方式处理
    /// </summary>
    public static IAttributeMergeHandle[] mergeHandle;

    
}