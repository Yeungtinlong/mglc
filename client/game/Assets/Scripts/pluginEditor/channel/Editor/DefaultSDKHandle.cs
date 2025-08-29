using System.IO;
using System.Threading.Tasks;
using ShineEditor;
using ShineEngine;
using UnityEditor;
using UnityEngine;

[InitializeOnLoad]
public class DefaultSDKHandle : ASDKPlugin
{

    static DefaultSDKHandle()
    {
        ChannelControl.registSDKPlugin<DefaultSDKHandle>();
    }

    public override string sdkName => "defaultSDK";

    public override void onGetPrivatePath(SList<string> pathArr)
    {
        base.onGetPrivatePath(pathArr);
        pathArr.add("Assets/Scripts/plugin/defaultSdk");
    }

}