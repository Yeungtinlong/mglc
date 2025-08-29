using ShineEditor;
using ShineEngine;
using UnityEditor;

[InitializeOnLoad]
public class MmySDKHandle : ASDKPlugin
{
    //摸摸鱼渠道需要32位的包
    private AndroidArchitecture srcArchitecture = PlayerSettings.Android.targetArchitectures;

    static MmySDKHandle()
    {
        ChannelControl.registSDKPlugin<MmySDKHandle>();
    }

    public override string sdkName => "mmy";

    public override void onGetPrivatePath(SList<string> pathArr)
    {
        base.onGetPrivatePath(pathArr);
        pathArr.add("Assets/Scripts/plugin/ad/mmy");
        pathArr.add("Assets/VGameSDK");
        pathArr.add("Assets/VGameSDKEditor");
        
        pathArr.add("Assets/Plugins/Android/AndroidManifest.xml");
        pathArr.add("Assets/Plugins/Android/launcherTemplate.gradle");
        pathArr.add("Assets/Plugins/Android/mainTemplate.gradle");
        pathArr.add("Assets/Plugins/Android/res");
    }

    public override void onAddSDK()
    {
        base.onAddSDK();
        srcArchitecture = PlayerSettings.Android.targetArchitectures;
        PlayerSettings.Android.targetArchitectures = AndroidArchitecture.ARMv7;
        MSCControl.addRef("System.IO.Compression.FileSystem.dll");
        MSCControl.addRef("System.IO.Compression.ZipFile.dll");
    }

    public override void onRemoveSDK()
    {
        base.onRemoveSDK();
        PlayerSettings.Android.targetArchitectures = srcArchitecture;
        MSCControl.removeRef("System.IO.Compression.FileSystem.dll");
        MSCControl.removeRef("System.IO.Compression.ZipFile.dll");
    }
}