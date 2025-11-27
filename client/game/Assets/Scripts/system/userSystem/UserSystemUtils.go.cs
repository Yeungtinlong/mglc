using ShineEngine;

/// <summary>
/// 任务数据
/// </summary>
public static partial class UserSystemUtils
{
    // 任务前往
    public static SMap<int, int> taskWayGoType = new SMap<int, int>();
    
    public static void initWayGoType()
    {
        // 任务前往
        initTaskWayGoType();
    }
    
    /// <summary>
    /// 任务前往
    /// </summary>
    public static void initTaskWayGoType()
    {
        taskWayGoType.Add(AchievementType.buyShop, WayGoType.navShop);
        taskWayGoType.Add(AchievementType.level, WayGoType.navBattle);
        taskWayGoType.Add(AchievementType.monster, WayGoType.navBattle);
        taskWayGoType.Add(AchievementType.ad, WayGoType.navBattle);
        taskWayGoType.Add(AchievementType.energy, WayGoType.navBattle);
    }

    /// <summary>
    /// 任务前往
    /// </summary>
    /// <param name="taskType"></param>
    /// <returns></returns>
    public static int getTaskWayGoType(int taskType)
    {
        if (taskWayGoType.tryGetValue(taskType, out var wayType))
        {
            return wayType;
        }

        return WayGoType.none;
    }
}