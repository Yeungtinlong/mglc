using ShineEngine;
using System;
#if !UNITY_EDITOR && SHINE_SDK_DYSDK
using StarkSDKSpace;
#endif
using UnityEngine;
#if !UNITY_EDITOR && (SHINE_SDK_WECHATMINI || SHINE_SDK_DNSDK)
using WeChatWASM;
#endif

/// <summary>
/// 主工程入口
/// </summary>
public class GMainApp : MainApp
{
    public GMainApp()
    {
        //配置logo对象
        MainLayer.prefab = Resources.Load<GameObject>("__shine/GMainLayer");
        //配置提示窗口对象
        MainDialog.prefab = Resources.Load<GameObject>("__shine/GMainDialog");
        //配置选择服务器窗口对象
        MainServerList.prefab = Resources.Load<GameObject>("__shine/GMainServerList");
    }

    /** 基础工厂控制 */
    protected override MainFactoryControl createFactoryControl()
    {
        return new GMainFactoryControl();
    }

    protected override void initSetting()
    {
        CommonSetting.useReporter = false;
#if !UNITY_EDITOR && (SHINE_SDK_WECHATMINI || SHINE_SDK_DNSDK)
        LocalSaveControl.localSave = new WXLocalSave();
        //手机查看错误日志
        CommonSetting.useReporter = false;
        WX.SetKeepScreenOn(new SetKeepScreenOnOption(){keepScreenOn = true});
        WX.OnShow((ret) =>
        {
            WX.SetKeepScreenOn(new SetKeepScreenOnOption(){keepScreenOn = true});
        });

#endif
        

#if UNITY_EDITOR
        ShineSetting.resourceKeepTime = 0;
        ShineSetting.resourceKeepCheckDelay = 1;
#else
        ShineSetting.resourceKeepTime = 10;
        ShineSetting.resourceKeepCheckDelay = 5;
#endif
        ShineSetting.needLog = true;
        ShineSetting.needLogSendServer = true;
        ShineSetting.needError = false;
        ShineSetting.openRealName = true;
        ShineSetting.openPrivacyProto = true;
        ShineSetting.isSingleGame = true;

        //editor加载source下资源，否则加载bundle资源
        ShineSetting.editorUseBundle = false;

        // DefaultLoader.isDebug = true;
        // VersionControl.isDebug = true;
        // AssetControl.isDebug = true;
        // CommonSetting.useReporter = true;
    }
}