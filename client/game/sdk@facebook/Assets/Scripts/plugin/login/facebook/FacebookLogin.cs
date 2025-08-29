using System;
using System.Collections.Generic;
using Facebook.Unity;
using LitJson;
using ShineEngine;

public class FacebookLogin : ILoginSDK
{
    public void initSDK()
    {
        
        FB.Init();
        FB.Init(() =>
        {
            Ctrl.log(FB.IsInitialized ? "FB: 初始化成功" : "FB: 初始化失败");
        });
    }

    public void login(Action<LoginResultData> overFunc)
    {
        LoginResultData loginResultData = new LoginResultData();
        loginResultData.result.code = -1;


        var _login = new Action(() =>
        {
            FB.LogInWithReadPermissions(null, result =>
            {
                Ctrl.log(FB.IsLoggedIn ? "FB: 登录成功" : "FB: 登录失败");
                loginResultData.result.code = FB.IsLoggedIn ? ResultData.OK : -1;
                if (FB.IsLoggedIn)
                {
                    FB.API("me?fields=id,name,picture", HttpMethod.GET, (result) => {
                        try
                        {
                            loginResultData.nativeUser = new NativeUser();
                            loginResultData.nativeUser.openID = "fb_" + result.ResultDictionary["id"].ToString();
                            loginResultData.nativeUser.name = result.ResultDictionary["name"].ToString();
                            var pictureDict = result.ResultDictionary["picture"] as Dictionary<string,object>;
                            var pictureDataDict = pictureDict["data"] as Dictionary<string,object>;
                            loginResultData.nativeUser.avator = pictureDataDict["url"].ToString();
                            overFunc?.Invoke(loginResultData);
                        }
                        catch (Exception e)
                        {
                            loginResultData.result.code = -1;
                            loginResultData.nativeUser = null;
                            overFunc?.Invoke(loginResultData);
                        }
                        
                    });
                }
                else
                {
                    overFunc?.Invoke(loginResultData);
                }
            });
        });
        
        if (FB.IsInitialized)
        {
            _login();
        }
        else
        {
            FB.Init(() =>
            {
                _login();
            });
        }
    }
    
    public void isLogin(Action<bool> overFunc)
    {
        overFunc?.Invoke(FB.IsLoggedIn);
    }

    public void logOut(Action<ResultData> overFunc)
    {
        FB.LogOut();
        Ctrl.log(FB.IsLoggedIn ? "FB: 退出失败" : "FB: 退出成功");
        overFunc?.Invoke(new ResultData() {code = FB.IsLoggedIn ? -1 : ResultData.OK});
    }
}