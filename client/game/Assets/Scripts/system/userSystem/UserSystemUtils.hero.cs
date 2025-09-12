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
    /// 获取默认英雄Id
    /// </summary>
    /// <returns></returns>
    public static int getDefaultHeroId()
    {
        return 1;
    }
}