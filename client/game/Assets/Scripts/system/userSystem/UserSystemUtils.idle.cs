using System.Collections.Generic;
using ShineEngine;

public static partial class UserSystemUtils
{
    /// <summary>
    /// 初始化巡逻数据
    /// </summary>
    public static void initIdleData()
    {
        getIdleLastReceiveRewardTime();
        getIdleLastRewardTime();
        getIdleLastRewardEquipTime();
    }
    
    /// <summary>
    /// 巡逻预览奖励
    /// </summary>
    /// <param name="isResetTime">是否重置时间</param>
    /// <returns></returns>
    public static List<RewardData> getTmpIdleRewardTotalList(bool isResetTime = false)
    {
        List<RewardData> rewardDataList = new();

        var idleData = GPlayer.data.user.idleData;
        var placeId = AdventureSystemUtils.getAdvPalceId();
        var placeConfig = GAdventurePlaceConfig.getG(placeId);
        
        // 普通奖励
        var tmpRewardList = getTmpIdleRewardList(placeConfig, isResetTime);
        if (isResetTime && tmpRewardList.Count > 0)
        {
            idleData.tmpResDataList.AddRange(tmpRewardList);
            idleData.tmpResDataList = ResSystemUtils.mergeRewardList(idleData.tmpResDataList);
        }
        else
        {
            rewardDataList.AddRange(tmpRewardList);    
        }
        
        rewardDataList.AddRange(idleData.tmpResDataList);
        
        // 装备奖励
        tmpRewardList = getTmpIdleEquipRewardList(placeConfig);
        rewardDataList.AddRange(tmpRewardList);
        rewardDataList.AddRange(idleData.tmpEquipDataList);
        
        return rewardDataList;
    }

    /// <summary>
    /// 临时巡逻奖励
    /// </summary>
    /// <returns></returns>
    public static List<RewardData> getTmpIdleRewardList(GAdventurePlaceConfig placeConfig, bool isResetTime = false)
    {
        var lastTime = getIdleLastRewardTime();
        var curTime = getCurServerTimeMillis();
        
        List<RewardData> rewardDataList = new();

        var deltaTime = curTime - lastTime;
        var minutes = deltaTime / TimeUtils.minuteTime;
        if (minutes > 0)
        {
            if (minutes >= GConstant.idleMaxTime * 60)
            {
                minutes = GConstant.idleMaxTime * 60;
                if (isResetTime)
                {
                    setIdleLastRewardTime(curTime);
                }
            }
            else if (isResetTime)
            {
                var tmpTime = lastTime + minutes * TimeUtils.minuteTime;
                setIdleLastRewardTime(tmpTime);
            }
            
            foreach (var tmpReward in placeConfig.idleReward)
            {
                var speed = tmpReward[2] / 60F; // 每分钟产出
                var count = CommonUtils.floatToInt1(speed * minutes);
                if (count > 0)
                {
                    rewardDataList.Add(new RewardData()
                    {
                        rewardType = tmpReward[0],
                        rewardResId = tmpReward[1],
                        rewardNum = count,
                    });
                }
            }
        }
        
        return rewardDataList;
    }

    /// <summary>
    /// 临时巡逻法宝奖励
    /// </summary>
    /// <returns></returns>
    public static List<RewardData> getTmpIdleEquipRewardList(GAdventurePlaceConfig placeConfig)
    {
        var lastTime = getIdleLastRewardEquipTime();
        var curTime = getCurServerTimeMillis();
        
        List<RewardData> rewardDataList = new();

        var deltaTime = curTime - lastTime;
        var hours = deltaTime / TimeUtils.hourTime;
        if (hours >= 1)
        {
            if (hours >= GConstant.idleMaxTime)
            {
                hours = GConstant.idleMaxTime;
                setIdleLastRewardEquipTime(curTime);
            }
            else
            {
                var tmpTime = lastTime + hours * TimeUtils.hourTime;
                setIdleLastRewardEquipTime(tmpTime);
            }
            for (int i = 0; i < hours; i++)
            {
                var count = CommonUtils.randomWeight(placeConfig.idleEquipment);
                for (int j = 0; j < count; j++)
                {
                    var equpData = EquipSystemUtils.randomEquipDataWithIdle();
                    rewardDataList.Add(new RewardData()
                    {
                        rewardType = EnumRewardType.equip,
                        rewardResId = equpData.configId,
                        rewardNum = 1,
                        equipData = equpData,
                    });
                }
            }
            GPlayer.data.user.idleData.tmpEquipDataList.AddRange(rewardDataList);
        }
        
        return rewardDataList;
    }
    
    /// <summary>
    /// 上次领取奖励时间
    /// </summary>
    /// <returns></returns>
    public static long getIdleLastReceiveRewardTime()
    {
        if (GPlayer.data.user.idleData.lastReceiveRewardTime == 0)
        {
            GPlayer.data.user.idleData.lastReceiveRewardTime = getCurServerTimeMillis();
        }
        return GPlayer.data.user.idleData.lastReceiveRewardTime;
    }
    public static void setIdleLastReceiveRewardTime(long curTime)
    {
        GPlayer.data.user.idleData.lastReceiveRewardTime = curTime;
    }
    
