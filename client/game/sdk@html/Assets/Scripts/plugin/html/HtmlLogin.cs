using System;
using ShineEngine;
using UnityEngine.Scripting;
using Newtonsoft.Json;
using System.Collections.Generic;

[Preserve]
public class HtmlLogin : ILoginSDK
{
	
    public void initSDK()
    {
        
    }

    public void login(int type, Action<LoginResultData> overFunc)
    {
        login(overFunc);
    }

    public void login(Action<LoginResultData> overFunc)
    {
        int curT = TimeUtils.getLocalTimeSeconds();
        overFunc(new LoginResultData()
        {
            result = new ResultData(),
            nativeUser = new NativeUser()
            {
                openID = "wx_" + curT,
                unionID = "wx_" + curT,
                name = "wx_test_" + curT,
                avator = ""
            }
        });
    }

    public void isLogin(Action<bool> overFunc)
    {
        overFunc(false);
    }

    public void logOut(Action<ResultData> overFunc)
    {
        overFunc(new ResultData());
    }


    public void getUserInfo(int x, int y, int width, int height, Action<LoginResultData> overFunc)
    {
        
    }
}