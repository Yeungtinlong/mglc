#if UNITY_EDITOR
using System;
using System.Collections.Generic;
using System.IO;
using System.IO.Compression;
using System.Linq;
using System.Text;
using System.Xml;
using UnityEditor;
using UnityEngine;

namespace ByteDance.Union
{
    public enum LGComponenetType
    {
        // 核心模块
        Core,

        // 账号模块
        Account,

        // 支付模块.
        Pay,
        
        // 买断防破解模块
        Buyout,
        
        // 摸摸鱼广告模块
        Ad
    }

    [InitializeOnLoad]
    public static class VPackageManager
    {
        // SDK根目录
        private const string SdkRootDir = "Assets/VGameSDK";

        // 导出最终包的unity package前缀.
        private const string SdkNamePreFix = "VGame_SDK";

        // 自动化插件相对路径.
        public static readonly string AutomationPluginsRelativePath =
            Path.Combine(SdkRootDir, "Core/Automation");

        // sdk目录的绝对路径.
        public static readonly string SdkAbsDirectory = Path.Combine(Environment.CurrentDirectory, SdkRootDir);

        // 菜单组件
        public const string MENU_OHAYOO_SDK_COMPONENT = "VGameSDK/组件配置（Configure Component）/";
        
        /// <summary>
        /// 检查当前是否有某个组件.
        /// </summary>
        /// <param name="componenetType">组件.</param>
        /// <returns>是否有某个组件.</returns>
        public static bool HasComponent(LGComponenetType componenetType)
        {
            var dirInfo = new DirectoryInfo(Path.Combine(SdkAbsDirectory, componenetType.ToString()));
            return dirInfo.Exists;
        }

        static VPackageManager()
        {
            AssetDatabase.importPackageCompleted += OnImportFinishHandle;
        }

        /// <summary>
        /// 倒入包完成后对sdk文件的处理.
        /// </summary>
        /// <param name="packageName">导入的包名.</param>
        private static void OnImportFinishHandle(string packageName)
        {
            if (!packageName.Contains(SdkNamePreFix))
            {
                // ignore 非sdk包引入，不做处理
                return;
            }

            // 展示进度条
            ShowProcessBar("SDK处理中，请稍等片刻...", 0f);

            try
            {
                // 处理核心组件
                var coreImport = HandleComponent(LGComponenetType.Core);

                if (coreImport)
                {
                    // 先检查一下gradle文件.
                    CheckGradleFile();
                    // 检查manifest文件
                    CheckManifestFile(GetAndroidManifestFilePath());
                    InsertPermissionXmlToManifest();
                    CopyNetConfig();
                    InsertNetConfig(GetAndroidManifestFilePath());
                    ShowProcessBar("Core组件处理完成...", 0.2f);
                }

                // 处理账号组件
                var accountImport = HandleComponent(LGComponenetType.Account);
                if (accountImport)
                {
                    ShowProcessBar("Account组件处理完成...", 0.4f);
                }

                // 处理支付组件
                var payImport = HandleComponent(LGComponenetType.Pay);

                if (payImport)
                {
                    ShowProcessBar("Pay组件处理完成...", 0.6f);
                }
                
                // 处理防破解组件
                var buyoutImport = HandleComponent(LGComponenetType.Buyout);
                if (buyoutImport)
                {
                    ShowProcessBar("Buyout 组件处理完成...", 0.8f);
                }

                // 处理摸摸鱼广告组件
                var adImport = HandleComponent(LGComponenetType.Ad);
                if (adImport)
                {
                    ShowProcessBar("Ad 组件处理完成...", 0.8f);
                }
                
                // 关闭进度条
                HideProcessBar();

                // 提示sdk导入成功.
                if (coreImport)
                {
                    // 刷新Assets 
                    AssetDatabase.Refresh();
                    ShowTips("恭喜", "VGame SDK导入完成，可以使用SDK功能啦~");
                }
                else
                {
                    ShowTips("提示", "VGame SDK导入失败，请导入Core模块~");
                }
            }
            catch (Exception e)
            {
                PrintError(e.ToString());
                // 隐藏进度条.
                HideProcessBar();
                ShowTips("提示", "VGame SDK导入失败，请检查项目文件~");
            }
        }

        #region 组件的添加和移除

        /// <summary>
        /// 添加账号组件.
        /// </summary>
        [MenuItem(MENU_OHAYOO_SDK_COMPONENT + "添加账号组件（Add Account）")]
        private static void AddAccountComponent()
        {
            AddComponent(LGComponenetType.Account);

            // 先检查一下gradle文件.
            CheckGradleFile();

            InsertDependenciesToGradle(GetComponentDir(LGComponenetType.Account) +
                                       "/Plugins/Android/Gradle/LG_Account_Login_Template.gradle");
            GradleInsertTagAfter(
                GetMainTemplateGradleFilePath(),
                GetComponentDir(LGComponenetType.Account) + "/Plugins/Android/Gradle/LG_Account_OAID_Template.gradle",
                GradleAndroidTag);
            GradleInsertTagAfter(
                GetLauncherTemplateGradleFilePath(),
                GetComponentDir(LGComponenetType.Account) + "/Plugins/Android/Gradle/LG_Account_OAID_Template.gradle",
                GradleAndroidTag);
        }

        /// <summary>
        /// 移除账号组件.
        /// </summary>
        [MenuItem(MENU_OHAYOO_SDK_COMPONENT + "删除账号组件（Remove Account）")]
        private static void RemoveAccountComponent()
        {
            ShowProcessBar(LGComponenetType.Account + "-组件资源移除中...", 0.2f);
            RemoveGradleConfig(GetMainTemplateGradleFilePath(),
                GetComponentDir(LGComponenetType.Account) + "/Plugins/Android/Gradle/LG_Account_Login_Template.gradle");
            RemoveGradleConfig(GetMainTemplateGradleFilePath(),
                GetComponentDir(LGComponenetType.Account) + "/Plugins/Android/Gradle/LG_Account_OAID_Template.gradle");
            RemoveGradleConfig(GetLauncherTemplateGradleFilePath(),
                GetComponentDir(LGComponenetType.Account) + "/Plugins/Android/Gradle/LG_Account_OAID_Template.gradle");
            ShowProcessBar(LGComponenetType.Account + "-组件移除中...", 0.6f);
            // 先移除资源在移除文件夹.
            RemoveCommonent(LGComponenetType.Account);
            ShowProcessBar(LGComponenetType.Account + "-组件资源移除中...", 0.8f);
            HideProcessBar();
            ShowTips("提示", LGComponenetType.Account + "-组件移除成功.");
        }

        /// <summary>
        /// 添加支付组件.
        /// </summary>
        [MenuItem(MENU_OHAYOO_SDK_COMPONENT + "/添加支付组件（Add Pay）")]
        private static void AddPayComponent()
        {
            AddComponent(LGComponenetType.Pay);
        }

        /// <summary>
        /// 移除支付组件.
        /// </summary>
        [MenuItem(MENU_OHAYOO_SDK_COMPONENT + "/删除支付组件（Remove Pay）")]
        private static void RemovePayComponent()
        {
            RemoveCommonent(LGComponenetType.Pay);
            ShowTips("提示", LGComponenetType.Pay + "-组件移除成功.");
        }

        /// <summary>
        /// 添加防破解组件
        /// </summary>
        [MenuItem(MENU_OHAYOO_SDK_COMPONENT + "/添加防破解组件（Add Buyout）")]
        private static void AddBuyoutComponent()
        {
            AddComponent(LGComponenetType.Buyout);
        }

        /// <summary>
        /// 移除防破解组件
        /// </summary>
        [MenuItem(MENU_OHAYOO_SDK_COMPONENT + "/删除防破解组件（Remove Buyout）")]
        private static void RemoveBuyoutComponent()
        {
            RemoveCommonent(LGComponenetType.Buyout);
            ShowTips("提示", LGComponenetType.Buyout + "-组件移除成功.");
        }
        
