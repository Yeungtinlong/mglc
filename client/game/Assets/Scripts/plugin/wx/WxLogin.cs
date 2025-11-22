using System;
using LitJson;
using ShineEngine;
using UnityEngine.Scripting;
using System.Collections.Generic;
using P8SDKWeChat;

[Preserve]
public class WxLogin : ILoginSDK
{
    private bool _isLogin = false;

    private static Dictionary<string, string> queryDict = null;

    public void initSDK()
    {
#if UNITY_EDITOR
        return;
#endif
    }

    public void login(int type, Action<LoginResultData> overFunc)
    {
#if UNITY_EDITOR
        string deviceID = MainC.nativeSdk.getDeviceID();
        _isLogin = true;
        overFunc(new LoginResultData()
        {
            result = new ResultData(),
            nativeUser = new NativeUser()
            {
                openID = "wx_" + deviceID,
                unionID = "wx_" + deviceID,
                name = "wx_test_" + deviceID,
                avator = ""
            }
        });
        return;
#endif

        Action<int, string> errCall = (int code, string err) =>
        {
            overFunc(new LoginResultData()
            {
                result = new ResultData()
                {
                    code = code,
                    message = err
                }
            });
        };
        
        P8SDK.Login(new LoginOption()
        {
            success = res =>
            {
                P8SDK.Log($"login success: {JsonMapper.ToJson(res)}");
                _isLogin = true;
                
                NativeUser nativeUser = new NativeUser();
                nativeUser.openID = res.data.openid;
                nativeUser.unionID = res.data.openid;
                GameC.player.getData().syncData.nativeUser = nativeUser;

                overFunc(new LoginResultData
                {
                    result = new ResultData(),
                    nativeUser = nativeUser
                });
            },
            fail = res =>
            {
                P8SDK.Log($"login fail: {JsonMapper.ToJson(res)}");
                errCall(-1000001, "登录失败");
            },
        });
    }

    public void isLogin(Action<bool> overFunc)
    {
#if UNITY_EDITOR
        overFunc(true);
#endif
        overFunc(_isLogin);
    }

    public void logOut(Action<ResultData> overFunc)
    {
        overFunc(new ResultData());
    }


    public void getUserInfo(int x, int y, int width, int height, Action<LoginResultData> overFunc)
    {
        overFunc(new LoginResultData());
    }
}