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
public class DNSDKHandle : ASDKPlugin
{

    static DNSDKHandle()
    {
        ChannelControl.registSDKPlugin<DNSDKHandle>();
    }

    public override string sdkName => "dnSDK";

    public override void onGetPrivatePath(SList<string> pathArr)
    {
        base.onGetPrivatePath(pathArr);
        pathArr.add("Assets/WX-WASM-SDK-V2");
        pathArr.add("Assets/StreamingAssets/bin/version.txt");
        pathArr.add("Assets/Wb");
        pathArr.add("Assets/Scripts/plugin/dn_wx");
    }

    public override void onAddSDK()
    {
        base.onAddSDK();
        FileUtil.DeleteFileOrDirectory(FileUtils.fixAndFullPath("Assets/HybridCLRData"));
    }

    public override bool onPreCreateAssets()
    {
        FileUtils.copyFile("Assets/Wb/bin/version.txt", "Assets/StreamingAssets/bin/version.txt");
        Ctrl.log("[DNSDK] 处理文件：Assets/StreamingAssets/bin/version.txt");
        return true;
    }

#if SHINE_SDK_DNSDK
    public override bool onPreBuildPlatform()
    {
        WXConvertCore.config.ProjectConf.MemorySize = 768;
        WXConvertCore.config.ProjectConf.CDN = FileUtils.fixPath(Path.Combine(LocalSetting.config.cdnURL,
            LocalSetting.config.serverAppId, LocalSetting.config.channel));
        WXConvertCore.config.ProjectConf.DST =
            FileUtils.fixAndFullPath(Application.dataPath + "../../../release/" + LocalSetting.config.channel);
        WXConvertCore.DoExport(true);
        return false;
    }

    public override async void onAfterBuildPlatform()
    {
        await _syncCDN(Path.Combine(WXConvertCore.config.ProjectConf.DST, WXConvertCore.webglDir,
            WXConvertCore.dataMd5 + ".webgl.data.unityweb.bin.txt"));
        await _syncCDN(Path.Combine(WXConvertCore.config.ProjectConf.DST, WXConvertCore.webglDir + "/StreamingAssets"));
        FileUtils.deleteFile("Assets/StreamingAssets/bin/version.txt");

    }

    private async Task _syncCDN(string path)
    {
        try
        {
            SList<string> files = new SList<string>();
            if (Directory.Exists(path))
            {
                files = FileUtils.getDeepFileListForIgnore(path, ShineGlobal.ignore);
            }
            else if (File.Exists(path))
            {
                files.add(path);
            }

            int count = 0;
            await files.asyncForEach((async (string cdnPath) =>
            {
                cdnPath = FileUtils.fixPath(cdnPath);
                string targetPath = cdnPath.Replace(WXConvertCore.config.ProjectConf.DST + "/" + WXConvertCore.webglDir + "/", "");
                EditorUtility.DisplayProgressBar("upload to cdn...", "upload -> " + targetPath,
                    count * 1.0f / files.Count);
                await Task.Delay(1);

                ALiOssHelper.putObject(cdnPath,
                    FileUtils.fixPath(Path.Combine(LocalSetting.config.serverAppId, LocalSetting.config.channel,
                        targetPath)),
                    ((isSucess, errMsg) =>
                    {
                        if (isSucess)
                        {
                            count++;
                            Ctrl.log("[上传成功] -> " + targetPath);
                        }
                        else
                        {
                            Ctrl.log("[上传失败] -> " + errMsg + "  " + targetPath);
                        }
                    }));
            }));
        }
        finally
        {
            EditorUtility.ClearProgressBar();
        }
    }
#endif
}