        /// <summary>
        /// 添加摸摸鱼广告组件
        /// </summary>
        [MenuItem(MENU_OHAYOO_SDK_COMPONENT + "/添加摸摸鱼广告组件（Add V Ad）")]
        private static void AddAdComponent()
        {
            AddComponent(LGComponenetType.Ad);
        }

        /// <summary>
        /// 移除摸摸鱼广告组件
        /// </summary>
        [MenuItem(MENU_OHAYOO_SDK_COMPONENT + "/删除摸摸鱼广告组件（Remove V Ad）")]
        private static void RemoveAdComponent()
        {
            RemoveCommonent(LGComponenetType.Ad);
            ShowTips("提示", LGComponenetType.Ad + "-组件移除成功.");
        }

        /// <summary>
        /// 引入组件.
        /// </summary>
        /// <param name="componenetType">组件类型.</param>
        public static void AddComponent(LGComponenetType componenetType)
        {
            // 组件所在目录.
            var componentDirPath = GetComponentDir(componenetType);
            // 组件隐藏目录.
            var componentHiddenDir = GetComponentHiddenDir(componenetType);

            // 检查隐藏目录中是否有sdk组件
            if (!Directory.Exists(componentHiddenDir))
            {
                // 展示提示信息.
                ShowTips("提示", componenetType + "组件不存在，请重新引入SDK");
                return;
            }

            // 展示进度条
            ShowProcessBar("SDK处理中，请稍等片刻...", 0f);

            // 删除项目中对应组件的目录.
            DeleteFolder(componentDirPath);

            // copy组件目录到对应目录.
            CopyFolder(componentHiddenDir, componentDirPath);

            // 修改iOS平台类型.
            Modify_iOSFolderPlatformType(componentDirPath);

            AssetDatabase.Refresh();

            // 隐藏进度条.
            HideProcessBar();

            // 展示组件引入成功提示.
            ShowTips("提示", componenetType + "组件引入成功.");
        }

        /// <summary>
        /// 移除组件.
        /// </summary>
        /// <param name="componenetType">组件类型.</param>
        public static void RemoveCommonent(LGComponenetType componenetType)
        {
            // 组件所在目录.
            var componentDirPath = GetComponentDir(componenetType);
            // 删除项目中对应组件的目录.
            DeleteFolder(componentDirPath);
            AssetDatabase.Refresh();
        }

        #endregion

        /// <summary>
        /// 处理Core模块组件.
        /// </summary>
        private static bool HandleComponent(LGComponenetType componenetType)
        {
            // zip包路径.
            var componentZipPath = GetComponentZipPath(componenetType);
            // 组件所在目录.
            var componentDirPath = GetComponentDir(componenetType);
            // 组件隐藏目录.
            var componentHiddenDir = GetComponentHiddenDir(componenetType);
            if (!File.Exists(componentZipPath))
            {
                var errorReason = "SDK 包错误，请联系相关人员" + "\nReason : " + componenetType + "组件不存在";
                PrintError(errorReason + "--Path = " + componentZipPath);
                ShowTips("提示", errorReason);
                return false;
            }

            var oldComponentIsExit = Directory.Exists(componentDirPath);
            
            // 删除旧版本中的目录.
            DeleteFolder(componentDirPath);
            // 删除旧版本中的隐藏目录.
            DeleteFolder(componentHiddenDir);

            // 解压到项目目录
            if (oldComponentIsExit || IsCoreComponent(componenetType))
            {
                ZipFile.ExtractToDirectory(componentZipPath, componentDirPath);
            }
            // 同时也解压到当前组件隐藏目录
            ZipFile.ExtractToDirectory(componentZipPath, componentHiddenDir);

            // 修改iOS平台类型.
            Modify_iOSFolderPlatformType(componentDirPath);

            // 删除zip包.
            File.Delete(componentZipPath);
            return true;
        }

        private static bool IsCoreComponent(LGComponenetType componenetType)
        {
            return componenetType == LGComponenetType.Core;
        }

        /// <summary>
        /// 备份组件,此方法sdk内部使用.
        /// </summary>
        public static void BackupComponent()
        {
            try
            {
                // 组件隐藏目录.
                ShowProcessBar("Core 组件备份中 请稍后..", 0.1f);
                BackupComponent(LGComponenetType.Core);
                ShowProcessBar("Account 组件备份中 请稍后..", 0.3f);
                BackupComponent(LGComponenetType.Account);
                ShowProcessBar("Pay 组件备份中 请稍后..", 0.5f);
                BackupComponent(LGComponenetType.Pay);
                ShowProcessBar("Pay 组件备份中 请稍后..", 0.7f);
                BackupComponent(LGComponenetType.Buyout);
                ShowProcessBar("Buyout 组件备份中 请稍后..", 0.8f);
                BackupComponent(LGComponenetType.Ad);
                ShowProcessBar("Ad 组件备份中 请稍后..", 0.99f);
                
                HideProcessBar();
                ShowTips("恭喜", "组件备份成功");
            }
            catch (Exception e)
            {
                PrintError(e.ToString());
                HideProcessBar();
            }
        }

        // 备份组件
        private static void BackupComponent(LGComponenetType componenetType)
        {
            // 组件隐藏目录.
            var componentHiddenDir = GetComponentHiddenDir(componenetType);
            // 组件所在目录.
            var componentDirPath = GetComponentDir(componenetType);
            // 删除旧版本中的隐藏目录.
            DeleteFolder(componentHiddenDir);
            // 同时也解压到当前组件隐藏目录
            CopyFolder(componentDirPath, componentHiddenDir);
        }

        #region SDK相关路径

        /// <summary>
        ///  获取sdk所在目录.
        /// </summary>
        /// <returns></returns>
        private static string GetSdkDir()
        {
            return Path.Combine(Environment.CurrentDirectory, SdkRootDir);
        }

        /// <summary>
        ///  获取组件路径.
        /// </summary>
        /// <param name="componenetType">组件类型.</param>
        /// <returns>当前组件所在路径.</returns>
        public static string GetComponentDir(LGComponenetType componenetType)
        {
            return Path.Combine(GetSdkDir(), componenetType.ToString());
        }

        /// <summary>
        ///  获取组件zip包所在路径.
        /// </summary>
        /// <param name="componenetType"></param>
        /// <returns>当前zip包所在路径.</returns>
        private static string GetComponentZipPath(LGComponenetType componenetType)
        {
            return GetComponentDir(componenetType) + ".zip";
        }

        /// <summary>
        /// 获取组件隐藏目录.
        /// </summary>
        /// <param name="componenetType"></param>
        /// <returns></returns>
        private static string GetComponentHiddenDir(LGComponenetType componenetType)
        {
            return GetComponentDir(componenetType) + "_Backup~";
        }

        #endregion

        #region CoreBase中特殊处理.

        // 打开或关闭debug开关进行的文件切换.
        public static void HandleAndroidDebugSwitch(bool open)
        {
            if (open)
            {
                // 加入网络标签以及文件，方便抓包
                CheckManifestFile(GetAndroidManifestFilePath());
                InsertNetConfig(GetAndroidManifestFilePath());
            }
            else
            {
                // 移除网络标签以及文件，禁止抓包
                RemoveNetConfig(GetAndroidManifestFilePath());
            }
        }

