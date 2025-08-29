#if UNITY_EDITOR

using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Reflection;
using System.Xml;
using UnityEditor;
using UnityEngine;


namespace ByteDance.Union
{
    public static class VGameParamsManager
    {
        public static string V_LOCAL_CONFIG_FILE = "v_config.xml";
        
        // 通过组件类型获取字段信息列表
        public static IEnumerable<FieldInfo> GetInitParamsFieldInfoByComponentType(
            LGEditorPlatformType platformType,
            LGEditorComponentType componentType)
        {
            var fieldInfos = new List<FieldInfo>();
            foreach (var fieldInfo in InitParamsValidFieldInfo)
            {
                var attr = GetInitFieldAttr(fieldInfo);
                if (attr.PlatformType == platformType && attr.ComponentType == componentType)
                {
                    fieldInfos.Add(fieldInfo);
                }
            }

            return fieldInfos;
        }

        // 初始化参数中所有有效的字段信息「有效字段信息代表」加了特定注解的成员变量
        private static IEnumerable<FieldInfo> InitParamsValidFieldInfo
        {
            get
            {
                return AutomationManager.GetValidFieldInfo<InspectorGameParamsAttribute>(AutomationManager
                    .LightGameParams.GetType());
            }
        }

        // 通过字段名获取初始化信息
        public static InspectorGameParamsAttribute GetInitAttrByFieldName(string fieldName)
        {
            return (from fieldInfo in InitParamsValidFieldInfo
                where fieldName == fieldInfo.Name
                select GetInitFieldAttr(fieldInfo)).FirstOrDefault();
        }

        // 获取初始化字段中的自定义注解
        public static InspectorGameParamsAttribute GetInitFieldAttr(FieldInfo fieldInfo)
        {
            return AutomationManager.GetAttr<InspectorGameParamsAttribute>(fieldInfo);
        }


        /// <summary>
        /// 字段值被修改后调用的方法.
        /// </summary>
        /// <param name="fieldName">字段名称.</param>
        /// <param name="value">修改后的值.</param>
        /// 
        public static void FieldValueChange(string fieldName, object value)
        {
            RefreshPrefabValue(fieldName, value);

            // android 平台的字段从这里修改
            var attr = GetInitAttrByFieldName(fieldName);
            if (attr.PlatformType == LGEditorPlatformType.Android)
            {
                if (Android_IgnoreFieldWriteToXml(fieldName))
                {
                    // 此处刷新android平台保存的字段信息
                    WriteInitParamsToStringXml(attr.TargetPlatformParameterKey, value);
                }
                
                else if (fieldName == "Android_Is_Debug_Mode")
                {
                    VPackageManager.HandleAndroidDebugSwitch((bool) value);
                }
            }
        }

        /// <summary>
        /// 刷新prefab中保存的值.
        /// </summary>
        /// <param name="fieldName">字段名称.</param>
        /// <param name="value">修改后的值.</param>
        private static void RefreshPrefabValue(string fieldName, object value)
        {
            var lightGameParams = AutomationManager.LightGameParams;
            RefreshFieldValue(lightGameParams, fieldName, value);
            EditorUtility.SetDirty(lightGameParams);
            AssetDatabase.SaveAssets();
            AssetDatabase.Refresh();
        }
        
        /// <summary>
        /// 刷新目标对象中字段的值.
        /// </summary>
        /// <param name="obj">目标对象.</param>
        /// <param name="fieldName">字段名.</param>
        /// <param name="value">字段值.</param>
        private static void RefreshFieldValue<T>(T obj, string fieldName, object value)
        {
            var fieldInfo = GetFieldInfo(obj, fieldName);
            if (fieldInfo != null)
            {
                fieldInfo.SetValue(obj, value);
            }
        }

        /// <summary>
        /// 获取字段信息.
        /// </summary>
        /// <param name="t">目标对象.</param>
        /// <param name="fieldName">字段名称.</param>
        /// <returns>字段信息.</returns>
        private static FieldInfo GetFieldInfo<T>(T t, string fieldName)
        {
            if (t == null)
            {
                Log.E("target object is null.");
                return null;
            }

            if (string.IsNullOrEmpty(fieldName))
            {
                Log.E(t.GetType() + " is null.");
                return null;
            }

            var type = t.GetType();
            var myFieldInfo = type.GetField(fieldName);
            return myFieldInfo;
        }

