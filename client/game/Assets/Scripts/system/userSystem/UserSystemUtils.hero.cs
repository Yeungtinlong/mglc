using System.Collections.Generic;
using ShineEngine;

/// <summary>
/// 英雄数据
/// </summary>
public static partial class UserSystemUtils
{
    /// <summary>
    /// 新用户初始化英雄数据
    /// </summary>
    public static void initNewHeroData()
    {
        var heroId = getDefaultHeroId();
        getHeroItemData(heroId);
    }

    /// <summary>
    /// 获取单个英雄数据
    /// </summary>
    /// <returns></returns>
    public static HeroItemData getHeroItemData(int id)
    {
        var heroDict = GPlayer.data.user.heroData;

        if (!heroDict.heroItemDict.TryGetValue(id, out var heroItemData))
        {
            heroItemData = new HeroItemData()
            {
                id = id,
                level = 1,
            };
            heroDict.heroItemDict.Add(id, heroItemData);
        }
        return heroItemData;
    }

    /// <summary>
    /// 英雄升级
    /// </summary>
    /// <param name="id"></param>
    public static void heroLevel(int id)
    {
        // 是否最大等级
        
        // 资源是否足够

        var heroItemData = getHeroItemData(id);
        heroItemData.level += 1;

        // 红点
        initHeroRedPoint();
    }

    /// <summary>
    /// 红点
    /// </summary>
    public static void initHeroRedPoint()
    {
        
    }

    /// <summary>
    /// 已有英雄Id列表
    /// </summary>
    /// <returns></returns>
    public static SList<int> getHeroIdList()
    {
        var idList = new SList<int>();

        var heroDict = GPlayer.data.user.heroData.heroItemDict;
        foreach (var kv in heroDict)
        {
            idList.Add(kv.Key);
        }
        
        return idList;
    }

    /// <summary>
    /// 随机英雄碎片
    /// </summary>
    /// <param name="count"></param>
    /// <returns></returns>
    public static SMap<int, int> randomHeroPiece(int count)
    {
        var countMap = new SMap<int, int>();
        var heroIdList = getHeroIdList();
        for (int i = 0; i < count; i++)
        {
            var index = MathUtils.randomRange(0, heroIdList.Count);
            var heroId = heroIdList[index];
            if (!countMap.tryGetValue(heroId, out var tmpCount))
            {
                tmpCount = 0;
                countMap[heroId] = tmpCount;
            }
            countMap[heroId] = tmpCount + 1;
        }
        return countMap;
    }
    
    /// <summary>
    /// 随机英雄碎片
    /// </summary>
    /// <param name="count"></param>
    /// <returns></returns>
    public static SList<RewardData> randomHeroPieceRewardData(int count)
    {
        var rewardList = new SList<RewardData>();
        var countMap = randomHeroPiece(count);
        countMap.forEach((heroId, tmpCount) =>
        {
            rewardList.Add(new RewardData()
            {
                rewardResId = heroId,
                rewardNum = tmpCount
            });
        });
        return rewardList;
    }
    
    /// <summary>
    /// 获取默认英雄Id
    /// </summary>
    /// <returns></returns>
    public static int getDefaultHeroId()
    {
        return 1;
    }
}