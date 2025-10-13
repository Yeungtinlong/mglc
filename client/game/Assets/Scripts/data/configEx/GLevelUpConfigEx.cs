using ShineEngine;

public class GLevelUpConfigEx : IConfigEx
{
    // 最大等级
    public static int maxLevel = 0;
    
    public void onInit()
    {
        var levelList = GLevelUpConfig.getGDic().getSortedKeyList();
        maxLevel = levelList.get(levelList.size() - 1);
    }

    /// <summary>
    /// 获取最大等级
    /// </summary>
    /// <returns></returns>
    public static int getMaxLevel()
    {
        return maxLevel;
    }
}

/// <summary>
/// 等级经验数据
/// </summary>
public class LevelExpData
{
    // 等级
    public int level;
    
    // 经验
    public int exp;
}