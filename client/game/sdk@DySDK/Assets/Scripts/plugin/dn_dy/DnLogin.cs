using System;
using System.Collections.Generic;
using Newtonsoft.Json;
using ShineEngine;
using StarkSDKSpace.UNBridgeLib.LitJson;
using StarkSDKSpace;
using UnityEngine;
using UnityEngine.Scripting;

[Preserve]
public class DnLogin : ILoginSDK
{
    private bool _isLogin = false;
    
    private const string TAG = "动能登录";

    private static Dictionary<string, string> queryDict = null;

    public void initSDK()
    {
// #if UNITY_EDITOR
//         return;
// #endif

        BIControl.appedUrlParamAction += builder =>
        {
            builder.put("_model", Wb.CoreManager.Instance.GetSystemInfo()?.model);
            builder.put("_envVersion", Wb.CoreManager.Instance.GetVerName());
            builder.put("_platform", Wb.CoreManager.Instance.GetSystemInfo()?.platform);
        };

        BIControl.appedDictParamAction += dict =>
        {
            dict.Add("_model", Wb.CoreManager.Instance.GetSystemInfo()?.model);
            dict.Add("_envVersion", Wb.CoreManager.Instance.GetVerName());
            dict.Add("_platform", Wb.CoreManager.Instance.GetSystemInfo()?.platform);
        };

    }

    public void login(int type,Action<LoginResultData> overFunc)
    {
        Debug.Log( TAG + "登录 login " + DnSDK.nativeUser.openID);
        GameC.player.getData().syncData.nativeUser = DnSDK.nativeUser;
        _isLogin = true;
        overFunc(new LoginResultData()
        {
            nativeUser = DnSDK.nativeUser,
            result = new ResultData()
            {
                code = 0,
                message = ""
            }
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
        StarkSDK.API.GetAccountManager().GetScUserInfo((ref ScUserInfo scUserInfo) =>
        {
            Ctrl.log(TAG + "[GGameMainControl] get userInfo success userInfo:" + JsonMapper.ToJson(scUserInfo));
            overFunc(new LoginResultData
            {
                result = new ResultData(),
                nativeUser = new NativeUser
                {
                    name = scUserInfo.nickName,
                    avator = scUserInfo.avatarUrl
                }
            });
        }, (msg =>
        {
            Ctrl.log(TAG + "[GGameMainControl] get userInfo fail errMsg:" + msg);
            overFunc(new LoginResultData
            {
                result = new ResultData
                {
                    code = -1,
                    message = msg
                },
                nativeUser = null
            });
        }));
    }
}