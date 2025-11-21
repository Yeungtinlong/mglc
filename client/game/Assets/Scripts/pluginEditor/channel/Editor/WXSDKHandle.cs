using ShineEditor;
using ShineEngine;
using UnityEditor;

[InitializeOnLoad]
public class WXSDKHandle : ASDKPlugin
{
    static WXSDKHandle()
    {
        ChannelControl.registSDKPlugin<WXSDKHandle>();
    }

    public override string sdkName => "wechatmini";

    public override void onGetPrivatePath(SList<string> pathArr)
    {
        base.onGetPrivatePath(pathArr);
        pathArr.add("Assets/WX-WASM-SDK-V2");
        pathArr.add("Assets/Scripts/plugin/wx");
    }

    public override void onAddSDK()
    {
        base.onAddSDK();
        FileUtil.DeleteFileOrDirectory(FileUtils.fixAndFullPath("Assets/HybridCLRData"));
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