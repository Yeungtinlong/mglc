using ShineEngine;

/// <summary>
/// 英雄数据
/// </summary>
public static partial class UserSystemUtils
{
    // 最大等级
    public static int heroMaxLevel => GCommonConfigEx.heroMaxLevel;
    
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
    /// <param name="id">英雄Id</param>
    public static void heroLevel(EventHeroLevelData evt)
    {
        var id = evt.id;
        var heroItemData = getHeroItemData(id);
        // 是否最大等级
        if (heroItemData.level >= heroMaxLevel)
        {
            evt.code = ErrorCode.ERROR_CODE_MAX_LEVEL;
            evt.message = ConstantUtils.hasMaxLevelTxt;
            return;
        }

        var heroIndex = getHeroIndex(evt.id);
        
        // 资源是否足够
        var heroUpConfig = getHeroUpConfig(heroItemData.level);
        var needCount = heroUpConfig.price[heroIndex];
        if (!ResSystemUtils.resUpdate(GHeroConfig.getG(id).item, -needCount))
        {
            evt.code = ErrorCode.ERROR_CODE_RES_NOT_ENOUGH;
            evt.message = ConstantUtils.pieceNotEnoughTxt;
            return;
        }
        
        heroItemData.level += 1;
        
        // 资源变化时会通知红点系统，所以这里不需要通知
    }

    /// <summary>
    /// 红点
    /// </summary>
    public static void initHeroRedPoint()
    {
        var count = 0;

        var heroItemDict = GPlayer.data.user.heroData.heroItemDict;
        foreach (var kv in heroItemDict)
        {
            if (isHeroCanUp(kv.Value.id))
            {
                count = 1;
                break;
            }
        }
        
        getRedPosition(GRedPointType.MainHero).redPointNum = count;
    }

    /// <summary>
    /// 英雄是否可升级
    /// </summary>
    /// <param name="heroId"></param>
    /// <returns></returns>
    public static bool isHeroCanUp(int heroId)
    {
        var heroConfig = GHeroConfig.getG(heroId);
        var heroItemData = getHeroItemData(heroId);
        if (heroItemData.level < 1 || heroItemData.level > heroMaxLevel)
        {
            return false;
        }

        var heroIndex = getHeroIndex(heroId);
        var upConfig = GHeroUpConfig.getG(heroItemData.level);
        if (!ResSystemUtils.isEnoughResData(heroConfig.item, upConfig.price[heroIndex]))
        {
            return false;
        }
        
        return true;
    }
    
    /// <summary>
    /// 英雄等级配置
    /// </summary>
    /// <param name="heroLevel"></param>
    /// <returns></returns>
    public static GHeroUpConfig getHeroUpConfig(int heroLevel)
    {
        return GHeroUpConfig.getG(heroLevel);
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
            if (kv.Value.level > 0)
            {
                idList.Add(kv.Key);  
            }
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

    /// <summary>
    /// 英雄索引
    /// </summary>
    /// <param name="heroId"></param>
    /// <returns></returns>
    public static int getHeroIndex(int heroId)
    {
        return GCommonConfigEx.getHeroIndexByHeroId(heroId);
    }
}