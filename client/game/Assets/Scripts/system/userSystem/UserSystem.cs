using System;
using System.Collections.Generic;
using ShineEngine;
using SprotoType;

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
        BIRegisterData.sendAndDispose(GPlayer.data.saveUuid);
        UserSystemUtils.initIdleData();
    }


    public override void onInitSystem()
    {
        MainC.nativeSdk.statLogin(GPlayer.data.saveUuid);
        BILoginData.sendAndDispose(GameOfflineControl.isNewPlayer);
    }

    public override void onStartUpdate()
    {
        base.onStartUpdate();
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

        if (!TimeUtils.isSameDay(lastTime, curTime))
        {
            EventNewDayData.create().dispatch();
        }

        GPlayer.data.user.timeData.curServerTime = curTime;
        if (dt < 1000)
        {
            GPlayer.data.user.totalOnlineTime += dt;
        }
    }

    [BindSysEvent]
    private void onEventPrayEndData(EventPrayEndData evt)
    {
        var list = GPlayer.data.user.funcUnlockList;
        var count = GPlayer.data.user.prayRuneCount;
        var prayCfg = GPrayListConfig.getG(count);
        if (prayCfg != null && prayCfg.functionUnlock > 0)
        {
            if (!list.Contains(prayCfg.functionUnlock))
            {
                list.Add(prayCfg.functionUnlock);
            }
        }
    }

    [BindSysEvent]
    private void onEventFuncUnlockFireTipData(EventFuncUnlockFireTipData evt)
    {
        var list = GPlayer.data.user.funcUnlockFireList;
        if (!list.Contains(evt.type))
        {
            list.Add(evt.type);
        }
    }

    /// <summary>
    /// 通过地点
    /// </summary>
    /// <param name="evt"></param>
    ///
    [BindSysEvent]
    public void onPassPlace(EventPassPlaceData evt)
    {
        UserSystemUtils.getTmpIdleRewardTotalList(true);
    }
    
    /// <summary>
    /// 新的一天
    /// </summary>
    [BindSysEvent]
    public void onNewDay(EventNewDayData evt)
    {
        UserSystemUtils.resetAdData();
    }
}