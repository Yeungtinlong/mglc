using ShineEditor;
using ShineEngine;
using UnityEditor;

[InitializeOnLoad]
public class AppsFlyerSDKHandle : ASDKPlugin
{
    static AppsFlyerSDKHandle()
    {
        ChannelControl.registSDKPlugin<AppsFlyerSDKHandle>();
    }

    public override string sdkName => "appsFlyer";

    public override void onGetPrivatePath(SList<string> pathArr)
    {
        base.onGetPrivatePath(pathArr);
        pathArr.add("Assets/AppsFlyer");
        pathArr.add("Assets/AppsFlyerEditor");
        pathArr.add("Assets/Scripts/plugin/analytics/appsFlyer");
    }
}