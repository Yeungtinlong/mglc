using ShineEngine;

/// <summary>
/// 登录系统
/// </summary>
#if !NETCOREAPP
[UnityEngine.Scripting.Preserve]
#endif
public partial class UserSystem : BaseSystem<SDUserData>
{
    public override void onRegist()
    {
        MainC.nativeSdk.statRegister(GPlayer.data.saveUuid);
        
        // 初始体力
        UserSystemUtils.initEnergyData();
        
        // 新用户初始化英雄数据
        UserSystemUtils.initNewHeroData();

        // 新用户初始化炮台数据
        UserSystemUtils.initNewTurretData();
        
        // 任务数据
        UserSystemUtils.initNewTaskData();
        
        // 签到数据
        UserSystemUtils.initNewSignData();
    }


    public override void onInitSystem()
    {
        MainC.nativeSdk.statLogin(GPlayer.data.saveUuid);

        // 英雄临时数据
        UserSystemUtils.initTmpHeroData();
        
        // 初始化红点
        UserSystemUtils.initRedPointData();

        // 初始化解锁事件
        UserSystemUtils.initUnlockEventData();
        
        // 商店红点
        UserSystemUtils.initShopRedPoint();
        
        // 炮台红点
        UserSystemUtils.initTurrentRedPoint();

        // 英雄红点
        UserSystemUtils.initHeroRedPoint();
        
        // 任务红点
        UserSystemUtils.initTaskRedPoint();
        
        // 签到红点
        UserSystemUtils.initSignRedPoint();
        
        // 前往
        UserSystemUtils.initWayGoType();;
    }

    public override void onUpdate(int dt)
    {
        base.onUpdate(dt);
        
        var lastTime = GPlayer.data.user.timeData.curServerTime;
        var curTime = UserSystemUtils.getCurServerTimeMillis();
        if (lastTime == 0)
        {
            lastTime = curTime;
        }

        // 新的一天
        if (!TimeUtils.isSameDay(lastTime, curTime))
        {
            EventNewDayData.create().dispatch();
        }

        GPlayer.data.user.timeData.curServerTime = curTime;
        if (dt < 1000)
        {
            GPlayer.data.user.totalOnlineTime += dt;
        }
        
        // 体力恢复
        UserSystemUtils.energyUpdate(dt);
    }

    /// <summary>
    /// 新的一天
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    public void onNewDay(EventNewDayData evt)
    {
        // 重置商店数据
        UserSystemUtils.resetShopDayData();
        
        // 签到
        UserSystemUtils.resetDaySignData();
    }
    
    /// <summary>
    /// 监听资源更新事件
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    public void onResUpdate(EventResUpdateData evt)
    {
        if (evt.resId == EnumResType.gold)
        {
            UserSystemUtils.initTurrentRedPoint();    
        }
        else if (EnumResType.isHeroPiece(evt.resId)) // 英雄
        {
            UserSystemUtils.initHeroRedPoint();
        }
    }

    /// <summary>
    /// 签到
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    public void onSign(EventSignData evt)
    {
        UserSystemUtils.sign(evt);
    }
    
    /// <summary>
    /// 任务
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    public void onTask(EventTaskData evt)
    {
        if (evt.isTaskReward())
        {
            UserSystemUtils.taskReward(evt);
        }
        else if (evt.isExpReward())
        {
            UserSystemUtils.expReward(evt);
        }
    }

    /// <summary>
    /// 广告
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    public void onAd(EventAdData evt)
    {
        if (evt.isPlayAd() && evt.isPlaySuccess)
        {
            UserSystemUtils.updateAchievementPro(AchievementType.ad);
        }
    }
}