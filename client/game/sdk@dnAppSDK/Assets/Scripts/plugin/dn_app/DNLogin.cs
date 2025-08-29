using System;
using System.Collections.Generic;
using LitJson;
using ShineEngine;
using UnityEngine;
using UnityEngine.Scripting;
using Wb;

[Preserve]
public class DNLogin : ILoginSDK
{
    /// <summary>
    /// 是否使用debug
    /// </summary>
    private static bool isDebug = true;

    private bool _isLogin = false;

    private NativeUser _nativeUser = null;

    private static Dictionary<string, string> queryDict = null;

    private LoginType loginType = LoginType.TYPE_WX; //微信登录

    public void initSDK()
    {
        loginType = Wb.SocialManager.Instance.GetLoginType();
        if (isDebug)
        {
            Debug.Log("[DNLogin] 登录类型 loginType : " + loginType);
        }
    }


    public void login(int type, Action<LoginResultData> overFunc)
    {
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

        if (type != 0)
        {
            loginType = (LoginType)type;
        }
        Debug.Log("[DNLogin] 执行登录 loginType:" + loginType);
        Wb.SocialManager.Instance.Login(loginType, (result) =>
        {
            if (isDebug)
            {
                Debug.Log("[DNLogin] 登录回调 loginType:" + loginType + "  result:" + result);
            }

            if (result)
            {
                // 登录成功
                _isLogin = true;
                getUserInfo(nativeUser =>
                {
                    if (nativeUser != null)
                    {
                        if (loginType == LoginType.TYPE_Common)
                        {
                            nativeUser.openID = MainC.nativeSdk.getDeviceID();
                            nativeUser.unionID = MainC.nativeSdk.getDeviceID();
                        }

                        overFunc(new LoginResultData
                        {
                            result = new ResultData(),
                            nativeUser = nativeUser
                        });
                    }
                    else
                    {
                        errCall(-1, "用户信息获取失败");
                    }
                });
            }
            else
            {
                // 登录失败
                _isLogin = false;
                errCall(-1, "登录失败");
            }
        });
    }

    public void getUserInfo(int x, int y, int width, int height, Action<LoginResultData> overFunc)
    {
        getUserInfo(nativeUser =>
        {
            if (nativeUser != null)
            {
                overFunc(new LoginResultData
                {
                    result = new ResultData(),
                    nativeUser = nativeUser
                });
            }
            else
            {
                overFunc(new LoginResultData
                {
                    result = new ResultData() { code = -1, message = "用户信息获取失败" },
                    nativeUser = null
                });
            }
        });
    }

    private void getUserInfo(Action<NativeUser> overFunc)
    {
#if UNITY_EDITOR
        string curT = MainC.nativeSdk.getDeviceID();
        _nativeUser = new NativeUser();
        _nativeUser.openID = "dn_" + curT;
        _nativeUser.name = "dn_test_" + curT;
        _nativeUser.avator = "";
        _nativeUser.unionID = "dn_" + curT;
        overFunc(_nativeUser);
        return;
#endif

        if (_nativeUser != null)
        {
            overFunc(_nativeUser);
            return;
        }

        Wb.SocialManager.Instance.GetUserInfo(loginType, (result, info) =>
        {
            if (result)
            {
                Debug.Log("[DNLogin] get openId success openId: " + info.GetOpenId());
                NativeUser nativeUser = new NativeUser();
                nativeUser.name = info.GetNickName();
                nativeUser.avator = info.GetHeadImgUrl();
                nativeUser.openID = info.GetOpenId();
                nativeUser.unionID = info.GetUnionId();
                nativeUser.accessToken = info.GetAccessToken();

                // 微信登录时，unionID为空，使用openID代替
                if (loginType != LoginType.TYPE_WX)
                {
                    nativeUser.unionID = info.GetOpenId();
                }

                _nativeUser = nativeUser;
                overFunc(nativeUser);
            }
            else
            {
                // 获取用户信息失败
                Debug.Log("获取用户信息失败 msg = " + info.ToString());
                overFunc(null);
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
}