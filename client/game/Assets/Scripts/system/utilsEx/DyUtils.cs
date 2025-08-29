using System;
using ShineEngine;
#if DY_MINI_GAME
using StarkSDKSpace;
#endif
using static System.String;

/// <summary>
/// 抖音工具类
/// </summary>
public static class DyUtils
{
    /// <summary>
    /// 检测侧边栏
    /// </summary>
    /// <returns></returns>
    public static void checkSideBar(Action<bool> success)
    {
#if DY_MINI_GAME
        if (CanIUse.GetStarkSideBarManager)
        {
            StarkSDK.API.GetStarkSideBarManager().CheckScene(StarkSideBar.SceneEnum.SideBar, b =>
            {
                success.Invoke(b);
                Ctrl.log("[checkSideBar] checkSideBar:" + b);
            }, () => { }, (errCode, errMsg) =>
            {
                Ctrl.log($"抖音工具类 check scene error, errCode:{errCode}, errMsg:{errMsg}");
            });
        }
#endif
    }

    /// <summary>
    /// 打开侧边栏
    /// </summary>
    public static void openSideBar(Action success)
    {
#if DY_MINI_GAME
        StarkSDK.API.GetStarkSideBarManager().NavigateToScene(StarkSideBar.SceneEnum.SideBar,
            success.Invoke,
            () => { }, 
            (errCode, errMsg) =>
            {
                Ctrl.errorLog($"抖音工具类 navigate to scene error, errCode:{errCode}, errMsg:{errMsg}");
            });
#endif
    }

    /// <summary>
    /// 是否从侧边栏打开
    /// </summary>
    public static bool isFromSideBar()
    {
        var launchFrom = "";
        var location = "";

        var launchData = GameC.player.getData().syncData.launchData;
        if (launchData != null && !IsNullOrEmpty(launchData.launchFrom) && !IsNullOrEmpty(launchData.location))
        {
            launchFrom = launchData.launchFrom;
            location = launchData.location;
        }
        else
        {
#if DY_MINI_GAME
            launchFrom = StarkSDK.s_ContainerEnv.GetLaunchFrom();
            location = StarkSDK.s_ContainerEnv.GetLocation();
#endif
        }
        Ctrl.log($"抖音工具类 isFromSideBar launchFrom:{launchFrom}, location:{location}");
        return "homepage".Equals(launchFrom) && "sidebar_card".Equals(location);

    }
}
