using ShineEditor;
using ShineEngine;
using UnityEditor;

[InitializeOnLoad]
public class IronSourceSDKHandle : ASDKPlugin
{
    static IronSourceSDKHandle()
    {
        ChannelControl.registSDKPlugin<IronSourceSDKHandle>();
    }

    public override string sdkName => "ironSource";

    public override void onGetPrivatePath(SList<string> pathArr)
    {
        base.onGetPrivatePath(pathArr);
        pathArr.add("Assets/IronSource");
        pathArr.add("Assets/IronSourceEditor");
        pathArr.add("Assets/Scripts/plugin/ad/ironSource");
        pathArr.add("Assets/Plugins/Android/ironSource");
    }}