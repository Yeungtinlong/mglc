using System.Collections.Generic;

public class GAdventurePlaceConfigEx : IConfigEx
{
    public static Dictionary<int, List<GAdventurePlaceConfig>> chapterDict =
        new Dictionary<int, List<GAdventurePlaceConfig>>();

    // 地点上一个/下一个
    public static Dictionary<int, KeyValuePair<int, int>> placePrevNextDict = new();

    // 章节奖励地点列表
    public static List<int> chapterRewardPlaceIdList = new();
    
    public void onInit()
    {
        var placeIdList = new List<int>();
        
        var allCfgs = GAdventurePlaceConfig.getGDic();
        allCfgs.forEach((id, cfg) =>
        {
            if (!chapterDict.ContainsKey(cfg.chapter))
            {
                chapterDict.Add(cfg.chapter, new List<GAdventurePlaceConfig>());
            }

            chapterDict[cfg.chapter].Add(cfg);
            
            placeIdList.Add(cfg.place);

            if (cfg.chapterReward.Length > 0)
            {
                chapterRewardPlaceIdList.Add(cfg.place);
            }
        });
        foreach (var keyValuePair in chapterDict)
        {
            keyValuePair.Value.Sort((a, b) => { return a.place - b.place; });
        }
        
        placeIdList.Sort((o1, o2) => o1 - o2);
        var prePlaceId = 0;
        placeIdList.ForEach(tmpPlaceId =>
        {
            if (prePlaceId > 0)
            {
                placePrevNextDict[prePlaceId] = new KeyValuePair<int, int>(placePrevNextDict[prePlaceId].Key, tmpPlaceId);
            }
            placePrevNextDict.Add(tmpPlaceId, new KeyValuePair<int, int>(prePlaceId, 0));
            prePlaceId = tmpPlaceId;
        });
        
        chapterRewardPlaceIdList.Sort((o1, o2) => o1 - o2);
    }

    /// <summary>
    /// 获取冒险地点配置
    /// </summary>
    /// <param name="chapterId"></param>
    /// <param name="index"></param>
    /// <returns></returns>
    public static GAdventurePlaceConfig getAdvPlaceCfg(int chapterId, int index)
    {
        if (chapterDict.ContainsKey(chapterId))
        {
            if (chapterDict[chapterId].Count > index)
            {
                return chapterDict[chapterId][index];
            }
        }

        return null;
    }
}