using System.IO;
using System.Threading.Tasks;
using ShineEditor;
using ShineEngine;
using UnityEditor;
using UnityEngine;

#if SHINE_SDK_DNSDK
using WeChatWASM;
#endif
[InitializeOnLoad]
public class DNAPPSDKHandle : ASDKPlugin
{

    static DNAPPSDKHandle()
    {
        ChannelControl.registSDKPlugin<DNAPPSDKHandle>();
    }

    public override string sdkName => "dnAppSDK";

    public override void onGetPrivatePath(SList<string> pathArr)
    {
        base.onGetPrivatePath(pathArr);
        pathArr.add("Assets/StreamingAssets/bin/version.txt");
        pathArr.add("Assets/StreamingAssets/badword.txt");
        pathArr.add("Assets/StreamingAssets/dp.txt");
        pathArr.add("Assets/StreamingAssets/GameConfig.xml");
        pathArr.add("Assets/StreamingAssets/st.txt");
        pathArr.add("Assets/Wb");
        pathArr.add("Assets/Scripts/plugin/dn_app");
    }

}