        #region android端处理-写入字段信息到string.xml文件中

        // 写入初始化参数到，xml中个
        public static void WriteInitParamsToStringXml(string k, object v)
        {
            var dicectoryPath = Path.Combine(Application.dataPath, "Plugins/Android/res/values");

            // 目录不存在则创建目录
            if (!Directory.Exists(dicectoryPath))
            {
                Directory.CreateDirectory(dicectoryPath);
            }

            var fileName = V_LOCAL_CONFIG_FILE;
            var filePath = Path.Combine(dicectoryPath, fileName);
            var rootNode = "resources";

            // 读取后的文档对象
            var xmlDocument = !File.Exists(filePath) ? XmlUtils.CreateConfigXml(filePath, rootNode) : new XmlDocument();

            // 先过滤传过来的值.
            v = FilterValue(k, v);

            // 向xml中插入key-value
            XmlUtils.InsertKeyValue(k, v, filePath, xmlDocument, rootNode);
        }

        /// <summary>
        /// 过滤需要插入的值.
        /// </summary>
        /// <param name="k">目标平台的key.</param>
        /// <param name="v">要写入的value值.</param>
        /// <returns>要写入的value值.</returns>
        private static object FilterValue(string k, object v)
        {
            if (string.IsNullOrEmpty(k) || v == null)
            {
                // ignore key or value is null.
                return null;
            }
            if (IsAndroidDynamicPermission(k))
            {
                var permissionList = (List<VGameParams.AndroidDangerousPermissions>) v;
                // 此处做一次数据类型的转化，并且给权限加上后缀.
                var permissions = new string[permissionList.Count];
                for (var i = 0; i < permissionList.Count; i++)
                {
                    permissions[i] = "android.permission." + permissionList[i];
                }

                return permissions;
            }

            return v;
        }

        /// <summary>
        /// Android写入所有参数到xml.
        /// </summary>
        public static void Android_WriteAllParamsToXml()
        {
            // 如果文件存在，则先删除一次，避免SDK内部删除某个字段，xml中未删除
            var lgConfigXmlFilePath = GetLgConfigXmlFilePath();
            if (File.Exists(lgConfigXmlFilePath))
            {
                File.Delete(lgConfigXmlFilePath);
            }
            var validFieldInfo = InitParamsValidFieldInfo;
            foreach (var fieldInfo in validFieldInfo)
            {
                var attr = GetInitFieldAttr(fieldInfo);

                // 只有ios平台的参数才会写入到plist文件中
                if (attr.PlatformType == LGEditorPlatformType.Android)
                {
                    if (Android_IgnoreFieldWriteToXml(fieldInfo.Name))
                    {
                        var value = fieldInfo.GetValue(AutomationManager.LightGameParams);
                        WriteInitParamsToStringXml(attr.TargetPlatformParameterKey,
                            value);
                    }
                }
            }
        }

        /// <summary>
        /// 忽略android中面板字段写入到xml中.
        /// </summary>
        /// <returns></returns>
        public static bool Android_IgnoreFieldWriteToXml(string fieldName)
        {
            var attr = GetInitAttrByFieldName(fieldName);
            return fieldName != "Android_Sensitive_Words_Switch";
        }

        /// <summary>
        /// 检查当前字段是否是针对Android Permission.
        /// </summary>
        /// <param name="targetPlatformKey">字段名称.</param>
        /// <returns>当前字段是否是针对Android Permission</returns>
        public static bool IsAndroidDynamicPermission(string targetPlatformKey)
        {
            return targetPlatformKey == "lg_permission_request";
        }

        /// <summary>
        /// 获取v_config.xml 所在路径
        /// </summary>
        /// <returns></returns>
        private static string GetLgConfigXmlFilePath()
        {
            var dicectoryPath = Path.Combine(Application.dataPath, "Plugins/Android/res/values");

            // 目录不存在则创建目录
            if (!Directory.Exists(dicectoryPath))
            {
                Directory.CreateDirectory(dicectoryPath);
            }

            var fileName = V_LOCAL_CONFIG_FILE;
            var filePath = Path.Combine(dicectoryPath, fileName);
            return filePath;
        }
        #endregion

