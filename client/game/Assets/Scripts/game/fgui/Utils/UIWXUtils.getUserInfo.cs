using System;
using System.Collections.Generic;
using FairyGUI;
using ShineEngine;
using UnityEngine;
#if SHINE_SDK_DNSDK || SHINE_SDK_WECHATMINI
using WeChatWASM;
#endif

public static partial class UIWXUtils
{
    public static void getUserInfo(Action<string> successCallback, Action failCallback)
    {
#if UNITY_EDITOR
        successCallback.Invoke("https://b.bdstatic.com/searchbox/icms/searchbox/img/young_boy.png");
        return;
#endif
        
        
#if !UNITY_EDITOR && (SHINE_SDK_DNSDK || SHINE_SDK_WECHATMINI)
        WX.GetSetting(new GetSettingOption()
        {
            success = (res) =>
            {
                // if (res.authSetting["scope.userInfo"])
                {
                    WX.GetUserInfo(new GetUserInfoOption()
                    {
                        success = (userInfo) =>
                        {
                            successCallback.Invoke(userInfo.userInfo.avatarUrl);
                        },
                        fail = (res) =>
                        {
                            Debug.Log("GetUserInfo fail" + JsonUtility.ToJson(res));
                            failCallback.Invoke();
                        },
                    });
                }
                // else
                // {
                //     Debug.Log("未授权重新拉起授权");
                //     failCallback.Invoke();
                // }
                
            },
            fail = (res) =>
            {
                Debug.Log("GetSetting fail" + JsonUtility.ToJson(res));
                failCallback.Invoke();
            }
        });
#endif
    }
}