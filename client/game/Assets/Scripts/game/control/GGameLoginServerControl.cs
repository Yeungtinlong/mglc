using System;
using ShineEngine;
using ShineEngine.LitJson;
#if !UNITY_EDITOR && DY_MINI_GAME
using StarkSDKSpace;
#endif
using UnityEngine;
#if !UNITY_EDITOR && (SHINE_SDK_WECHATMINI || SHINE_SDK_DNSDK)
using WeChatWASM;
#endif

public class GGameLoginServerControl : GameLoginServerControl
{
    public override void login<T>(string account, string pow, string openid, string query, Action complateFunc,
        Action<string> errorFunc)
    {
        GameC.server.close();
        var appid = LocalSetting.config.serverAppId;
        var envVersion = "trial";
        if (MainC.Main.isSelectServer())
        {
            string gameserverName = PlayerPrefs.GetString("_gameserver_name", "");
            envVersion = gameserverName.IndexOf("正式服") > -1 ? "release" : "develop";
            appid = GameServer.appid;
        }
        else
        {
            envVersion = MainC.nativeSdk.getVersionType();
            Ctrl.log("[GGameLoginServerControl] SDK提供环境 envVersion:" + envVersion);
        }

        if (envVersion != "release")
        {
            Debug.LogWarning("[GGameLogincServerControl] 登录请求数据：appid:" + appid +
                             " GameServer.loginUrl:" + GameServer.loginUrl +
                             " account:" + account +  
                             " pow:" + pow+  
                             " openid:" + openid+  
                             " query:" + query+  
                             " envVersion:" + envVersion);
        }
        
        CLGameLoginServerRequest.requestLogin<T>(appid, GameServer.loginUrl, account, pow, openid, query,
            envVersion, (data =>
            {
                Debug.LogWarning("Login Server Response Success!");
                _config = data;

                complateFunc();
            }), errorFunc);
    }
}