    /// <summary>
    /// 上次领取奖励时间
    /// </summary>
    /// <returns></returns>
    public static long getIdleLastRewardTime()
    {
        if (GPlayer.data.user.idleData.lastRewardTime == 0)
        {
            GPlayer.data.user.idleData.lastRewardTime = getCurServerTimeMillis();
        }
        return GPlayer.data.user.idleData.lastRewardTime;
    }
    public static void setIdleLastRewardTime(long curTime)
    {
        GPlayer.data.user.idleData.lastRewardTime = curTime;
    }
    
    /// <summary>
    /// 上次领取奖励时间
    /// </summary>
    /// <returns></returns>
    public static long getIdleLastRewardEquipTime()
    {
        if (GPlayer.data.user.idleData.lastRewardEquipTime == 0)
        {
            GPlayer.data.user.idleData.lastRewardEquipTime = getCurServerTimeMillis();
        }
        return GPlayer.data.user.idleData.lastRewardEquipTime;
    }
    public static void setIdleLastRewardEquipTime(long curTime)
    {
        GPlayer.data.user.idleData.lastRewardEquipTime = curTime;
    }
    
    /// <summary>
    /// 巡逻领取奖励
    /// </summary>
    public static void idleReceive(EventIdleData evt)
    {
        List<RewardData> rewardList = getTmpIdleRewardTotalList(true);
        if (rewardList.Count == 0)
        {
            evt.code = ErrorCode.ERROR_CODE_PARAM_INVALID;
            EventShowTipsData.create("巡逻时间不足").dispatch();
            return;
        }
        
        rewardList = ResSystemUtils.mergeRewardList(rewardList);
        EventSendRewardData.create(rewardList).dispatch();

        var curTime = getCurServerTimeMillis();
        var idleData = GPlayer.data.user.idleData;
        idleData.tmpResDataList.Clear();
        idleData.tmpEquipDataList.Clear();
        setIdleLastRewardTime(curTime);
        setIdleLastReceiveRewardTime(curTime);
    }
    
    /// <summary>
    /// 巡逻快速领取奖励
    /// </summary>
    public static void idleFastReceive(EventIdleData evt)
    {
        if (!evt.isAd)
        {
            var adConfig = GAdvertTypeConfig.getG(GAdvertType.IdleQuick);
            if (!ResSystemUtils.isEnoughResData(GResType.Copper, adConfig.price))
            {
                EventShowResDetailData.create(GResType.Copper).dispatch();
                return;
            }
            
            // 更新资源
            EventResUpdateData.create(GResType.Copper, -adConfig.price).dispatch();
        }
        
        var placeId = AdventureSystemUtils.getAdvPalceId();
        var placeConfig = GAdventurePlaceConfig.getG(placeId);

        var rewardList = new List<RewardData>();
        
        // 普通资源奖励
        foreach (var tmpRewardArr in placeConfig.idleReward)
        {
            rewardList.Add(new RewardData()
            {
                rewardType = EnumRewardType.res,
                rewardResId = tmpRewardArr[1],
                rewardNum = tmpRewardArr[2] * GConstant.idleQuickTime,
            });
        }
        
        // 法宝奖励
        for (int i = 0; i < GConstant.idleQuickTime; i++)
        {
            var count = CommonUtils.randomWeight(placeConfig.idleEquipment);
            for (int j = 0; j < count; j++)
            {
                var equpData = EquipSystemUtils.randomEquipDataWithIdle();
                rewardList.Add(new RewardData()
                {
                    rewardType = EnumRewardType.equip,
                    rewardResId = equpData.configId,
                    rewardNum = 1,
                    equipData = equpData,
                });
            }
        }
        
        // 发放奖励
        EventSendRewardData.create(rewardList).dispatch();
        
        // 更新广告数据
        if (!evt.isAd)
        {
            updateAdData(GAdvertType.IdleQuick);
        }
    }

    /// <summary>
    /// 巡逻时间
    /// </summary>
    /// <returns></returns>
    public static long getIdleTime()
    {
        var tmpTime = getIdleLastReceiveRewardTime();
        var curTime = getCurServerTimeMillis();

        var deltaTime = curTime - tmpTime;
        if (deltaTime < 0)
        {
            deltaTime = 0;
        }

        if (deltaTime >= GConstant.idleMaxTime * TimeUtils.hourTime)
        {
            deltaTime = GConstant.idleMaxTime * TimeUtils.hourTime;
        }

        return deltaTime;
    }

    /// <summary>
    /// 巡逻时间是否达到最大值
    /// </summary>
    /// <returns></returns>
    public static bool isIdleMaxTime()
    {
        var idleTime = getIdleTime();
        return idleTime >= GConstant.idleMaxTime * TimeUtils.hourTime;
    }
}