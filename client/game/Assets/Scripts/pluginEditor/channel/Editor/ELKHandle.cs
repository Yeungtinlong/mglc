using System.IO;
using System.Threading.Tasks;
using ShineEditor;
using ShineEngine;
using UnityEditor;
using UnityEngine;

[InitializeOnLoad]
public class ELKHandle : ASDKPlugin
{

    static ELKHandle()
    {
        ChannelControl.registSDKPlugin<ELKHandle>();
    }

    public override string sdkName => "elkSDK";

    public override void onGetPrivatePath(SList<string> pathArr)
    {
        base.onGetPrivatePath(pathArr);
        pathArr.add("Assets/Scripts/plugin/elkSDK");
    }

}