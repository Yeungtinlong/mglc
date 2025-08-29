using ShineEditor;
using ShineEngine;
using UnityEditor;

[InitializeOnLoad]
public class FireBaseSDKHandle : ASDKPlugin
{
    static FireBaseSDKHandle()
    {
        ChannelControl.registSDKPlugin<FireBaseSDKHandle>(); 
    }

    public override string sdkName => "fireBase";

    public override void onGetPrivatePath(SList<string> pathArr)
    {
        base.onGetPrivatePath(pathArr);
        pathArr.add("Assets/google-services.json");
        pathArr.add("Assets/GoogleService-Info.plist");
        pathArr.add("Assets/Editor Default Resources");
        pathArr.add("Assets/Firebase"); 
        pathArr.add("Assets/FirebaseEditor"); 
        pathArr.add("Assets/Scripts/plugin/analytics/firebase");
        pathArr.add("Assets/Plugins/Android/FirebaseApp.androidlib");
        pathArr.add("Assets/Plugins/iOS/Firebase");
    }}