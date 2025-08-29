using System;
using System.Collections.Generic;
using ShineEngine;
using UnityEngine.Scripting;

[Preserve]
public class DefaultLogin : ILoginSDK
{

    private bool _isLogin = false;

    private static Dictionary<string, string> queryDict = null;
    
    public void initSDK()
    {

    }

    public void login(int type,Action<LoginResultData> overFunc)
    {
        string curT = MainC.nativeSdk.getDeviceID();
        _isLogin = true;
        
        NativeUser nativeUser = new NativeUser();
        nativeUser.openID = "default_" + curT;
        nativeUser.name = "default_test_" + curT;
        nativeUser.avator = "";
        nativeUser.unionID = "default_" + curT;
        overFunc(new LoginResultData
        {
            result = new ResultData(),
            nativeUser = nativeUser
        });
        
        
    }

    public void isLogin(Action<bool> overFunc)
    {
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