using System;
using LitJson;
using ShineEngine;
using UnityEngine;
using UnityEngine.Scripting;
using WeChatWASM;
using Newtonsoft.Json;
using System.Collections.Generic;
using SystemInfo = UnityEngine.SystemInfo;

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

        BIControl.appedUrlParamAction += builder =>
        {
            builder.put("_model", WX.GetSystemInfoSync()?.model);
            builder.put("_envVersion", WX.GetAccountInfoSync()?.miniProgram?.envVersion);
            builder.put("_platform", WX.GetSystemInfoSync()?.platform);
        };

        BIControl.appedDictParamAction += dict =>
        {
            dict.Add("_model", WX.GetSystemInfoSync()?.model);
            dict.Add("_envVersion", WX.GetAccountInfoSync()?.miniProgram?.envVersion);
            dict.Add("_platform", WX.GetSystemInfoSync()?.platform);


            if (queryDict == null && !StringUtils.isNullOrEmpty(GameC.gameLogin._config?.data?.query))
            {
                try
                {
                    queryDict = JsonUtility.FromJson<Dictionary<string, string>>(GameC.gameLogin._config?.data
                        ?.query);
                    if (queryDict == null)
                    {
                        queryDict = new Dictionary<string, string>();
                    }
                }
                catch (Exception e)
                {
                    queryDict = new Dictionary<string, string>();
                    Ctrl.errorLog("query 解析失败:" + GameC.gameLogin._config?.data?.query);
                }
            }

            //只统计渠道信息
            if (queryDict != null && queryDict.ContainsKey("channel"))
            {
                dict["__wx_channel"] = queryDict["channel"];
            }
        };
    }

    public void login(int type, Action<LoginResultData> overFunc)
    {
#if !UNITY_EDITOR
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
        WX.Login(new LoginOption()
        {
            fail = result =>
            {
                _isLogin = false;
                Ctrl.errorLog("[GGameMainControl] wx login fail " + result.errMsg);
                errCall(-1000001, result.errMsg);
            },
            success = (result =>
            {
                _isLogin = true;
                Ctrl.log("[GGameMainControl] wx login sucess : " + result.code);
                CLHttpServerRequest.requestWxOpenId(result.code, (respData =>
                {
                    Ctrl.log("[GGameMainControl] get openId success openId: " + respData.openId);
                    NativeUser nativeUser = new NativeUser();
                    nativeUser.openID = respData.openId;
                    nativeUser.unionID = respData.openId;
                    GameC.player.getData().syncData.nativeUser = nativeUser;

                    overFunc(new LoginResultData
                    {
                        result = new ResultData(),
                        nativeUser = nativeUser
                    });
                }), (errMsg => { errCall(-1000002, errMsg); }));
            })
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
#if UNITY_EDITOR
        overFunc(new LoginResultData());
        return;
#endif
        var wxBtn = WX.CreateUserInfoButton(x, y, width, height, "zh_CN", true);
        wxBtn.Show();
        wxBtn.OnTap(response =>
        {
            if (response.errCode == 0)
            {
                Ctrl.log("[GGameMainControl] get userInfo success userInfo:" + JsonMapper.ToJson(response.userInfo));
                overFunc(new LoginResultData
                {
                    result = new ResultData(),
                    nativeUser = new NativeUser
                    {
                        name = response.userInfo.nickName,
                        avator = response.userInfo.avatarUrl
                    }
                });
            }
            else
            {
                Ctrl.log("[GGameMainControl] get userInfo fail errMsg:" + response.errMsg);
                overFunc(new LoginResultData
                {
                    result = new ResultData
                    {
                        code = response.errCode,
                        message = response.errMsg
                    },
                    nativeUser = null
                });
            }

            wxBtn.Destroy();
        });
    }
}