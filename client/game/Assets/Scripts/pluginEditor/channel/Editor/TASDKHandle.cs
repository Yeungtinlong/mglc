using ShineEditor;
using ShineEngine;
using UnityEditor;

[InitializeOnLoad]
public class TASDKHandle : ASDKPlugin
{

    static TASDKHandle()
    {
        ChannelControl.registSDKPlugin<TASDKHandle>();
    }

    public override string sdkName => "taSDK";

    public override void onGetPrivatePath(SList<string> pathArr)
    {
        base.onGetPrivatePath(pathArr);
        pathArr.add("Assets/Editor/tasdk");
        pathArr.add("Assets/Plugins/Android/tasdk");
        pathArr.add("Assets/Scripts/plugin/tasdk");
        pathArr.add("Assets/Plugins/iOS/tasdk");
        pathArr.add("Assets/Plugins/PC/tasdk");
        pathArr.add("Assets/ThinkingAnalytics");
    }
}