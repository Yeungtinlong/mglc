using ShineEditor;
using ShineEngine;
using UnityEditor;

[InitializeOnLoad]
public class TapTapSDKHandle : ASDKPlugin
{
    
    //摸摸鱼渠道需要32位的包
    private AndroidArchitecture srcArchitecture = PlayerSettings.Android.targetArchitectures;
    
    static TapTapSDKHandle()
    {
        ChannelControl.registSDKPlugin<TapTapSDKHandle>();
    }

    public override string sdkName => "taptap";

    public override void onGetPrivatePath(SList<string> pathArr)
    {
        base.onGetPrivatePath(pathArr);
        pathArr.add("Assets/TapTap");
        pathArr.add("Assets/TapTapEditor");
        pathArr.add("Assets/Scripts/plugin/taptap");
    }

    public override void onAddSDK()
    {
        base.onAddSDK();
        srcArchitecture = PlayerSettings.Android.targetArchitectures;
        PlayerSettings.Android.targetArchitectures = AndroidArchitecture.ARM64;
    }
    
    public override void onRemoveSDK()
    {
        base.onRemoveSDK();
        PlayerSettings.Android.targetArchitectures = srcArchitecture;
    }
}