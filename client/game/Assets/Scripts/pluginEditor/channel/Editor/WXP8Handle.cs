using ShineEditor;
using ShineEngine;
using UnityEditor;

[InitializeOnLoad]
public class WXP8Handle : ASDKPlugin
{
    static WXP8Handle()
    {
        ChannelControl.registSDKPlugin<WXP8Handle>();
    }

    public override string sdkName => "wxp8";

    public override void onGetPrivatePath(SList<string> pathArr)
    {
        base.onGetPrivatePath(pathArr);
        pathArr.add("Assets/P8SDK_WX");
    }

    public override void onAddSDK()
    {
        base.onAddSDK();
    }

    public override void onRemoveSDK()
    {
        base.onRemoveSDK();
    }
    
    public override bool onPreBuildPlatform()
    {
        return false;
    }

    public override async void onAfterBuildPlatform()
    {
    }
}