        /// <summary>
        /// 添加lib文件到工程目录.
        /// </summary>
        /// <param name="filePath">文件路径.</param>
        /// <param name="fileTargetPath">文件目标路径.</param>
        /// <param name="tag">文件的tag，前缀.</param>
        private static void AddLibFileToProject(string filePath, string fileTargetPath, string tag)
        {
            var srcDirInfo = new DirectoryInfo(filePath);
            if (srcDirInfo.Exists)
            {
                var fileSystemInfos = srcDirInfo.GetFileSystemInfos();
                foreach (var fileSystemInfo in fileSystemInfos)
                {
                    // 找到对应的文件.
                    if (fileSystemInfo.Exists && fileSystemInfo.Name.ToLower().Contains(tag.ToLower()))
                    {
                        var targetFilePath = Path.Combine(fileTargetPath, fileSystemInfo.Name);
                        if (File.Exists(targetFilePath))
                        {
                            File.Delete(targetFilePath);
                        }

                        File.Copy(fileSystemInfo.FullName, targetFilePath);
                    }
                }
            }
            else
            {
                Debug.LogError("目录不存在.");
            }

            AssetDatabase.Refresh();
        }

        /// <summary>
        /// 移除lib文件.
        /// </summary>
        /// <param name="fileDir">文件路径.</param>
        /// <param name="tag">文件tag，文件名前缀.</param>
        private static void RemoveLibFile(string fileDir, string tag)
        {
            var dirInfo = new DirectoryInfo(fileDir);
            if (dirInfo.Exists)
            {
                var fileSystemInfos = dirInfo.GetFileSystemInfos();
                foreach (var fileSystemInfo in fileSystemInfos)
                {
                    // 找到对应adn,并且移除
                    if (fileSystemInfo.Exists && fileSystemInfo.Name.ToLower().Contains(tag.ToLower()))
                    {
                        fileSystemInfo.Delete();
                    }
                }
            }
            else
            {
                Debug.LogError("目录不存在.");
            }

            AssetDatabase.Refresh();
        }

        /// <summary>
        /// 添加文件夹到项目中，通过tag匹配.
        /// </summary>
        /// <param name="folderLocated">原文件夹所在位置.</param>
        /// <param name="targetLocated">文件夹所在目标位置.</param>
        /// <param name="tag">文件夹标记信息.</param>
        private static void AddFolderToProjectByMatchingTag(string folderLocated, string targetLocated, string tag)
        {
            var srcDirInfo = new DirectoryInfo(folderLocated);
            if (srcDirInfo.Exists)
            {
                var fileSystemInfos = srcDirInfo.GetFileSystemInfos();
                foreach (var fileSystemInfo in fileSystemInfos)
                {
                    // 找到对应的文件.
                    if (fileSystemInfo.Exists
                        && fileSystemInfo.Name.ToLower().Contains(tag.ToLower())
                        && fileSystemInfo is DirectoryInfo)
                    {
                        CopyFolder(fileSystemInfo.FullName, Path.Combine(targetLocated, fileSystemInfo.Name));
                    }
                }
            }
            else
            {
                Debug.LogError("目录不存在.");
            }

            AssetDatabase.Refresh();
        }

        /// <summary>
        /// 通过匹配tag，删除目标目录中的文件夹.
        /// </summary>
        /// <param name="folderLocated"></param>
        /// <param name="tag"></param>
        private static void RemoveFolderByMatchingTag(string folderLocated, string tag)
        {
            // 文件夹所在目录
            var dirInfo = new DirectoryInfo(folderLocated);
            if (dirInfo.Exists)
            {
                var fileSystemInfos = dirInfo.GetFileSystemInfos();
                foreach (var fileSystemInfo in fileSystemInfos)
                {
                    // 检查当前是否为文件夹.
                    if (fileSystemInfo.Exists && fileSystemInfo is DirectoryInfo dir)
                    {
                        if (dir.Name.ToLower().Contains(tag.ToLower()))
                        {
                            // 递归删除目录
                            dir.Delete(true);
                        }
                    }
                }
            }
            else
            {
                Debug.LogError("目录不存在.");
            }

            AssetDatabase.Refresh();
        }

        #endregion

        #region Unity UI 提示

        /// <summary>
        /// 长势进度条.
        /// </summary>
        /// <param name="info">进度条中信息.</param>
        /// <param name="progress">当前进度.</param>
        private static void ShowProcessBar(string info, float progress)
        {
            EditorUtility.DisplayProgressBar("VGame SDK", info, progress);
        }

        /// <summary>
        /// 关闭当前进度条.
        /// </summary>
        private static void HideProcessBar()
        {
            EditorUtility.ClearProgressBar();
        }

        /// <summary>
        /// 展示提示.
        /// </summary>
        /// <param name="title">标题.</param>
        /// <param name="content">具体内容.</param>
        private static void ShowTips(string title, string content)
        {
            // 展示提示信息.
            EditorUtility.DisplayDialog(title, content, "OK");
        }

        #endregion

        #region 文件夹处理相关

        /// <summary>
        /// 删除文件夹.
        /// </summary>
        /// <param name="dirPath">目录名.</param>
        private static void DeleteFolder(string dirPath)
        {
            var directionInfo = new DirectoryInfo(dirPath);
            if (directionInfo.Exists)
            {
                directionInfo.Delete(true);
            }
        }


        /// <summary>
        /// 从源目录复制文件夹到目标目录.
        /// </summary>
        /// <param name="sourceDirectory">源目录.</param>
        /// <param name="targetDirectory">目标目录.</param>
        private static void CopyFolder(string sourceDirectory, string targetDirectory)
        {
            try
            {
                var dir = new DirectoryInfo(sourceDirectory);

                // 获取目录下（不包含子目录）的文件和子目录
                var fileinfo = dir.GetFileSystemInfos();
                foreach (var i in fileinfo)
                {
                    // 判断是否文件夹
                    if (i is DirectoryInfo)
                    {
                        if (!Directory.Exists(Path.Combine(targetDirectory, i.Name)))
                        {
                            // 目标目录下不存在此文件夹即创建子文件夹
                            Directory.CreateDirectory(Path.Combine(targetDirectory, i.Name));
                        }

                        // 递归调用复制子文件夹
                        CopyFolder(i.FullName, Path.Combine(targetDirectory, i.Name));
                    }
                    else
                    {
                        // 不是文件夹即复制文件，true表示可以覆盖同名文件
                        File.Copy(i.FullName, Path.Combine(targetDirectory, i.Name), true);
                    }
                }
            }
            catch (Exception ex)
            {
                PrintError(ex.ToString());
            }
        }

        #endregion

        #region Manifest文件处理

        // push 在manifest中 application的tag.
        private const string ManifestApplicationPushTag = "com.ss.union.game.sdk.core.LGApplication";

        // manifest目标路径.
        private const string ManifestTargetPath = "Plugins/Android/AndroidManifest.xml";

        // manifest目标绝对路径.
        private static readonly string ManifestTargetAbsPath = Path.Combine(Application.dataPath, ManifestTargetPath);

        private static void AddPushApplicationAttr()
        {
            // 检查manifest文件.
            CheckManifestFile(ManifestTargetAbsPath);

            UpdateXmlSingleNodeAttr(
                ManifestTargetAbsPath, "application",
                "android:name",
                ManifestApplicationPushTag,
                delegate(UpdateXmlAttributeState
                    state, XmlElement element)
                {
                    switch (state)
                    {
                        case UpdateXmlAttributeState.Insert:
                            element.SetAttribute("name",
                                "http://schemas.android.com/apk/res/android",
                                ManifestApplicationPushTag);
                            break;
                        case UpdateXmlAttributeState.DifferentValue:
                            ShowTips("提示",
                                "Assets/Plugins/Android/AndroidManifest.xml中已经有自定义application，请按照SDK接入文档，自行处理");
                            break;
                        case UpdateXmlAttributeState.Fail:
                            ShowTips("提示", "未找到要修改的标签，请检查sdk");
                            break;
                    }
                });
        }

        /// <summary>
        /// 检查manifest文件，没有就创建.
        /// </summary>
        /// <param name="manifestFilePath">目标文件的路径.</param>
        private static void CheckManifestFile(string manifestFilePath)
        {
            AndroidSafeManifest(manifestFilePath);
            // 插入allowBackup 标签.
            InsertAllowBackupTagToManifest(manifestFilePath);
        }

