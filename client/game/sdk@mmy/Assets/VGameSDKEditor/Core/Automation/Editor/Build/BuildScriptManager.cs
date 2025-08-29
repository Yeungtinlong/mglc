#if UNITY_EDITOR
using System;
using System.Diagnostics;
using System.IO;
using System.Text;
using Debug = UnityEngine.Debug;

namespace ByteDance.Union
{
    public static class BuildScriptManager
    {
        // Android构建脚本路径
        private static string AndroidBuildScriptPath = Path.Combine(
            Environment.CurrentDirectory,
            Path.Combine(VPackageManager.AutomationPluginsRelativePath, "Editor/Build/Editor_Android/export_apk.sh"));

        // iOS构建脚本路径
        private static string iOSBuildScriptPath = Path.Combine(
            Environment.CurrentDirectory,
            Path.Combine(VPackageManager.AutomationPluginsRelativePath, "Editor/Build/Editor_iOS/export_ipa.sh"));

        // unity加载完成后，修改构建脚本中的内容
        public static void UpdateBuildScriptContent()
        {
            UpdatePlatformScript(AndroidBuildScriptPath, true);
            UpdatePlatformScript(iOSBuildScriptPath);
        }

        // 修改构建脚本中Unity路径.
        private static void UpdatePlatformScript(string filePath, bool isAndroid = false)
        {
            try
            {
                if (!File.Exists(filePath))
                {
                    // ignore，文件不存在直接返回.
                    return;
                }

                var readAllLines = File.ReadAllLines(filePath);

                var isUpdate = false;
                for (var i = 0; i < readAllLines.Length; i++)
                {
                    var lineText = readAllLines[i];
                    // 1. 动态修改构建脚本中当前unity开发工具路径
                    var processModule = Process.GetCurrentProcess().MainModule;
                    if (processModule != null)
                    {
                        var newIdeText = "UNITY_PATH=" + processModule.FileName;

                        if (lineText.Contains("UNITY_PATH=") && lineText != newIdeText)
                        {
                            readAllLines[i] = newIdeText;
                            isUpdate = true;
                        }
                    }

                    // 动态修改构建脚本中相对路径
                    var newSdkRelativePath =
                        "CurrentScriptRelativePath=" + VPackageManager.AutomationPluginsRelativePath +
                        (isAndroid ? "/Editor/Build/Editor_Android" : "/Editor/Build/Editor_iOS");

                    if (lineText.Contains("CurrentScriptRelativePath=") && lineText != newSdkRelativePath)
                    {
                        readAllLines[i] = newSdkRelativePath;
                        isUpdate = true;
                    }
                }

                if (isUpdate)
                {
                    File.WriteAllLines(filePath, readAllLines, Encoding.UTF8);
                }
            }
            catch (Exception e)
            {
                Debug.LogError(e);
            }
        }

        /// <summary>
        /// 修改文件脚本
        /// </summary>
        /// <param name="filePath">文件路径.</param>
        /// <param name="key">文件中的key.</param>
        /// <param name="value">文件中的value.</param>
        /// <param name="onlyUpdateFirstKey">仅仅修改找到的第一个key.</param>
        public static void UpdateFileScript(string filePath, string key, string value, bool onlyUpdateFirstKey)
        {
            try
            {
                if (!File.Exists(filePath))
                {
                    // ignore，文件不存在直接返回.
                    return;
                }

                var readAllLines = File.ReadAllLines(filePath);

                var isUpdate = false;
                for (var i = 0; i < readAllLines.Length; i++)
                {
                    var lineText = readAllLines[i];

                    if (lineText.Contains(key))
                    {
                        if (lineText != value)
                        {
                            readAllLines[i] = value;
                            isUpdate = true;
                        }

                        if (onlyUpdateFirstKey)
                        {
                            break;
                        }
                    }
                }

                if (isUpdate)
                {
                    File.WriteAllLines(filePath, readAllLines, Encoding.UTF8);
                }
            }
            catch (Exception e)
            {
                Debug.LogError(e);
            }
        }
    }
}
#endif