        #region ios处理-写入字段信息到xCode中的plist文件

#if UNITY_IOS
        // 写入初始化参数到Plist文件中
        public static void WriteInitParamsToXcodePlist(string plistPath)
        {
            var plist = new PlistDocument();
            plist.ReadFromFile(plistPath);

            // xcode-pList中对应字典的名字
            var plistElementDict = plist.root.CreateDict("LightGameInitParams");

            var coreBaseDict = plistElementDict.CreateDict("Core");
            var accountDict = plistElementDict.CreateDict("Account");
            var pushDict = plistElementDict.CreateDict("Push");

            var validFieldInfo = InitParamsValidFieldInfo;
            foreach (var fieldInfo in validFieldInfo)
            {
                var attr = GetInitFieldAttr(fieldInfo);

                // 只有ios平台的参数才会写入到plist文件中
                if (attr.PlatformType == LGEditorPlatformType.iOS)
                {
                    switch (attr.ComponentType)
                    {
                        case LGEditorComponentType.CoreBase:

                            WriteRealDataTypeToPlistDict(fieldInfo, coreBaseDict);

                            break;
                        case LGEditorComponentType.Account:

                            WriteRealDataTypeToPlistDict(fieldInfo, accountDict);

                            break;
                        case LGEditorComponentType.Push:

                            WriteRealDataTypeToPlistDict(fieldInfo, pushDict);

                            break;
                        case LGEditorComponentType.CoreAdNet:

                            iOSHandleAdnParamsToPlist(plist, fieldInfo);

                            break;
                    }
                }
            }

            plist.WriteToFile(plistPath);
        }

        /// <summary>
        /// iOS-ADN参数处理.
        /// </summary>
        /// <param name="plist">plist.</param>
        /// <param name="fieldInfo">面板中对应的字段信息.</param>
        private static void iOSHandleAdnParamsToPlist(PlistDocument plist, FieldInfo fieldInfo)
        {
            var attr = GetInitFieldAttr(fieldInfo);
            if (fieldInfo.FieldType == typeof(string))
            {
                // AdMob参数单独处理.
                if (fieldInfo.Name == "iOS_Admob_GADApplicationIdentifier")
                {
                    if (fieldInfo.GetValue(AutomationManager.LightGameParams) != null)
                    {
                        plist.root.SetString(attr.TargetPlatformParameterKey,
                            (string) fieldInfo.GetValue(AutomationManager.LightGameParams));
                    }
                }
            }
        }


        // 写入真正数据类型
        private static void WriteRealDataTypeToPlistDict(FieldInfo fieldInfo, PlistElementDict plistElementDict)
        {
            var attr = GetInitFieldAttr(fieldInfo);
            
            if (string.IsNullOrEmpty(attr.TargetPlatformParameterKey))
            {
                return;
            }

            if (fieldInfo.FieldType == typeof(bool))
            {
                plistElementDict.SetBoolean(
                    attr.TargetPlatformParameterKey,
                    (bool) fieldInfo.GetValue(AutomationManager.LightGameParams));
            }
            else if (fieldInfo.FieldType == typeof(string))
            {
                plistElementDict.SetString(
                    attr.TargetPlatformParameterKey,
                    (string) fieldInfo.GetValue(AutomationManager.LightGameParams));
            }
            else if (fieldInfo.FieldType.BaseType == typeof(Enum))
            {
                int fieldValue = (int) fieldInfo.GetValue(AutomationManager.LightGameParams);

                if (fieldInfo.Name == "iOS_AgeLevelOfTheGame")
                {//特殊处理 iOS_AgeLevelOfTheGame ,已适配 info.plist 中 AgeLimit参数
                    int iosValue = 0;
                    switch (fieldValue)
                    {
                        case 0: iosValue = 0; break;
                        case 8: iosValue = 1; break;
                        case 12: iosValue = 2; break;
                        case 16: iosValue = 3; break;
                        default:
                            throw new Exception("没有正确匹配,检查 LightGameParams.AgeLevelOfTheGame enum的值");
                    }
                    plistElementDict.SetInteger(attr.TargetPlatformParameterKey, iosValue);
                }
                else
                {
                    plistElementDict.SetInteger(attr.TargetPlatformParameterKey, fieldValue);
                }
            }
        }

#endif

        #endregion
    }
}
#endif