        private static void InsertAllowBackupTagToManifest(string manifestFilePath)
        {
            // 插入allowBackup标签.
            UpdateXmlSingleNodeAttr(
                manifestFilePath, "application",
                "android:allowBackup",
                "false",
                delegate(UpdateXmlAttributeState
                    state, XmlElement element)
                {
                    switch (state)
                    {
                        case UpdateXmlAttributeState.Insert:
                            element.SetAttribute("allowBackup",
                                "http://schemas.android.com/apk/res/android",
                                "false");
                            break;
                        case UpdateXmlAttributeState.DifferentValue:
                        case UpdateXmlAttributeState.HaveSameValue:
                        case UpdateXmlAttributeState.Fail:
                            // ignore 
                            break;
                    }
                });

            // 添加allowBackup replace 标签
            UpdateXmlSingleNodeAttr(
                manifestFilePath, "application",
                "tools:replace",
                "android:allowBackup",
                delegate(UpdateXmlAttributeState
                    state, XmlElement element)
                {
                    switch (state)
                    {
                        case UpdateXmlAttributeState.Insert:
                            element.SetAttribute("replace",
                                "http://schemas.android.com/tools",
                                "android:allowBackup");
                            break;
                        case UpdateXmlAttributeState.DifferentValue:

                            var originAttrValue = element.GetAttribute("replace", "http://schemas.android.com/tools");
                            var value = originAttrValue.Split(',');
                            var hasValue = false;
                            foreach (var s in value)
                            {
                                if (s == "android:allowBackup")
                                {
                                    hasValue = true;
                                    break;
                                }
                            }

                            // 如果没有此值，在追加此值
                            if (!hasValue)
                            {
                                element.SetAttribute("replace",
                                    "http://schemas.android.com/tools",
                                    originAttrValue + ",android:allowBackup");
                            }

                            break;
                        case UpdateXmlAttributeState.HaveSameValue:
                        case UpdateXmlAttributeState.Fail:
                            // ignore 
                            break;
                    }
                });
        }

        // 插入网络配置文件.
        private static void InsertNetConfig(string manifestFilePath)
        {
            // 插入NetConfig标签.
            UpdateXmlSingleNodeAttr(
                manifestFilePath, "application",
                "android:networkSecurityConfig",
                "@xml/net_config",
                delegate(UpdateXmlAttributeState
                    state, XmlElement element)
                {
                    switch (state)
                    {
                        case UpdateXmlAttributeState.Insert:
                            element.SetAttribute("networkSecurityConfig",
                                "http://schemas.android.com/apk/res/android",
                                "@xml/net_config");
                            break;
                        case UpdateXmlAttributeState.DifferentValue:
                        case UpdateXmlAttributeState.HaveSameValue:
                        case UpdateXmlAttributeState.Fail:
                            // ignore 
                            break;
                    }
                });

            // NetConfig replace 标签
            UpdateXmlSingleNodeAttr(
                manifestFilePath, "application",
                "tools:replace",
                "android:networkSecurityConfig",
                delegate(UpdateXmlAttributeState
                    state, XmlElement element)
                {
                    switch (state)
                    {
                        case UpdateXmlAttributeState.Insert:
                            element.SetAttribute("replace",
                                "http://schemas.android.com/tools",
                                "@xml/net_config");
                            break;
                        case UpdateXmlAttributeState.DifferentValue:

                            var originAttrValue = element.GetAttribute("replace", "http://schemas.android.com/tools");
                            var value = originAttrValue.Split(',');
                            var hasValue = false;
                            foreach (var s in value)
                            {
                                if (s == "android:networkSecurityConfig")
                                {
                                    hasValue = true;
                                    break;
                                }
                            }

                            // 如果没有此值，在追加此值
                            if (!hasValue)
                            {
                                element.SetAttribute("replace",
                                    "http://schemas.android.com/tools",
                                    originAttrValue + ",android:networkSecurityConfig");
                            }

                            break;
                        case UpdateXmlAttributeState.HaveSameValue:
                        case UpdateXmlAttributeState.Fail:
                            // ignore 
                            break;
                    }
                });
        }

        private static void RemoveNetConfig(string manifestFilePath)
        {
            // net config删除标签
            UpdateXmlSingleNodeAttr(
                manifestFilePath, "application",
                "android:networkSecurityConfig",
                "@xml/net_config",
                delegate(UpdateXmlAttributeState
                    state, XmlElement element)
                {
                    switch (state)
                    {
                        case UpdateXmlAttributeState.HaveSameValue:
                            element.RemoveAttribute("networkSecurityConfig",
                                "http://schemas.android.com/apk/res/android");
                            break;
                    }
                });

            // 删除net_config 在replace中的标签.
            UpdateXmlSingleNodeAttr(
                manifestFilePath, "application",
                "tools:replace",
                "android:networkSecurityConfig",
                delegate(UpdateXmlAttributeState
                    state, XmlElement element)
                {
                    switch (state)
                    {
                        case UpdateXmlAttributeState.HaveSameValue:
                            element.RemoveAttribute("networkSecurityConfig",
                                "http://schemas.android.com/apk/res/android");
                            break;
                        case UpdateXmlAttributeState.DifferentValue:
                            var originAttrValue = element.GetAttribute("replace", "http://schemas.android.com/tools");
                            var value = originAttrValue.Split(',');

                            var sb = new StringBuilder();
                            for (var i = 0; i < value.Length; i++)
                            {
                                if (value[i] != "android:networkSecurityConfig")
                                {
                                    // 不是第一个配置内容要先追加一下逗号
                                    if (sb.ToString().Length != 0)
                                    {
                                        sb.Append(",");
                                    }

                                    sb.Append(value[i]);
                                }
                            }

                            // 如果没有此值，在追加此值
                            element.SetAttribute("replace",
                                "http://schemas.android.com/tools",
                                sb.ToString());
                            break;
                    }
                });
        }

        /// <summary>
        /// 复制net_config.xml文件
        /// </summary>
        private static void CopyNetConfig()
        {
            var netConfigTargetPath = Path.Combine(GetAndroidXmlPath(), "net_config.xml");
            var netConfigBackupPath = GetComponentDir(LGComponenetType.Core) + "/Plugins/Android/Xml/LG_net_config.xml";
            if (!File.Exists(netConfigTargetPath))
            {
                File.Copy(netConfigBackupPath, netConfigTargetPath, true);
            }
        }

        /// <summary>
        /// 获取android、xml所在目录.
        /// </summary>
        /// <returns></returns>
        private static string GetAndroidXmlPath()
        {
            var xmlPath = Path.Combine(GetAndroidResPath(), "xml");
            if (!Directory.Exists(xmlPath))
            {
                Directory.CreateDirectory(xmlPath);
            }

            return xmlPath;
        }

        /// <summary>
        /// 获取Android res 所在路径.
        /// </summary>
        /// <returns>Android res 目录.</returns>
        private static string GetAndroidResPath()
        {
            var androidResPath = Path.Combine(Application.dataPath, "Plugins/Android/res");
            if (!Directory.Exists(androidResPath))
            {
                Directory.CreateDirectory(androidResPath);
            }

            return androidResPath;
        }

        /// <summary>
        /// manifest文件检查.
        /// </summary>
        /// <param name="manifestFilePath">manifest文件路径.</param>
        private static void AndroidSafeManifest(string manifestFilePath)
        {
            if (!File.Exists(manifestFilePath))
            {
                // 文件不存在，将sdk内置默认的Manifest copy过去
                File.Copy(
                    Path.Combine(GetComponentDir(LGComponenetType.Core),
                        "Plugins/Android/Manifest/DefaultAndroidManifest.xml"),
                    manifestFilePath);
                AssetDatabase.Refresh();

                // 修改默认manifest中的默认包名，如果是ios平台获取的则是ios平台的包名。
                var androidPackageName = Application.identifier;
                UpdateXmlSingleNodeAttr(
                    manifestFilePath, "manifest",
                    "package",
                    androidPackageName, delegate(UpdateXmlAttributeState state, XmlElement element)
                    {
                        if (state == UpdateXmlAttributeState.Insert || state == UpdateXmlAttributeState.DifferentValue)
                        {
                            element.SetAttribute("package", androidPackageName);
                            PrintDebug("Android Package Update Success : " + androidPackageName);
                        }
                    });
            }
        }

