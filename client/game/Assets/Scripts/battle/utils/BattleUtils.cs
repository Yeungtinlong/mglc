
using System;

/// <summary>
/// 战斗工具类
/// </summary>
public static partial class BattleUtils
{
    /// <summary>
    /// 目标是否有效
    /// </summary>
    public static bool isTargetValid(ChaState unit)
    {
        if (unit == null || unit.dynamicData.dead)
        {
            return false;
        }

        return true;
    }
    
    /// <summary>
    /// 获取两个单位距离
    /// </summary>
    public static double getDistance(ChaState unit, ChaState unit2)
    {
        return 1F;
    }

}