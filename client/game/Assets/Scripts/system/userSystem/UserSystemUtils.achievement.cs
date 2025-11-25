/// <summary>
/// 成就数据
/// </summary>
public static partial class UserSystemUtils
{
    /// <summary>
    /// 成就条目数据
    /// </summary>
    /// <param name="achievementType"></param>
    /// <returns></returns>
    public static AchievementItemData getAchievementItemData(int achievementType)
    {
        var achievementData = getAchievementData();
        if (!achievementData.itemDict.TryGetValue(achievementType, out var itemData))
        {
            itemData = new AchievementItemData()
            {
                type = achievementType,
                pro = 0,
            };
            achievementData.itemDict[achievementType] = itemData;
        }
        return itemData;
    }
    
    /// <summary>
    /// 获取成就数据
    /// </summary>
    /// <returns></returns>
    public static AchievementData getAchievementData()
    {
        return GPlayer.data.user.achievementData;
    }
}