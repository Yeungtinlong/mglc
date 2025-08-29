using ShineEditor;
using ShineEngine;
using UnityEditor;

[InitializeOnLoad]
public class DYSDKHandle : ASDKPlugin
{

    static DYSDKHandle()
    {
        ChannelControl.registSDKPlugin<DYSDKHandle>();
    }

    public override string sdkName => "DySDK";

    public override void onGetPrivatePath(SList<string> pathArr)
    {
        base.onGetPrivatePath(pathArr);
        pathArr.add("Assets/Plugins/ByteGame");
        pathArr.add("Assets/Scripts/plugin/dysdk");
        pathArr.add("Assets/Scripts/plugin/dn_dy");
        pathArr.add("Assets/Wb");

    }

    public override bool onPreBuildPlatform()
    {
        return false;
    }

    public override void onAddSDK()
    {
        base.onAddSDK();
        MSCControl.addDef("DY_MINI_GAME");
    }

    public override void onRemoveSDK()
    {
        base.onRemoveSDK();
        MSCControl.removeDef("DY_MINI_GAME");
    }
}