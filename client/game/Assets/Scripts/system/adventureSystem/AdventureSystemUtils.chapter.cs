using System.Collections.Generic;
using ShineEngine;

public static partial class AdventureSystemUtils
{
    /// <summary>
    /// 获取有奖励的地点Id
    /// </summary>
    /// <returns></returns>
    public static List<int> getChapterRewardPlaceIdList()
    {
        return GAdventurePlaceConfigEx.chapterRewardPlaceIdList;
    }

    /// <summary>
    /// 获取章节奖励状态
    /// </summary>
    /// <param name="placeId">0不可领 1可领 2已领取</param>
    /// <returns></returns>
    public static int getChapterRewardState(int placeId)
    {
        var rewardPlaceIdList = getChapterRewardList();
        int passPlaceId = getAdvPalceId();
        if (placeId >= passPlaceId)
        {
            return 0;
        }
        return rewardPlaceIdList.Contains(placeId) ? 2 : 1;
    }

    /// <summary>
    /// 已领取奖励地点
    /// </summary>
    /// <returns></returns>
    public static List<int> getChapterRewardList()
    {
        return GPlayer.data.adventure.chapterData.chapterRewardPlaceIdList;
    }

    /// <summary>
    /// 章节奖励装备数据
    /// </summary>
    /// <returns></returns>
    public static Dictionary<string, EquipData> getChapterEquipDataDict()
    {
        return GPlayer.data.adventure.chapterData.rewardEquipData;
    }
    
    /// <summary>
    /// 是否有章节奖励可领取
    /// </summary>
    /// <returns></returns>
    public static bool isChapterRewardCanReceive()
    {
        int passPlaceId = getAdvPalceId();
        
        var placeIdList = getChapterRewardPlaceIdList();
        foreach (var tmpPlaceId in placeIdList)
        {
            if (tmpPlaceId >= passPlaceId)
            {
                break;
            }

            if (getChapterRewardState(tmpPlaceId) == 1) return true;
        }

        return false;
    }

    /// <summary>
    /// 初始化章节奖励数据
    /// </summary>
    public static void initChapterRewardData()
    {
        var rewardEquipData = GPlayer.data.adventure.chapterData.rewardEquipData;
        
        var placeIdList = getChapterRewardPlaceIdList();
        foreach (var tmpPlaceId in placeIdList)
        {
            var placeConfig = GAdventurePlaceConfig.getG(tmpPlaceId);
            var len = placeConfig.chapterReward.Length;
            for (int i = 0; i < len; i++)
            {
                var rewardType = placeConfig.chapterReward[i][0];
                if (rewardType == EnumRewardType.equip)
                {
                    var equipId = placeConfig.chapterReward[i][1];
                    var key = getChapterRewardEquipKey(tmpPlaceId, equipId, i);
                    if (!rewardEquipData.TryGetValue(key, out var tmpEquipData))
                    {
                        rewardEquipData[key] = EquipSystemUtils.genEquipData(equipId);
                    }
                }
            }
        }
    }

    /// <summary>
    /// 章节奖励装备Key
    /// </summary>
    /// <param name="placeId"></param>
    /// <param name="equipId"></param>
    /// <param name="index"></param>
    /// <returns></returns>
    public static string getChapterRewardEquipKey(int placeId, int equipId, int index)
    {
        return string.Format("{0}_{1}_{2}", placeId, equipId, index);
    }

    /// <summary>
    /// 领取章节奖励
    /// </summary>
    /// <param name="placeId"></param>
    public static void receiveChapterReward(EventChapterRewardData evt)
    {
        int placeId = evt.placeId;
        var placeConfig = GAdventurePlaceConfig.getG(placeId);
        if (placeConfig == null)
        {
            evt.code = ErrorCode.ERROR_CODE_PARAM_INVALID;
            EventShowTipsData.create("参数错误").dispatch();
            return;
        }

        // 是否领取
        var rewardPlaceIdList = getChapterRewardList();
        if (rewardPlaceIdList.Contains(placeId))
        {
            evt.code = ErrorCode.ERROR_CODE_PARAM_INVALID;
            EventShowTipsData.create("奖励已领取").dispatch();
            return;
        }

        // 发放奖励
        List<RewardData> rewardList = getChapterPlaceRewardList(placeConfig);
        EventSendRewardData.create(rewardList).dispatch();
        
        rewardPlaceIdList.Add(placeId);
    }

    /// <summary>
    /// 章节地点奖励
    /// </summary>
    /// <returns></returns>
    public static List<RewardData> getChapterPlaceRewardList(int placeId)
    {
        return getChapterPlaceRewardList(GAdventurePlaceConfig.getG(placeId));
    }
    /// <summary>
    /// 章节地点奖励
    /// </summary>
    /// <returns></returns>
    public static List<RewardData> getChapterPlaceRewardList(GAdventurePlaceConfig placeConfig)
    {
        List<RewardData> rewardList = new();
        if (placeConfig == null) return rewardList;
        
        var equipRewardDataDict = AdventureSystemUtils.getChapterEquipDataDict();
        for (int i = 0; i < placeConfig.chapterReward.Length; i++)
        {
            var rewardType = placeConfig.chapterReward[i][0];
            EquipData equipData = null;
            if (rewardType == EnumRewardType.equip)
            {
                var equipId = placeConfig.chapterReward[i][1];
                var key = AdventureSystemUtils.getChapterRewardEquipKey(placeConfig.place, equipId, i);
                equipData = equipRewardDataDict[key];
            }
            
            rewardList.Add(new RewardData()
            {
                rewardType = placeConfig.chapterReward[i][0],
                rewardResId = placeConfig.chapterReward[i][1],
                rewardNum = placeConfig.chapterReward[i][2],
                equipData = equipData,
            });
        }

        return rewardList;
    }
}