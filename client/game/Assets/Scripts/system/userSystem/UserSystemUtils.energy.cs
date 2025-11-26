using ShineEngine;
using UnityEngine;

/// <summary>
/// 体力数据
/// </summary>
public static partial class UserSystemUtils
{
    // 体力帧间隔
    public static int energyTickCount = 0;
    // 每隔多少帧检查一次
    public static int energyMaxTick = 20;
    
    /// <summary>
    /// 初始化体力数据
    /// </summary>
    public static void initEnergyData()
    {
        var energyData = GPlayer.data.user.energyData;
        energyData.count = new SafeInt(getEnergyInitCount());
        energyData.lastRecoverTime = 0;
    }

    /// <summary>
    /// 体力帧更新
    /// </summary>
    /// <param name="dt"></param>
    public static void energyUpdate(int dt)
    {
        energyTickCount += 1;
        if (energyTickCount >= energyMaxTick)
        {
            energyTickCount = 0;
            recoverEnergy();
        }
    }

    /// <summary>
    /// 恢复体力
    /// </summary>
    public static void recoverEnergy()
    {
        var maxCount = getEnergyMaxCount();
        var energyData = GPlayer.data.user.energyData;
        if (energyData.count >= maxCount)
        {
            energyData.lastRecoverTime = 0;
            return;
        }
        
        var lastRecoverTime = energyData.lastRecoverTime;
        var curTime = getCurTimeMs();
        if (lastRecoverTime == 0)
        {
            energyData.lastRecoverTime = curTime;
            lastRecoverTime = energyData.lastRecoverTime;
        }
        
        var deltaTime = curTime - lastRecoverTime;
        if (deltaTime <= 0) return;
        
        // 恢复时间、每次恢复数量
        var recoverTime = getEnergyRecoverTime();
        var recoverCount = getEnergyRecoverCount();

        // 恢复次数
        var tmpRecoverCount = (int)(deltaTime / recoverTime);
        if (tmpRecoverCount <= 0) return;
        
        // 恢复体力数
        recoverCount *= tmpRecoverCount;
        recoverCount = Mathf.Min(recoverCount, maxCount - energyData.count);

        energyData.count += recoverCount;
        
        if (energyData.count >= maxCount)
        {
            energyData.lastRecoverTime = 0;
        }
        else
        {
            energyData.lastRecoverTime += tmpRecoverCount * recoverTime;
        }
        
        // 体力变化
        var resEvt = EventResUpdateData.create();
        resEvt.resId = EnumResType.energy;
        resEvt.dispatch();
    }

    /// <summary>
    /// 更新体力
    /// </summary>
    /// <param name="val"> 大于0加体力 小于0扣体力</param>
    /// <returns></returns>
    public static bool updateEnergyCount(int val)
    {
        var energyData = GPlayer.data.user.energyData;
        if (val < 0)
        {
            var beforeCount = energyData.count;
            var maxCount = getEnergyMaxCount();
            var tmpCount = energyData.count + val;
            if (tmpCount < 0)
            {
                return false;
            }
            
            // 扣体力后，小于最大体力需要计时
            if (beforeCount >= maxCount && tmpCount < maxCount)
            {
                energyData.lastRecoverTime = getCurTimeMs();
            }
            
            updateAchievementPro(AchievementType.energy, Mathf.Abs(val));
        }
        
        energyData.count += val;

        // 体力变化
        var resEvt = EventResUpdateData.create();
        resEvt.resId = EnumResType.energy;
        resEvt.dispatch();
        
        return true;
    }

    /// <summary>
    /// 体力倒计时剩余时间
    /// </summary>
    /// <returns></returns>
    public static int getEnergyLeftTime()
    {
        var energyData = GPlayer.data.user.energyData;
        var maxCount = getEnergyMaxCount();
        var count = energyData.count;
        if (maxCount <= count)
        {
            return 0;
        }
        
        var recoverTime = getEnergyRecoverTime();
        var curTime = getCurTimeMs();
        if (curTime == 0)
        {
            return 0;
        }
        
        var leftTime = energyData.lastRecoverTime + recoverTime - curTime;
        if (leftTime <= 0)
        {
            leftTime = 0;
        }
        return (int)leftTime;
    }

    /// <summary>
    /// 体力是否足够
    /// </summary>
    /// <param name="needCount"></param>
    /// <returns></returns>
    public static bool isEnergyEnough(int needCount)
    {
        return GPlayer.data.user.energyData.count >= needCount;
    }
    
    /// <summary>
    /// 初始体力数量
    /// </summary>
    /// <returns></returns>
    public static int getEnergyInitCount()
    {
        return GConstant.InitialTicket;
    }

    /// <summary>
    /// 最大体力数量
    /// </summary>
    /// <returns></returns>
    public static int getEnergyMaxCount()
    {
        return GConstant.TicketMax;
    }

    /// <summary>
    /// 体力恢复时间(秒)
    /// </summary>
    /// <returns></returns>
    public static int getEnergyRecoverTime()
    {
        return GConstant.TicketCD;
    }

    /// <summary>
    /// 每次恢复体力数
    /// </summary>
    /// <returns></returns>
    public static int getEnergyRecoverCount()
    {
        return GConstant.CDNum;
    }
}