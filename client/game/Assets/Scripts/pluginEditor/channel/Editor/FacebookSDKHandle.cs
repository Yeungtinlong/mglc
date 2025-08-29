using ShineEditor;
using ShineEngine;
using UnityEditor;

[InitializeOnLoad]
public class FacebookSDKHandle : ASDKPlugin
{
    static FacebookSDKHandle()
    {
        ChannelControl.registSDKPlugin<FacebookSDKHandle>();
    }

    public override string sdkName => "facebook";

    public override void onGetPrivatePath(SList<string> pathArr)
    {
        base.onGetPrivatePath(pathArr);
        pathArr.add("Assets/FacebookSDK");
        pathArr.add("Assets/FacebookSDKEditor");
        pathArr.add("Assets/Scripts/plugin/login/facebook");
        pathArr.add("Assets/Plugins/Android/AndroidManifest.xml");
    }
}