        /// <summary>
        /// 移除Push在Application中的属性值.
        /// </summary>
        private static void RemovePushApplicationAttr()
        {
            try
            {
                var manifestFilePath = Path.Combine(Application.dataPath, ManifestTargetPath);

                if (!File.Exists(manifestFilePath))
                {
                    return;
                }

                UpdateXmlSingleNodeAttr(
                    manifestFilePath, "application",
                    "android:name",
                    ManifestApplicationPushTag,
                    delegate(UpdateXmlAttributeState
                        state, XmlElement element)
                    {
                        switch (state)
                        {
                            case UpdateXmlAttributeState.HaveSameValue:
                                element.RemoveAttribute("name",
                                    "http://schemas.android.com/apk/res/android");
                                break;
                        }
                    });
                AssetDatabase.Refresh();
            }
            catch (Exception e)
            {
                // 出错了，也要关闭进度条
                PrintError(e.ToString());
                HideProcessBar();
            }
        }

        private enum UpdateXmlAttributeState
        {
            // 还没有此属性，插入此属性
            Insert,

            // 有不同的值
            DifferentValue,

            // 已经有了相同的值
            HaveSameValue,

            // 修改失败
            Fail,
        }

        /// <summary>
        /// 修改application的属性值.
        /// </summary>
        /// <param name="filePath">文件路径.</param>
        /// <param name="label">标签名称.</param>
        /// <param name="attrName">属性名称.</param>
        /// <param name="attrValue">属性值.</param>
        /// <param name="updateCallback">更新回调.</param>
        private static void UpdateXmlSingleNodeAttr(string filePath,
            string label, string attrName, string attrValue,
            Action<UpdateXmlAttributeState, XmlElement> updateCallback)
        {
            var xmlDocument = GetXmlDocument(filePath);

            XmlNode selectSingleNode;
            if (xmlDocument.FirstChild.Name != label)
            {
                // 根结点不是manifest，则需要单独处理.
                selectSingleNode = xmlDocument.SelectSingleNode("manifest");
                if (selectSingleNode != null)
                {
                    var xmlNodeList = selectSingleNode.ChildNodes;
                    for (var i = xmlNodeList.Count - 1; i >= 0; i--)
                    {
                        var xmlNode = xmlNodeList[i];
                        if (xmlNode.Name == label)
                        {
                            selectSingleNode = selectSingleNode.SelectSingleNode(label);
                            break;
                        }
                    }
                }
            }
            else
            {
                selectSingleNode = xmlDocument.SelectSingleNode(label);
            }

            var hasUpdate = false;
            if (selectSingleNode != null && typeof(XmlElement) == selectSingleNode.GetType())
            {
                var xmlElement = (XmlElement) selectSingleNode;
                var nameAttrValue = xmlElement.GetAttribute(attrName);
                if (string.IsNullOrEmpty(nameAttrValue))
                {
                    hasUpdate = true;
                    // 插入标签
                    updateCallback.Invoke(UpdateXmlAttributeState.Insert, xmlElement);
                }
                else
                {
                    if (nameAttrValue == attrValue)
                    {
                        // 有此属性，值也相同
                        hasUpdate = true;
                        updateCallback.Invoke(UpdateXmlAttributeState.HaveSameValue, xmlElement);
                    }
                    else
                    {
                        hasUpdate = true;
                        // 有此属性，但是值不同
                        updateCallback.Invoke(UpdateXmlAttributeState.DifferentValue, xmlElement);
                    }
                }
            }
            else
            {
                Debug.LogError("selectSingleNode is null...");
                updateCallback.Invoke(UpdateXmlAttributeState.Fail, null);
            }

            if (hasUpdate)
            {
                XmlWriteToFile(xmlDocument, filePath);
            }

            AssetDatabase.Refresh();
        }

        /// <summary>
        /// 获取application节点.
        /// </summary>
        /// <param name="filePath">文件路径.</param>
        /// <returns>xml节点.</returns>
        private static XmlNode GetApplicationNode(string filePath)
        {
            var xmlDocument = GetXmlDocument(filePath);
            if (xmlDocument != null)
            {
                var manifestNode = xmlDocument.SelectSingleNode("manifest");
                if (manifestNode != null)
                {
                    var applicationNode = manifestNode.SelectSingleNode("application");
                    if (applicationNode != null)
                    {
                        return applicationNode;
                    }
                }
            }

            return null;
        }

        /// <summary>
        /// 获取manifest节点.
        /// </summary>
        /// <param name="filePath"></param>
        /// <returns></returns>
        private static XmlNode GetManifestNode(string filePath)
        {
            var xmlDocument = GetXmlDocument(filePath);
            if (xmlDocument != null)
            {
                var manifestNode = xmlDocument.SelectSingleNode("manifest");
                return manifestNode;
            }

            return null;
        }

        private static XmlNode GetManifestTargetNode(string filePath, string nodeName)
        {
            var xmlDocument = GetXmlDocument(filePath);
            if (xmlDocument != null)
            {
                var selectSingleNode = xmlDocument.SelectSingleNode(nodeName);
                if (selectSingleNode == null)
                {
                    var manifestNode = xmlDocument.SelectSingleNode("manifest");
                    if (manifestNode != null)
                    {
                        var applicationNode = manifestNode.SelectSingleNode(nodeName);
                        if (applicationNode != null)
                        {
                            return applicationNode;
                        }
                    }
                }
                else
                {
                    return selectSingleNode;
                }
            }

            return null;
        }

        /// <summary>
        ///  通过文件读取xmlDocument.
        /// </summary>
        /// <param name="filePath">xml文件路径.</param>
        /// <returns>XmlDocument</returns>
        private static XmlDocument GetXmlDocument(string filePath)
        {
            var xmlDocument = new XmlDocument();

            // 读取xml的配置对象
            var xmlReaderSettings = new XmlReaderSettings();

            // xml读取类
            var xmlReader = XmlReader.Create(filePath, xmlReaderSettings);

            xmlDocument.Load(xmlReader);
            xmlReader.Close();
            return xmlDocument;
        }

        /// <summary>
        /// 根据tag移除manifest中的节点.
        /// </summary>
        /// <param name="startTag">开始tag.</param>
        /// <param name="endTag">结束tag.</param>
        private static void RemoveManifestNodeByTag(string startTag, string endTag)
        {
            var filePath = Path.Combine(Application.dataPath, ManifestTargetPath);
            if (!File.Exists(filePath))
            {
                // 文件不存在，就不做移除操作.
                return;
            }

            var xmlDocument = GetXmlDocument(filePath);

            var hasUpdate = false;

            // 选择xml中的特定节点
            var manifestNode = xmlDocument.SelectSingleNode("manifest");
            if (manifestNode != null)
            {
                // 是否开始移除子xml
                var startRemoveChild = false;
                // 是否结束移除子xml
                var endRemoveChild = false;

                var manifestNodeChildNodes = manifestNode.ChildNodes;

                var needRemoveXmlNode = new List<XmlNode>();

                for (var i = 0; i < manifestNodeChildNodes.Count; i++)
                {
                    var manifestNodeChildNode = manifestNodeChildNodes[i];
                    if (manifestNodeChildNode.GetType() == typeof(XmlComment))
                    {
                        var currentAdComment = (XmlComment) manifestNodeChildNode;
                        if (currentAdComment.Value.Contains(startTag))
                        {
                            // 注释的开始
                            startRemoveChild = true;
                        }
                        else if (currentAdComment.Value.Contains(endTag))
                        {
                            // 注释的结尾
                            endRemoveChild = true;
                        }
                    }

                    if (startRemoveChild)
                    {
                        if (endRemoveChild)
                        {
                            needRemoveXmlNode.Add(manifestNodeChildNode);
                            break;
                        }

                        needRemoveXmlNode.Add(manifestNodeChildNode);
                    }
                }

                // 处理需要移除的child node
                foreach (var xmlNode in needRemoveXmlNode)
                {
                    hasUpdate = true;
                    manifestNode.RemoveChild(xmlNode);
                }
            }

            if (hasUpdate)
            {
                XmlWriteToFile(xmlDocument, filePath);
            }
        }

