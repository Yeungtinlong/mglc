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
    }


    public override void onInitSystem()
    {
        MainC.nativeSdk.statLogin(GPlayer.data.saveUuid);
        
        // 初始化红点
        UserSystemUtils.initRedPointData();

        // 初始化解锁事件
        UserSystemUtils.initUnlockEventData();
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
        }

        GPlayer.data.user.timeData.curServerTime = curTime;
        if (dt < 1000)
        {
            GPlayer.data.user.totalOnlineTime += dt;
        }
        
        // 体力恢复
        UserSystemUtils.energyUpdate(dt);
    }
}