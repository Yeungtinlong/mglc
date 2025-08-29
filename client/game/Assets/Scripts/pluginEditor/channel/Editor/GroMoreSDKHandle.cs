using ShineEditor;
using ShineEngine;
using UnityEditor;

[InitializeOnLoad]
public class GroMoreSDKHandle : ASDKPlugin
{
    static GroMoreSDKHandle()
    {
        ChannelControl.registSDKPlugin<GroMoreSDKHandle>();
    }

    public override string sdkName => "groMore";

    public override void onGetPrivatePath(SList<string> pathArr)
    {
        base.onGetPrivatePath(pathArr);
        pathArr.add("Assets/Plugins/Android/AndroidManifest.xml");
        pathArr.add("Assets/Plugins/Android/baseProjectTemplate.gradle");
        pathArr.add("Assets/Plugins/Android/launcherTemplate.gradle");
        pathArr.add("Assets/Plugins/Android/mainTemplate.gradle");
        pathArr.add("Assets/Plugins/Android/proguard-user.txt");
        pathArr.add("Assets/Plugins/Android/res");
        
        pathArr.add("Assets/MSDK");
        pathArr.add("Assets/MSDKEditor");
        
        pathArr.add("Assets/Scripts/plugin/ad/groMore");


    }
}