using ShineEditor;
using ShineEngine;
using UnityEditor;

[InitializeOnLoad]
public class HtmlSDKHandle : ASDKPlugin
{
    static HtmlSDKHandle()
    {
        ChannelControl.registSDKPlugin<HtmlSDKHandle>();
    }

    public override string sdkName => "html";

    public override void onGetPrivatePath(SList<string> pathArr)
    {
        base.onGetPrivatePath(pathArr);
        pathArr.add("Assets/Scripts/plugin/html");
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