        /// <summary>
        /// 将xml写入到文件中.
        /// </summary>
        /// <param name="xmlDocument">document.</param>
        /// <param name="filePath">文件目标路径.</param>
        private static void XmlWriteToFile(XmlNode xmlDocument, string filePath)
        {
            // 内存中保存的流
            var memoryStream = new MemoryStream();

            // 文本写入对象 
            var xmlWriter = new XmlTextWriter(memoryStream, Encoding.UTF8);
            xmlWriter.Indentation = 4;
            xmlWriter.Formatting = Formatting.Indented;

            // 文档内容写入到写入对象中
            xmlDocument.WriteContentTo(xmlWriter);
            xmlWriter.Close();

            File.WriteAllBytes(filePath, memoryStream.ToArray());
            memoryStream.Dispose();
            AssetDatabase.Refresh();
        }

        /// <summary>
        /// 获取manifest文件路径.
        /// </summary>
        /// <returns>manifest文件路径.</returns>
        private static string GetAndroidManifestFilePath()
        {
            var androidFolder = Path.Combine(Application.dataPath, "Plugins/Android");
            if (!Directory.Exists(androidFolder))
            {
                Directory.CreateDirectory(androidFolder);
            }

            return Path.Combine(androidFolder, "AndroidManifest.xml");
        }

        /// <summary>
        /// 插入权限xml到manifest文件中.
        /// </summary>
        private static void InsertPermissionXmlToManifest()
        {
            var targetPath = GetAndroidManifestFilePath();
            var permissionTemplateFilePath = GetComponentDir(LGComponenetType.Core) +
                                             "/Plugins/Android/Manifest/LG_Permission_AndroidManifest.xml";
            if (!File.Exists(permissionTemplateFilePath))
            {
                // 文件不存在说明,不需要配置.
                return;
            }

            var xmlDocument = GetXmlDocument(targetPath);

            // 选择xml中的特定节点
            var manifestNode = xmlDocument.SelectSingleNode("manifest");
            if (manifestNode != null)
            {
                // 先移除掉旧配置.
                RemoveManifestNodeByTag("LG_Uses_Permission_Start", "LG_Uses_Permission_End");

                // 添加新配置.
                var templateManifestNode = GetManifestNode(permissionTemplateFilePath);
                if (templateManifestNode != null)
                {
                    var xmlNodeList = templateManifestNode.ChildNodes;
                    for (var i = 0; i < xmlNodeList.Count; i++)
                    {
                        var xmlNode = xmlNodeList[i];
                        var importNode = xmlDocument.ImportNode(xmlNode, true);
                        manifestNode.AppendChild(importNode);
                    }
                }
            }

            XmlWriteToFile(xmlDocument, targetPath);
        }

        #endregion

        #region gradle文件处理

        private const string GradleBuildScriptTag = "buildscript {";
        private const string GradleAllProjectsTag = "allprojects {";
        private const string GradleApplicationPluginTag = "apply plugin: 'com.android.application'";
        private const string GradleMinSdkVersionTag = "minSdkVersion";
        private const string GradleMultiDexEnableTag = "multiDexEnabled";
        private const string GradleAndroidTag = "android {";
        private const string GradleDefaultConfigTag = "defaultConfig {";

        /// <summary>
        /// 插入gradle中的依赖内容.
        /// </summary>
        /// <param name="insertFilePath">需要插入的文件路径.</param>
        private static void InsertDependenciesToGradle(string insertFilePath)
        {
            if (!File.Exists(insertFilePath))
            {
                // 需要插入的文件不存在，则直接返回
                return;
            }

            var gradleFilePath = GetMainTemplateGradleFilePath();

            // 需要插入内容
            var insertLines = File.ReadAllLines(insertFilePath);

            // 先移除已有的依赖
            RemoveGradleConfig(gradleFilePath, insertFilePath);

            var allLines = File.ReadAllLines(gradleFilePath);

            // 新文本内容存储列表
            var newLines = new List<string>();

            // 此时已经移除
            foreach (var lineText in allLines)
            {
                // 依赖的结尾标记
                if (lineText.Contains("**DEPS**}"))
                {
                    // 插入文本前后添加两个空行
                    newLines.AddRange(insertLines);
                }

                newLines.Add(lineText);
            }

            // 重新写入到文件中
            File.WriteAllLines(gradleFilePath, newLines, Encoding.UTF8);
            AssetDatabase.Refresh();
        }

        /// <summary>
        /// 移除gradle中的依赖.
        /// </summary>
        /// <param name="gradleFilePath">gradle文件路径.</param>
        /// <param name="removeFilePath">需要移除的文件路径.</param>
        private static void RemoveGradleConfig(string gradleFilePath, string removeFilePath)
        {
            if (!File.Exists(gradleFilePath))
            {
                // 文件不存在，则不需要移除
                return;
            }

            if (!File.Exists(removeFilePath))
            {
                // 文件不存在，不需要删除
                return;
            }

            // 需要插入内容
            var insertLines = File.ReadAllLines(removeFilePath, Encoding.UTF8);
            if (insertLines.Length < 2)
            {
                PrintError(removeFilePath + "文件中的内容不规范，请检查需要插入的文件.");
                return;
            }

            var startTag = insertLines[0];
            var endTag = insertLines[insertLines.Length - 1];

            // 所有行数
            var allLines = File.ReadAllLines(gradleFilePath, Encoding.UTF8);
            // 移除后的文本列表
            var newLines = new List<string>();

            // 开始移除标记
            var startRemove = false;
            // 结束移除标记
            var endRemove = false;

            foreach (var lineText in allLines)
            {
                if (lineText.Contains(startTag))
                {
                    startRemove = true;
                }

                if (lineText.Contains(endTag))
                {
                    endRemove = true;
                }

                if (startRemove)
                {
                    // 开始标记和结束标记都不做文本添加，结束标记触发后，重制状态继续添加文本。
                    if (endRemove)
                    {
                        startRemove = false;
                        endRemove = false;
                    }
                }
                else
                {
                    newLines.Add(lineText);
                }
            }

            // 重新写入到文件中
            File.WriteAllLines(gradleFilePath, newLines, Encoding.UTF8);
            AssetDatabase.Refresh();
        }

