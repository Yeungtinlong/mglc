using System;
using ShineEngine;
using UnityEngine;
using UnityEngine.Scripting;

public class GGameApp : GameApp
{
    [RequiredMember]
    public static void main()
    {
        Ctrl.log("G层启动...");
        try
        {
            new GGameApp().start();
        }
        catch (Exception e)
        {
            Ctrl.errorLog("G层启动失败：" + e.Message + "\n" + e.StackTrace);
        }
    }

    /** 配置表加载 */
    public static void mainForEditor()
    {
        new GGameApp().startForEditor();
    }

    protected override GameFactoryControl createGameFactoryControl()
    {
        return new GGameFactoryControl();
    }

    protected override void initSetting()
    {
        base.initSetting();
        
#if UNITY_EDITOR
        GameServer.appid = MainC.save.getString("_gameserver_appid");
        GameServer.loginUrl = MainC.save.getString("_gameserver_url");
        GameServer.serverPort = MainC.save.getInt("_gameserver_port");
#endif

#if !UNITY_EDITOR && (SHINE_SDK_WECHATMINI || SHINE_SDK_DNSDK)
        Application.targetFrameRate = 30;
        WeChatWASM.WX.SetPreferredFramesPerSecond(Application.targetFrameRate); 
#else
        Application.targetFrameRate = 30;
#endif

        //开启推送
#if UNITY_IOS
        CommonSetting.openPushNotification = false;
#else
		CommonSetting.openPushNotification = false;
#endif
    }
}