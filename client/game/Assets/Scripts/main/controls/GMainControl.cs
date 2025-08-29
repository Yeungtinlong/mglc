using System;
using ShineEngine;
#if !UNITY_EDITOR && SHINE_SDK_DYSDK
using StarkSDKSpace;
#endif
using UnityEngine;

public class GMainControl : MainControl
{
    protected override void stepShowLogo()
    {
#if !UNITY_EDITOR && (SHINE_SDK_WECHATMINI || SHINE_SDK_DNSDK)
        MainLayer.showLoading();
        _stepTool.completeStep(ShowLogo);
#else
        base.stepShowLogo();
#endif
    }

    public override bool isSelectServer()
    {
        if (ShineSetting.isSingleGame)
        {
            return false;
        }
        
#if UNITY_EDITOR
        return true;
#endif
        return LocalSetting.channel == "mac" || LocalSetting.channel == "android" || LocalSetting.channel == "ios";
    }

    /** 加载设置 */
    protected override void stepSelectServer()
    {
        if (MainC.Main.isSelectServer())
        {
            // list 索引位置与 listName 一一对应
            string[] list = new[]
            {
                "boxhero2|https://tinylogin.youwanshe.cn/test|8828",
                "boxhero2|http://123.207.71.98:8826|8818|8861",
                "boxhero2|https://tinylogin.youwanshe.cn/app",
                "boxhero2|https://tinylogin.youwanshe.cn/app",
                "boxhero2|http://123.207.71.98:8826|8778|8866",
                "boxhero2|https://tinylogin.youwanshe.cn/test|8181|8183",
                "boxhero2|http://123.207.71.98:8826|8788|8861",
                "boxhero2|http://123.207.71.98:8826|8828|8861",
            };

            // list 索引位置与 listName 一一对应
            string[] listName = new[]
            {
                "公共测试服",
                "张通测试服",
                "正式服",
                "预览服",
                "小明测试服",
                "wpl测试服",
                "星晖的测试服",
                "公共测试服2",
            };

            int defaultValue = PlayerPrefs.GetInt("_gameserver_defaultvalue", 0);
            GMainServerList.show(listName, (value =>
            {
                PlayerPrefs.SetInt("_gameserver_defaultvalue", value);
                PlayerPrefs.SetString("_gameserver_name", listName[value]);
                string[] url = list[value].Split("|");
                PlayerPrefs.SetString("_gameserver_appid", url[0]);
                PlayerPrefs.SetString("_gameserver_url", url[1]);

                if (url.Length > 2)
                {
                    PlayerPrefs.SetInt("_gameserver_port", int.Parse(url[2]));
                }

                if (url.Length >= 4)
                {
                    PlayerPrefs.SetInt("_gameserver_http_port", int.Parse(url[3]));
                }

                _stepTool.completeStep(SelectServer);
            }), defaultValue);
        }
        else
        {
            _stepTool.completeStep(SelectServer);
        }
    }

    protected override SList<string> getAOTMetaAssemblyNames()
    {
        return new SList<string>()
        {
#if SHINE_SDK_DNSDK
            "C5.dll",
            "Newtonsoft.Json.dll",
            "System.Core.dll",
            "UnityEngine.CoreModule.dll",
            "mscorlib.dll",
            "sdk-dn.dll",
            "shine-framework.dll",
            "spine-csharp.dll",
#elif SHINE_SDK_DYSDK
            "C5.dll",
            "Newtonsoft.Json.dll",
            "System.Core.dll",
            "UnityEngine.CoreModule.dll",
            "dn_runtime.dll",
            "mscorlib.dll",
            "shine-framework.dll",
            "spine-csharp.dll",
#else
            "C5.dll",
            "Newtonsoft.Json.dll",
            "System.Core.dll",
            "UnityEngine.CoreModule.dll",
            "mscorlib.dll",
            "shine-framework.dll",
            "spine-csharp.dll",
#endif
        };
    }

    protected override SList<string> getHotfixAssemblyNames()
    {
        return new SList<string>()
        {
            "shine-data.dll",
            "shine-battle.dll",
            "shine-system.dll",
            "shine-game.dll",
        };
    }

    protected override void onAssetsVersion(VersionInfoData packageVersion, VersionInfoData localVersion,
        VersionInfoData remoteVersion,
        Action over)
    {
        if (VersionControl.isDebug)
        {
            base.onAssetsVersion(packageVersion, localVersion, remoteVersion, over);
        }
        else
        {
            over();
        }
    }
}