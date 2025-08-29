using System;
using ShineEngine;
using TapTap.Common;
using TapTap.Login;
using UnityEngine;
using TapTap.Bootstrap;

public class TapTapLogin : ILoginSDK
{

    public void initSDK()
    {
        var config = new TapConfig.Builder() 
            .ClientID("I9AvPdpt6jc06ucM6F") // 必须，开发者中心对应 Client ID
            .ClientToken("5V7SHCxgYRwEqZXRljm27wRITsOd29Rk1zwkmLaK") // 必须，开发者中心对应 Client Token
            .ServerURL("https://dmlogin.younengren.com") // 必须，开发者中心 > 你的游戏 > 游戏服务 > 云服务 > 数据存储 > 服务设置 > 自定义域名 绑定域名
            .RegionType(RegionType.CN) // 非必须，默认 CN 表示中国大陆，IO 表示其他国家或地区
            .ConfigBuilder();
        TapBootstrap.Init(config);
    }

    public async void login(Action<LoginResultData> overFunc)
    {
        LoginResultData result = new LoginResultData();
        result.result = new ResultData();
        try
        {
            // 在 iOS、Android 系统下，会唤起 TapTap 客户端或以 WebView 方式进行登录
            // 在 Windows、macOS 系统下显示二维码（默认）和跳转链接（需配置）
            Ctrl.log("开始taptap登陆...");
            var accessToken = await TapLogin.Login();
            Ctrl.log("TapTap 登录成功 accessToken:" + accessToken.ToJson());
            var profile = await TapLogin.FetchProfile();
            Ctrl.log("TapTap 读取数据 profile:" + profile.ToJson());

            result.nativeUser = new NativeUser();
            result.nativeUser.accessToken = accessToken.ToString();

            result.nativeUser.avator = profile.avatar;
            result.nativeUser.name = profile.name;
            result.nativeUser.openID = "third_tap_" + profile.openid;
            Ctrl.log($"TapTap 登录成功！");

            overFunc(result);
        }
        catch (Exception e)
        {
            Ctrl.log("TapTap 登录失败！" + e.Message + "\n" + e.StackTrace);

            if (e is TapException tapError) // using TapTap.Common
            {
                Ctrl.log($"encounter exception:{tapError.code} message:{tapError.message}");
                if (tapError.code == (int) TapErrorCode.ERROR_CODE_BIND_CANCEL) // 取消登录
                {
                    Ctrl.log("登录取消");
                }

                result.result.code = tapError.code;
                result.result.message = tapError.message;
            }
            else
            {
                result.result.code = -1;
                result.result.message = e.Message;
            }

            overFunc(result);
        }
    }

    public async void isLogin(Action<bool> overFunc)
    {
        // 获取登录状态
        try
        {
            var accesstoken = await TapLogin.GetAccessToken();
            Debug.Log("已登录");
            ThreadControl.addMainFunc((() => { overFunc(true); }));
            // 直接进入游戏
        }
        catch (Exception e)
        {
            Debug.Log("当前未登录");
            // 开始登录
            ThreadControl.addMainFunc((() => { overFunc(true); }));
        }
    }

    public void logOut(Action<ResultData> overFunc)
    {
        TapLogin.Logout();
        overFunc(new ResultData()
        {
            code = 0,
            message = "退出登陆"
        });
    }
}