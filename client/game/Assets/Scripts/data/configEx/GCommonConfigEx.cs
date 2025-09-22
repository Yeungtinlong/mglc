using ShineEngine;

/// <summary>
/// 通用
/// </summary>
public class GCommonConfigEx : IConfigEx
{
    // 英雄Id列表
    public static IntList heroIdList;
    // 英雄最大等级
    public static int heroMaxLevel;
    public void onInit()
    {
        // 英雄配置
        initHeroConfig();
    }
    
    /// <summary>
    /// 英雄配置
    /// </summary>
    public void initHeroConfig()
    {
        var heroIdList = GHeroConfig.getGDic().getSortedKeyList();
        GCommonConfigEx.heroIdList = heroIdList;

        // 最大等级
        var levelList = GHeroUpConfig.getGDic().getSortedKeyList();
        heroMaxLevel = levelList[^1];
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
}