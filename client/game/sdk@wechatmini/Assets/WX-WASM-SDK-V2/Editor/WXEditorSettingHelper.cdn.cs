using UnityEngine;
using UnityEditor;
using System.Collections.Generic;
using System.IO;
using System.Text;
using System;
using System.Text.RegularExpressions;
using System.Threading.Tasks;
using UnityEngine.Rendering;
using LitJson;
using ShineEditor;
using ShineEngine;

namespace WeChatWASM
{
    /// <summary>
    /// 脚本调用的话可修改 Assets/WX-WASM-SDK/Editor/MiniGameConfig.asset配置，然后调用WXEditorWindow 的 DoExport方法导出小游戏
    /// </summary>
    public partial class WXSettingsHelper
    {
        // private WXEditorScriptObject config;
        private void initConfig()
        {
            
            WXConvertCore.config.ProjectConf.CDN = FileUtils.fixPath(Path.Combine(LocalSetting.config.cdnURL, LocalSetting.config.serverAppId,LocalSetting.config.channel));
            WXConvertCore.config.ProjectConf.DST = FileUtils.fixAndFullPath(Application.dataPath + "../../../release/" + LocalSetting.config.channel);
            string identifier = WXConvertCore.config.ProjectConf.bundlePathIdentifier;
            if (identifier.IndexOf(LocalSetting.config.serverAppId + "/" + LocalSetting.config.channel) == -1) 
            {
                if (identifier[identifier.Length - 1] != ';')
                {
                    identifier += ";";
                }
                identifier += LocalSetting.config.serverAppId + "/" +
                           LocalSetting.config.channel + ";";
                WXConvertCore.config.ProjectConf.bundlePathIdentifier = identifier;
            }

        }
        
        private void preDoExport(Action over)
        {
            AssetsDataCreator assetsDataCreator = new AssetsDataCreator();
            assetsDataCreator.createBundleData();
            if (EditorUtility.DisplayDialog("提示", "生成 excel,bundle,dll 全部资源，是否上传？", "确认", "取消"))
            {
                VersionDataCreator versionDataCreator = new VersionDataCreator();
                string gameVersion = LocalSetting.config.gameVersion;
                versionDataCreator.createVersionData(gameVersion, (async (versionInfo) =>
                {
                    await Task.Delay(1000);
                    await EditorVersionControl.syncCDNVersionFile();
                    AssetDatabase.Refresh();
                    Ctrl.log("[版本] 版本文件生成：" + versionInfo);
                    over();
                    await syncCDN();
                }));
            }
            
        }

        public async Task syncCDN()
        {
            await _syncCDN(Path.Combine(WXConvertCore.config.ProjectConf.DST, WXConvertCore.webglDir, WXConvertCore.dataMd5 + ".webgl.data.unityweb.bin.txt"));
            await _syncCDN(Path.Combine(WXConvertCore.config.ProjectConf.DST, WXConvertCore.webglDir + "/StreamingAssets"));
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
                else if(File.Exists(path))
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
                    
                    ALiOssHelper.putObject(cdnPath, FileUtils.fixPath(Path.Combine(LocalSetting.config.serverAppId,LocalSetting.config.channel, targetPath)),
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
    }
}
