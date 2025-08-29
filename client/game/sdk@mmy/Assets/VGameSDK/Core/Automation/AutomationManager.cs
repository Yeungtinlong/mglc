using System;
using System.Collections.Generic;
using System.IO;
using System.Reflection;
using UnityEditor;

#if UNITY_EDITOR
namespace ByteDance.Union
{
    /// <summary>
    /// 自动化管理类.
    /// </summary>
    public static class AutomationManager
    {
        // 所有自动化prefab的存储路径
        private static string PrefabPath = Path.Combine(VPackageManager.AutomationPluginsRelativePath, "Editor/Prefab");
        
        // 保存单个class中的所有字段信息
        private static Dictionary<Type, List<FieldInfo>> AllFieldInfo = new Dictionary<Type, List<FieldInfo>>();

        // 获取游戏中配置的参数
        public static VGameParams LightGameParams => VGameParams.Instance;

        // 获取所有有效字段信息（添加了注解的信息）
        public static IEnumerable<FieldInfo> GetValidFieldInfo<T>(Type type)
            where T : class
        {
            if (AllFieldInfo.ContainsKey(type))
            {
                return AllFieldInfo[type];
            }

            // 读取所有字段信息
            var fieldInfos = type.GetFields();

            if (fieldInfos.Length > 0)
            {
                var validFieldInfos = new List<FieldInfo>();
                foreach (var fieldInfo in fieldInfos)
                {
                    // 自定义了属性则代表有效属性
                    var inspectorGameParamsAttribute = GetAttr<T>(fieldInfo);
                    if (inspectorGameParamsAttribute != null)
                    {
                        validFieldInfos.Add(fieldInfo);
                    }
                }

                AllFieldInfo.Add(type, validFieldInfos);
                return AllFieldInfo[type];
            }

            return null;
        }

        // 通过字段信息获取字段中的自定义注解对象
        public static T GetAttr<T>(ICustomAttributeProvider fieldInfo)
            where T : class
        {
            // 第二个参数代表，是否获取父类中的字段
            var customAttributes = fieldInfo.GetCustomAttributes(typeof(T), false);
            if (customAttributes.Length > 0)
            {
                return customAttributes[0] as T;
            }

            return null;
        }

        // 获取prefab中引用的对象
        private static T GetPrefabObj<T>(string prefabPath)
            where T : class
        {
            var lightGameParams = AssetDatabase.LoadAssetAtPath(prefabPath, typeof(T)) as T;
            return lightGameParams;
        }
    }
}
#endif