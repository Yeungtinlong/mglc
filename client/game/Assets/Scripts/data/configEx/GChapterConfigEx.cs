using System;
using ShineEngine;

public class GChapterConfigEx : IConfigEx
{
    // 关卡章节
    public static SMap<int, int> levelChapterMap = new SMap<int, int>();
    
    // 关卡Id对应第几关
    public static SMap<int, int> levelNumMap = new SMap<int, int>();

    // 最小/大章节Id
    public static int minChapterId = 0;
    public static int maxChapterId = 0;

    // 最小/大关卡Id
    public static int minLevelId = 0;
    public static int maxLevelId = 0;
    
    public void onInit()
    {
        GChapterConfig.getGDic().forEachValue(config =>
        {
            if (config != null)
            {
                var levelArr = config.level;
                var levelNum = 1;
                foreach (var tmpLevel in levelArr)
                {
                    if (tmpLevel > 0)
                    {
                        levelChapterMap.Add(tmpLevel, config.id);
                        levelNumMap.Add(tmpLevel, levelNum);
                        levelNum += 1;

                        if (minLevelId == 0)
                        {
                            minLevelId = tmpLevel;
                        }

                        minLevelId = Math.Min(minLevelId, tmpLevel);
                        maxLevelId = Math.Max(maxLevelId, tmpLevel);
                    }
                }

                if (minChapterId == 0)
                {
                    minChapterId = config.id;
                }

                if (maxChapterId == 0)
                {
                    maxChapterId = config.id;
                }

                minChapterId = Math.Min(minChapterId, config.id);
                maxChapterId = Math.Max(maxChapterId, config.id);
            }
        });
    }

    /// <summary>
    /// 获取章节Id
    /// </summary>
    /// <param name="level"></param>
    /// <returns></returns>
    public static int getChapterIdByLevel(int level)
    {
        return levelChapterMap.get(level);
    }

    /// <summary>
    /// 获取第几关
    /// </summary>
    /// <param name="level"></param>
    /// <returns></returns>
    public static int getLevelNumByLevel(int level)
    {
        return levelNumMap.get(level);
    }
}