        private static void CheckGradleFile()
        {
            SafeGradleFile();

            // 插入Core模块需要的依赖
            InsertDependenciesToGradle(GetComponentDir(LGComponenetType.Core) +
                                       "/Plugins/Android/Gradle/LG_Core_Config_Template.gradle");
            
            // 插入MultiDex依赖
            InsertDependenciesToGradle(GetComponentDir(LGComponenetType.Core) +
                                       "/Plugins/Android/Gradle/LG_Multidex_Config_Template.gradle");

            // 插入安全sdk依赖
            InsertDependenciesToGradle(GetComponentDir(LGComponenetType.Core)
                                       + "/Plugins/Android/Gradle/LG_GPSDK_Config_Template.gradle");

            // 先检查是否有buildScript、allProjects
            CheckGradleBuildScriptTag(GetMainTemplateGradleFilePath());
            CheckGradleAllProjectsTag(GetMainTemplateGradleFilePath());
            // 最小sdk版本检查
            CheckGradleMinSdkVersion(GetMainTemplateGradleFilePath());
            //multiDex
            CheckGradleMultiDex(GetMainTemplateGradleFilePath());

            // 检查mainTemplate.gradle中的maven
            CheckGradleMaven(
                GetMainTemplateGradleFilePath(), "repositories {", Path.Combine(
                    GetComponentDir(LGComponenetType.Core) + "/Plugins/Android/Gradle/Core",
                    "LG_Maven_Config_Template.gradle"));

            // CheckGradleMaven(
            //     GetMainTemplateGradleFilePath(), "repositories {", Path.Combine(
            //         GetComponentDir(LGComponenetType.Core) + "/Plugins/Android/Gradle/Core",
            //         "LG_Maven_Config_Template.gradle"));

            // 先检查是否有buildScript、allProjects
            CheckGradleBuildScriptTag(GetLauncherTemplateGradleFilePath());
            CheckGradleAllProjectsTag(GetLauncherTemplateGradleFilePath());
            // 最小sdk版本检查
            CheckGradleMinSdkVersion(GetLauncherTemplateGradleFilePath());
            //multiDex
            CheckGradleMultiDex(GetLauncherTemplateGradleFilePath());

            // 检查launcher.gradle中的 maven
            CheckGradleMaven(
                GetLauncherTemplateGradleFilePath(), "repositories {", Path.Combine(
                    GetComponentDir(LGComponenetType.Core) + "/Plugins/Android/Gradle/Core",
                    "LG_Maven_Config_Template.gradle"));

            // 检查不同Unity版本、处理.gradle中不同的aapt规则
            CheckGradleAapt();
        }

        /// <summary>
        ///  检查gradle中的aapt.
        /// </summary>
        private static void CheckGradleAapt()
        {
#if UNITY_2020_1_OR_NEWER
        // 处理 2020及以上版本
        HandleGradleAapt(GetMainTemplateGradleFilePath(),GetComponentDir(LGComponenetType.Core) +
                                                         "/Plugins/Android/Gradle/LG_2020_OR_NEW_AAPT_Config_Template.gradle");
        
        HandleGradleAapt(GetLauncherTemplateGradleFilePath(),GetComponentDir(LGComponenetType.Core) +
                                                             "/Plugins/Android/Gradle/LG_2020_OR_NEW_AAPT_Config_Template.gradle");    
#else 
            // 处理 2020及以下版本
            HandleGradleAapt(GetMainTemplateGradleFilePath(),GetComponentDir(LGComponenetType.Core) +
                                                             "/Plugins/Android/Gradle/LG_2020_OR_OLD_AAPT_MainTemplate.gradle");
        
            HandleGradleAapt(GetLauncherTemplateGradleFilePath(),GetComponentDir(LGComponenetType.Core) +
                                                                 "/Plugins/Android/Gradle/LG_2020_OR_OLD_AAPT_LauncherTemplate.gradle");
#endif
        }
        
        private static void HandleGradleAapt(string gradleFilePath, string insertFilePath)
        {
            if (!File.Exists(gradleFilePath))
            {
                // 不存在此文件，直接返回
                return;
            }

            if (!File.Exists(insertFilePath))
            {
                // 需要插入的文件路径不存在，直接返回
                return;
            }

            // 先移除已有的配置
            RemoveGradleConfig(gradleFilePath, insertFilePath);

            // 插入预置的配置
            GradleInsertTagAfter(gradleFilePath, insertFilePath, GradleAndroidTag);
        }
        
        private static void CheckGradleMinSdkVersion(string gradleFilePath)
        {
            if (HasGradleTagConfigFile(gradleFilePath, GradleMinSdkVersionTag))
            {
                // 有此tag，取出来对比一下，是否大于等于19
                // 没有此tag，直接插入此
                var allLines = File.ReadAllLines(gradleFilePath);
                // 新文本内容存储列表
                var newLines = new List<string>();
                // 此时已经移除
                foreach (var t in allLines)
                {
                    var lineText = t;
                    // 依赖的结尾标记
                    if (lineText.Contains(GradleMinSdkVersionTag))
                    {
                        var textArray = lineText.Split(' ');
                        if (textArray.Length > 0)
                        {
                            var text = textArray[textArray.Length - 1];
                            try
                            {
                                var value = int.Parse(text);
                                if (value < 19)
                                {
                                    lineText = "        minSdkVersion 19";
                                }
                            }
                            catch (Exception e)
                            {
                                // 转换失败，直接插入新的文本
                                lineText = "        minSdkVersion 19";
                            }
                        }
                    }

                    newLines.Add(lineText);
                }

                File.WriteAllLines(gradleFilePath, newLines, Encoding.UTF8);
                AssetDatabase.Refresh();
            }
            else
            {
                // 没有此tag，直接插入
                var allLines = File.ReadAllLines(gradleFilePath);
                // 新文本内容存储列表
                var newLines = new List<string>();
                // 此时已经移除
                foreach (var lineText in allLines)
                {
                    newLines.Add(lineText);
                    // 依赖的结尾标记
                    if (lineText.Contains(GradleDefaultConfigTag))
                    {
                        // 插入文本前后添加两个空行
                        newLines.Add("        minSdkVersion 19");
                    }
                }

                File.WriteAllLines(gradleFilePath, newLines, Encoding.UTF8);
                AssetDatabase.Refresh();
            }
        }

        private static void CheckGradleMultiDex(string gradleFilePath)
        {
            if (HasGradleTagConfigFile(gradleFilePath, GradleMultiDexEnableTag))
            {
                // 有此tag，取出来对比一下，是否大于等于19
                // 没有此tag，直接插入此
                var allLines = File.ReadAllLines(gradleFilePath);
                // 新文本内容存储列表
                var newLines = new List<string>();
                // 此时已经移除
                foreach (var t in allLines)
                {
                    var lineText = t;
                    // 依赖的结尾标记
                    if (lineText.Contains(GradleMultiDexEnableTag))
                    {
                        var textArray = lineText.Split(' ');
                        if (textArray.Length > 0)
                        {
                            var text = textArray[textArray.Length - 1];
                            try
                            {
                                var value = bool.Parse(text);
                                if (!value)
                                {
                                    lineText = "        multiDexEnabled true";
                                }
                            }
                            catch (Exception e)
                            {
                                // 转换失败，直接插入新的文本
                                lineText = "        multiDexEnabled true";
                            }
                        }
                    }

                    newLines.Add(lineText);
                }

                File.WriteAllLines(gradleFilePath, newLines, Encoding.UTF8);
                AssetDatabase.Refresh();
            }
            else
            {
                // 没有此tag，直接插入
                var allLines = File.ReadAllLines(gradleFilePath);
                // 新文本内容存储列表
                var newLines = new List<string>();
                // 此时已经移除
                foreach (var lineText in allLines)
                {
                    newLines.Add(lineText);
                    // 依赖的结尾标记
                    if (lineText.Contains(GradleDefaultConfigTag))
                    {
                        // 插入文本前后添加两个空行
                        newLines.Add("        multiDexEnabled true");
                    }
                }

                File.WriteAllLines(gradleFilePath, newLines, Encoding.UTF8);
                AssetDatabase.Refresh();
            }
        }

        private static void CheckGradleBuildScriptTag(string gradleFilePath)
        {
            if (!File.Exists(gradleFilePath))
            {
                // 不存在此文件，直接返回
                return;
            }

            // 没有此配置直接写入
            if (!HasGradleTagConfigFile(gradleFilePath, GradleBuildScriptTag))
            {
                var insertFilePath = GetComponentDir(LGComponenetType.Core) +
                                     "/Plugins/Android/Gradle/Core/LG_BuildScript_Config_LauncherTemplate.gradle";
                GradleInsertTagBefore(gradleFilePath, insertFilePath, GradleApplicationPluginTag);
            }
        }

