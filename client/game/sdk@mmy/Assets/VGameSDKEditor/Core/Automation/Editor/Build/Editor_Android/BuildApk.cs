#if UNITY_EDITOR
using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Threading;
using UnityEditor;
using UnityEditor.Build.Reporting;
using UnityEngine;
using Debug = UnityEngine.Debug;

// 此处的命名空间也要写在shell脚本中！！！，否则找不到此class
namespace ByteDance.Union
{
    public static class BuildApk
    {
        // 项目根目录，assets上一级目录
        private static string ProjectRootDir = Environment.CurrentDirectory;

        // 项目构建目录
        private static string ProjectBuildDir = Path.Combine(ProjectRootDir, "BuildProductDir");

        // apk目录
        private static string ApkPath =
            Path.Combine(ProjectBuildDir, "Android/Products/" + Application.productName + ".apk");

        [MenuItem(VMenuName.BUILD_DEBUG_APK)]
        public static void BuildDebug()
        {
            Build(true);
        }

        [MenuItem(VMenuName.BUILD_RELEASE_APK)]
        public static void BuildRelease()
        {
            Build();
        }

        private static void Build(bool isDebug = false)
        {
            ApkPath =
                Path.Combine(ProjectBuildDir, "Android/Products/"
                                              + Application.productName
                                              + (isDebug ? "_DEBUG" : "_RELEASE")
                                              + ".apk");
            var buildPlayerOptions = default(BuildPlayerOptions);
            buildPlayerOptions.scenes = GetBuildScenes();
            buildPlayerOptions.target = BuildTarget.Android;
            buildPlayerOptions.targetGroup = BuildTargetGroup.Android;
            buildPlayerOptions.locationPathName = ApkPath;
            buildPlayerOptions.options =
                isDebug
                    ? (BuildOptions.Development | BuildOptions.ConnectWithProfiler | BuildOptions.AllowDebugging)
                    : BuildOptions.None;

            var buildReport = BuildPipeline.BuildPlayer(buildPlayerOptions);

            var summary = buildReport.summary;
            if (summary.result == BuildResult.Succeeded)
            {
                Debug.Log("Build Apk successes ");
                var thread = new Thread(InstallApk);
                thread.Start();
            }
            else if (summary.result == BuildResult.Failed)
            {
                Debug.LogError("Build Apk failed : " + summary.totalErrors);
            }
            else if (summary.result == BuildResult.Cancelled)
            {
                Debug.Log("Build Apk cancelled");
            }
            else if (summary.result == BuildResult.Unknown)
            {
                Debug.Log("Build Apk Unknown...");
            }
        }

        // 安装apk
        private static void InstallApk()
        {
            ExecuteCommandScript("adb install -r " + ApkPath);
        }

        // 执行shell 命令
        private static void ExecuteCommandScript(string command)
        {
            // 配置命令信息，准备执行脚本
            var psi = new ProcessStartInfo();
            psi.FileName = "bash";
            psi.UseShellExecute = false;
            psi.Arguments = command;

            // 执行对应的shell脚本
            var process = Process.Start(psi);
            if (process != null)
            {
                process.WaitForExit();
                process.Close();
            }
            else
            {
                Debug.LogError(command + " execute error...");
            }
        }

        // 找出所有需要构建的场景
        private static string[] GetBuildScenes()
        {
            var names = new List<string>();

            foreach (var settingsScene in EditorBuildSettings.scenes)
            {
                if (settingsScene == null)
                {
                    continue;
                }

                if (settingsScene.enabled)
                {
                    names.Add(settingsScene.path);
                }
            }

            return names.ToArray();
        }
    }
}
#endif