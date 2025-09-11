using System.Collections.Generic;

/// <summary>
/// 解锁
/// </summary>
public class GUnlockEventConfigEx : IConfigEx
{
    // 类型值
    static Dictionary<int, Dictionary<int, GUnlockEventConfig>> typeNumDict = new ();
    
    // 解锁条件
    static Dictionary<int, Dictionary<int, List<GUnlockEventConfig>>> conditionDict = new ();
    
    public void onInit()
    {
        GUnlockEventConfig.getGDic().forEach((k, v) =>
        {
            if (!typeNumDict.ContainsKey(v.type))
                typeNumDict[v.type] = new Dictionary<int, GUnlockEventConfig>();  
            typeNumDict[v.type][v.num] = v;

            if (!conditionDict.ContainsKey(v.eventUnlock)) 
                conditionDict[v.eventUnlock] = new Dictionary<int, List<GUnlockEventConfig>>();
            if (!conditionDict[v.eventUnlock].ContainsKey(v.unlockNum))
                conditionDict[v.eventUnlock][v.unlockNum] = new List<GUnlockEventConfig>();

            conditionDict[v.eventUnlock][v.unlockNum].Add(v);
        });
    }

    /// <summary>
    /// 根据解锁类型、参数获得配置表
    /// </summary>
    /// <param name="unlockType">类型</param>
    /// <param name="value">参数</param>
    /// <returns></returns>
    public static GUnlockEventConfig getConfigByUnlockType(int unlockType, int value) {
        if (!typeNumDict.TryGetValue(unlockType, out var tmpDict))
        {
            return null;
        }
        
        if (!tmpDict.TryGetValue(value, out var unlockEventConfig))
        {
            return null;
        }
        
        return unlockEventConfig;
    }

    /// <summary>
    /// 根据解锁类型获得配置表
    /// </summary>
    /// <param name="unlockType"></param>
    /// <returns></returns>
    public static Dictionary<int, GUnlockEventConfig> getConfigDictByUnlockType(int unlockType)
    {
        if (!typeNumDict.TryGetValue(unlockType, out var tmpDict))
        {
            return null;
        }

        return tmpDict;
    }

    /// <summary>
    /// 根据解锁条件获得配置表
    /// </summary>
    /// <param name="conditionType"></param>
    /// <param name="value"></param>
    /// <returns></returns>
    public static List<GUnlockEventConfig> getConfiglistByCondition(int conditionType, int value)
    {
        if (!conditionDict.TryGetValue(conditionType, out var tmpDict))
        {
            return null;
        }
        
        if (!tmpDict.TryGetValue(value, out var tmpList))
        {
            return null;
        }
        
        return tmpList;
    }
}