        private static void CheckGradleAllProjectsTag(string gradleFilePath)
        {
            if (!File.Exists(gradleFilePath))
            {
                // 不存在此文件，直接返回
                return;
            }

            // 没有此配置直接写入
            if (!HasGradleTagConfigFile(gradleFilePath, GradleAllProjectsTag))
            {
                var insertFilePath = GetComponentDir(LGComponenetType.Core) +
                                     "/Plugins/Android/Gradle/Core/LG_AllProjects_Config_LauncherTemplate.gradle";
                GradleInsertTagBefore(gradleFilePath, insertFilePath, GradleApplicationPluginTag);
            }
        }

        private static void GradleInsertTagAfter(string gradleFilePath, string insertFilePath, string tag)
        {
            SafeGradleFile();
            // 需要插入内容
            var insertLines = File.ReadAllLines(insertFilePath);
            var allLines = File.ReadAllLines(gradleFilePath);
            // 新文本内容存储列表
            var newLines = new List<string>();
            // 此时已经移除
            foreach (var lineText in allLines)
            {
                newLines.Add(lineText);

                // 依赖的结尾标记
                if (lineText.Contains(tag))
                {
                    // 插入文本前后添加两个空行
                    newLines.AddRange(insertLines);
                }
            }

            File.WriteAllLines(gradleFilePath, newLines, Encoding.UTF8);
            AssetDatabase.Refresh();
        }

        private static void GradleInsertTagBefore(string gradleFilePath, string insertFilePath, string tag)
        {
            SafeGradleFile();
            // 需要插入内容
            var insertLines = File.ReadAllLines(insertFilePath);
            var allLines = File.ReadAllLines(gradleFilePath);
            // 新文本内容存储列表
            var newLines = new List<string>();
            // 此时已经移除
            foreach (var lineText in allLines)
            {
                // 依赖的结尾标记
                if (lineText.Contains(tag))
                {
                    // 插入文本前后添加两个空行
                    newLines.AddRange(insertLines);
                }

                newLines.Add(lineText);
            }

            File.WriteAllLines(gradleFilePath, newLines, Encoding.UTF8);
            AssetDatabase.Refresh();
        }

        private static void CheckGradleMaven(
            string gradleFilePath,
            string mavenTag,
            string tempMavenGradleFile)
        {
            // 先移除配置内容
            RemoveGradleConfig(gradleFilePath, tempMavenGradleFile);

            var allLines = File.ReadAllLines(gradleFilePath, Encoding.UTF8);
            var insertLines = File.ReadAllLines(tempMavenGradleFile, Encoding.UTF8);
            var newLines = new List<string>();
            foreach (var lineText in allLines)
            {
                if (lineText.Contains(mavenTag))
                {
                    newLines.Add(lineText);
                    newLines.AddRange(insertLines);
                }
                else
                {
                    newLines.Add(lineText);
                }
            }

            File.WriteAllLines(gradleFilePath, newLines, Encoding.UTF8);
            AssetDatabase.Refresh();
        }

        /// <summary>
        /// 检查gradle文件.
        /// </summary>
        private static void SafeGradleFile()
        {
            if (!File.Exists(GetMainTemplateGradleFilePath()))
            {
                var mainTemplateGradleTempDir =
                    Path.Combine(GetComponentDir(
                            LGComponenetType.Core) + "/Plugins/Android/Gradle",
                        "LG_Default_MainTemplate.gradle");

                // 将默认文件Copy到目标目录
                File.Copy(mainTemplateGradleTempDir, GetMainTemplateGradleFilePath());
            }

            // launcherTemplate
            var launcherGradleFilePath = Path.Combine(Application.dataPath, "Plugins/Android/launcherTemplate.gradle");
            if (!File.Exists(launcherGradleFilePath))
            {
                var launcherGradleTempDir =
                    Path.Combine(GetComponentDir(
                            LGComponenetType.Core) + "/Plugins/Android/Gradle",
                        "LG_Default_LauncherTemplate.gradle");

                var targetFilePath = Path.Combine(Application.dataPath, "Plugins/Android/launcherTemplate.gradle");

                File.Copy(launcherGradleTempDir, targetFilePath);
            }
        }


        /// <summary>
        /// gradle文件中是否有配置.
        /// </summary>
        /// <returns>是否有配置.</returns>
        private static bool HasGradleTagConfigFile(string gradleFilePath, string tag)
        {
            if (!File.Exists(gradleFilePath))
            {
                return false;
            }

            // 遍历检查是否有某个配置
            var allLines = File.ReadAllLines(gradleFilePath, Encoding.UTF8);

            return allLines.Any(lineText => lineText.Contains(tag));
        }

        /// <summary>
        /// 获取mainTemplate.gradle文件存在的路径.
        /// </summary>
        /// <returns>mainTemplate存在的路径.</returns>
        private static string GetMainTemplateGradleFilePath()
        {
            var androidFolder = Path.Combine(Application.dataPath, "Plugins/Android");
            if (!Directory.Exists(androidFolder))
            {
                Directory.CreateDirectory(androidFolder);
            }

            return Path.Combine(androidFolder, "mainTemplate.gradle");
        }

        /// <summary>
        /// 获取launcherTemplate.gradle的文件路径.
        /// </summary>
        /// <returns>launcherTemplate.gradle的文件路径</returns>
        private static string GetLauncherTemplateGradleFilePath()
        {
            var androidFolder = Path.Combine(Application.dataPath, "Plugins/Android");
            if (!Directory.Exists(androidFolder))
            {
                Directory.CreateDirectory(androidFolder);
            }

            return Path.Combine(androidFolder, "launcherTemplate.gradle");
        }

        #endregion

        #region 修改文件夹为iOS平台类型

        /// <summary>
        /// 平台类型需要设置为iOS的文件夹，后面有其他需要修改平台类型的文件，也需要加入到此白名单中.
        /// </summary>
        private static string[] iosPlatformWhiteList =
        {
            ".framework", ".bundle"
        };

        /// <summary>
        /// 修改某个目录下iOS文件平台类型.
        /// </summary>
        /// <param name="dirPath">目录名称.</param>
        private static void Modify_iOSFolderPlatformType(string dirPath)
        {
            try
            {
                var dirInfo = new DirectoryInfo(dirPath);
                if (dirInfo.Exists)
                {
                    var fileSystemInfos = dirInfo.GetFileSystemInfos();
                    foreach (var fileSystemInfo in fileSystemInfos)
                    {
                        if (fileSystemInfo is DirectoryInfo)
                        {
                            // 只处理目录.
                            foreach (var s in iosPlatformWhiteList)
                            {
                                if (fileSystemInfo.Name.Contains(s))
                                {
                                    var replace =
                                        fileSystemInfo.FullName.Replace(Environment.CurrentDirectory + "/", "");
                                    var assetImporter = AssetImporter.GetAtPath(replace);

                                    if (assetImporter != null && assetImporter is PluginImporter importer)
                                    {
                                        importer.ClearSettings();
                                        importer.SetCompatibleWithAnyPlatform(false);
                                        importer.SetCompatibleWithPlatform(BuildTarget.iOS, true);
                                        importer.SaveAndReimport();
                                    }
                                }
                            }

                            Modify_iOSFolderPlatformType(fileSystemInfo.FullName);
                        }
                    }
                }
            }
            catch (Exception e)
            {
                PrintError(e.ToString());
                HideProcessBar();
            }
        }

        #endregion

        /// <summary>
        ///  打印错误信息.
        /// </summary>
        /// <param name="errorMsg"></param>
        private static void PrintError(string errorMsg)
        {
            Debug.LogError(errorMsg);
            // 报错时关闭进度弹窗.
            HideProcessBar();
        }

        /// <summary>
        /// 打印调试信息.
        /// </summary>
        /// <param name="msg">调试信息.</param>
        private static void PrintDebug(string msg)
        {
            Debug.Log(msg);
        }
    }
}
#endif