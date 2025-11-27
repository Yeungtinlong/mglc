using System;
using ShineEngine;

/// <summary>
/// 通用
/// </summary>
public class GCommonConfigEx : IConfigEx
{
    // 英雄Id列表
    public static IntList heroIdList;
    // 英雄最大等级
    public static int heroMaxLevel = 0;
    // 等级临时数据
    public static SMap<int, TmpHeroItemData> tmpHeroItemDict = new();

    // 任务Id列表
    public static IntList taskIdList;

    // 任务经验
    public static IntList taskExpIdList;
    
    public void onInit()
    {
        // 英雄配置
        initHeroConfig();

        // 任务Id
        taskIdList = GTaskConfig.getGDic().getSortedKeyList();
        taskExpIdList = GTaskPointsConfig.getGDic().getSortedKeyList();
    }
    
    /// <summary>
    /// 英雄配置
    /// </summary>
    public void initHeroConfig()
    {
        var heroIdList = GHeroConfig.getGDic().getSortedKeyList();
        GCommonConfigEx.heroIdList = heroIdList;

        // 最大等级
        var pgLevel = 1;
        var bdLevel = 1;
        var dzLevel = 1;
        GHeroUpConfig.getGDic().getSortedKeyList().forEach(level =>
        {
            var levelConfig = GHeroUpConfig.getG(level);
            if (levelConfig.id > 0)
            {
                heroMaxLevel = Math.Max(heroMaxLevel, levelConfig.id);
                if (levelConfig.skillup == 1)
                {
                    pgLevel += 1;
                }
                else if (levelConfig.skillup == 2)
                {
                    bdLevel += 1;
                }
                else if (levelConfig.skillup == 3)
                {
                    dzLevel += 1;
                }

                tmpHeroItemDict[levelConfig.id] = new TmpHeroItemData()
                {
                    pgLevel = pgLevel,
                    bdLevel = bdLevel,
                    dzLevel = dzLevel,
                };
            }
        });
    }

    /// <summary>
    /// 获取英雄索引
    /// </summary>
    /// <param name="heroId"></param>
    /// <returns></returns>
    public static int getHeroIndexByHeroId(int heroId)
    {
        return heroIdList.indexOf(heroId);
    }

    /// <summary>
    /// 英雄临时数据
    /// </summary>
    /// <param name="level"></param>
    /// <returns></returns>
    public static TmpHeroItemData getTmpHeroItemData(int level)
    {
        if (tmpHeroItemDict.tryGetValue(level, out var tmpHeroItemData))
        {
            return tmpHeroItemData;
        }
        return null;
    }
}