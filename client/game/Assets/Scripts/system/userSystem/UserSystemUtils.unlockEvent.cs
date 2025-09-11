/// <summary>
/// 体力数据
/// </summary>
public static partial class UserSystemUtils
{
    /// <summary>
    /// 解锁数据
    /// </summary>
    public static void initUnlockEventData()
    {
        // 解锁红点数据
        initUnlockEventRedPointData();
    }

    /// <summary>
    /// 解锁红点数据
    /// </summary>
    public static void initUnlockEventRedPointData()
    {
        var redPointConfigDict = GUnlockEventConfigEx.getConfigDictByUnlockType(GUnLockType.RedPoint);
        foreach (var redConfig in redPointConfigDict)
        {
            var redPoint = getRedPosition(redConfig.Value.num);
            if (!redPoint.isUnlock)
            {
                redPoint.isUnlock = isUnlock(GUnLockType.RedPoint, redConfig.Value.num);
            }
        }
    }
    
    /// <summary>
    /// 是否已解锁
    /// </summary>
    /// <param name="unlockType"></param>
    /// <param name="value"></param>
    /// <returns></returns>

    public static bool isUnlock(int unlockType, int value)
    {
        GUnlockEventConfig config = GUnlockEventConfigEx.getConfigByUnlockType(unlockType, value);
        if (config == null) return false;
        return isUnlockByCondition(config.eventUnlock, config.unlockNum);
    }
    
    /// <summary>
    /// 是否已解锁
    /// </summary>
    /// <param name="unlock"></param>
    /// <returns></returns>
    public static bool isUnlockByCondition(int conditionType,int value)
    {
        return true;
    }
}