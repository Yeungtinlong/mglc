using ShineEditor;
using ShineEngine;
using UnityEditor;

[InitializeOnLoad]
public class IAPSDKHandle : ASDKPlugin
{
    static IAPSDKHandle()
    {
        ChannelControl.registSDKPlugin<IAPSDKHandle>();
    }

    public override string sdkName => "IAP";

    public override void onGetPrivatePath(SList<string> pathArr)
    {
        base.onGetPrivatePath(pathArr);
        pathArr.add("Assets/IAPHelper");
        pathArr.add("Assets/IAPHelperEditor");
        pathArr.add("Assets/Scripts/plugin/iap");
    }
}