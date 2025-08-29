using System;
using System.Collections.Generic;
using System.Reflection;
using ByteDance.Union;
using UnityEditor;
using UnityEditorInternal;
using UnityEngine;

#if UNITY_EDITOR

namespace VGameSdk.Plugins.Editor
{
    [CustomEditor(typeof(VGameParams))]
    [Serializable]
    public class VGameInitParamsInspector : BaseParamsInspector<VGameParams>
    {
        // Android端是否已经写入了所有字段.
        private bool Android_HasWriteAllField;


        private void Awake()
        {
#if UNITY_ANDROID
            LGAndroidConfig.ReloadConfig();
#endif
        }
        
        // 面板渲染
        protected override void DrawInspector()
        {
            var lightGameParams = this.mTargetObject;

            // 检查是否已经写入Android参数.
            if (!Android_HasWriteAllField)
            {
                VGameParamsManager.Android_WriteAllParamsToXml();
                // 检查一下当前的网络配置
                VPackageManager.HandleAndroidDebugSwitch(lightGameParams.Android_Is_Debug_Mode);
                Android_HasWriteAllField = true;
            }

            // 注册字段值改变的监听
            this.FieldValueChangeListener = this.FieldValueChange;

            // 绘制Editor
            DrawEditorUi(lightGameParams);
            
            // 绘制Android参数UI
            this.DrawAndroidUi(lightGameParams);

            // 绘制iosUi
            // this.DrawIosUi(lightGameParams);
        }

        #region Draw Editor 

        private void DrawEditorUi(VGameParams lightGameParams)
        {
            this.BeginDrawVerticalBox();
            this.DrawH1Title("Editor参数");
            DrawEditorCoreBaseUi();
            this.EndDrawVerticalBox();
        }
        
        private void DrawEditorCoreBaseUi()
        {
            this.BeginDrawVerticalBox();
            this.DrawH2Title("开放平台参数");

            var fieldInfos = VGameParamsManager.GetInitParamsFieldInfoByComponentType(
                LGEditorPlatformType.Editor,
                LGEditorComponentType.CoreBase);
            foreach (var fieldInfo in fieldInfos)
            {
                this.DrawComponentByFieldInfo(fieldInfo);
            }
            this.EndDrawVerticalBox();
        }
        
        

        #endregion
        
        #region Draw Android Platform Ui

        private void DrawAndroidUi(VGameParams lightGameParams)
        {
            this.BeginDrawVerticalBox();
            this.DrawH1Title("Android 平台组件库");

            // 绘制Android-Core-Base-Params
            this.DrawAndroidCoreBaseUi();

            // 接入了此组件，才显示面板参数
            if (VPackageManager.HasComponent(LGComponenetType.Account))
            {
                // 绘制Android-账号模块
                this.DrawAndroidAccountUi(lightGameParams);
            }

            // 接入支付组件，才显示面板参数
            if (VPackageManager.HasComponent(LGComponenetType.Pay))
            {
                // 绘制Android-支付模块
                this.DrawAndroidPayUi();
            }
            
            // 绘制游戏平台参数
            // this.DrawAndroidGamePlatform();

            this.EndDrawVerticalBox();
        }

        // 绘制Android-Core-Base-Params
        private void DrawAndroidCoreBaseUi()
        {
            this.BeginDrawVerticalBox();
            this.DrawH2Title("Android 核心基础组件参数配置");

            //渲染配置文件中 Core 模块的参数
            DrawLabel("Android_AppId", LGAndroidConfig.Config.LgAppID,"对应开放平台归一化 id");
            DrawLabel("Android_AppLog_Scheme", LGAndroidConfig.Config.LgApplogScheme,"对应开放平台深度转化 URL Scheme 参数");

            var fieldInfos = VGameParamsManager.GetInitParamsFieldInfoByComponentType(
                LGEditorPlatformType.Android,
                LGEditorComponentType.CoreBase);
            foreach (var fieldInfo in fieldInfos)
            {
                this.DrawComponentByFieldInfo(fieldInfo);
            }
           
            this.EndDrawVerticalBox();
        }

        // 绘制Android-Pay模块
        private void DrawAndroidPayUi()
        {
            this.BeginDrawVerticalBox();
            this.DrawH2Title("Android 支付组件参数配置 ");

            DrawLabel("Android_Pay_Key", LGAndroidConfig.Config.LgPayKey,"用于生成支付签名，由运营提供，如果不在客户端生成签名");

            this.EndDrawVerticalBox();
        }

        // 绘制Android-账号模块
        private void DrawAndroidAccountUi(VGameParams lightGameParams)
        {
            this.BeginDrawVerticalBox();
            this.DrawH2Title("Android 账户组件参数配置 ");

            var fieldInfos = VGameParamsManager.GetInitParamsFieldInfoByComponentType(
                LGEditorPlatformType.Android,
                LGEditorComponentType.Account);

            foreach (var fieldInfo in fieldInfos)
            {
                this.DrawComponentByFieldInfo(
                    fieldInfo,
                    lightGameParams.Android_Login_Mode != VGameParams.LoginMode.NO_LOGIN);
            }

            if (lightGameParams.Android_Login_Mode != VGameParams.LoginMode.NO_LOGIN)
            {
                DrawLabel("Android_CMCC_AppId", LGAndroidConfig.Config.LgAccountOneKeyAppIDCm,
                    "中国移动 Appid 参数,如果不使用手机号一键登录功能可为空");
                DrawLabel("Android_CMCC_AppKey", LGAndroidConfig.Config.LgAccountOneKeyAppKeyCm,
                    "中国移动 Appkey 参数,如果不使用手机号一键登录功能可为空");
                DrawLabel("Android_CUCC_AppId", LGAndroidConfig.Config.LgAccountOneKeyAppIDCu,
                    "中国联通 Appid 参数,如果不使用手机号一键登录功能可为空");
                DrawLabel("Android_CUCC_AppKey", LGAndroidConfig.Config.LgAccountOneKeyAppKeyCu,
                    "中国联通 Appkey 参数,如果不使用手机号一键登录功能可为空");
                DrawLabel("Android_CTC_AppId", LGAndroidConfig.Config.LgAccountOneKeyAppIDCt,
                    "中国电信 Appid 参数,如果不使用手机号一键登录功能可为空");
                DrawLabel("Android_CTC_AppKey", LGAndroidConfig.Config.LgAccountOneKeyAppKeyCt,
                    "中国电信 Appkey 参数,如果不使用手机号一键登录功能可为空");
            }
            this.EndDrawVerticalBox();
        }

        #endregion

        /// <summary>
        /// 绘制不同字段类型的控件.
        /// </summary>
        /// <param name="fieldInfo">字段信息.</param>
        /// <param name="isContinueDraw">是否继续绘制.</param>
        private void DrawComponentByFieldInfo(FieldInfo fieldInfo, bool isContinueDraw = true)
        {
            var attr = VGameParamsManager.GetInitFieldAttr(fieldInfo);

            // 不是控制开关并且外部条件不继续绘制则不尽兴绘制
            if (!attr.IsControllerSwitch && !isContinueDraw)
            {
                return;
            }

            if (!string.IsNullOrEmpty(attr.Tip))
            {
                EditorGUILayout.HelpBox(attr.Tip, MessageType.Info);
            }

            if (fieldInfo.FieldType == typeof(bool))
            {
                this.DrawToggle(attr.InspectorPropertyLabel, fieldInfo.Name);
            }
            else if (fieldInfo.FieldType.BaseType == typeof(Enum))
            {
                this.DrawEnumPopup(attr.InspectorPropertyLabel, fieldInfo.Name);
            }
            else if (fieldInfo.FieldType == typeof(string))
            {
                this.DrawTextArea(attr.InspectorPropertyLabel, fieldInfo.Name);
            }
            else if (VGameParamsManager.IsAndroidDynamicPermission(attr.TargetPlatformParameterKey))
            {
                // Android端动态权限的绘制
                Android_PermissionEnumReorderableList(fieldInfo, isContinueDraw);
            }
        }


        /// <summary>
        /// 字段在面板中被修改监听.
        /// </summary>
        /// <param name="fieldName">字段名.</param>
        /// <param name="value">要修改的值.</param>
        private void FieldValueChange(string fieldName, object value)
        {
            VGameParamsManager.FieldValueChange(fieldName, value);
        }

        // 动态权限，可增删列表UI
        private ReorderableList Android_Permission_ReorderableList;

        /// <summary>
        /// 处理可动态增删Android权限的枚举类型list.
        /// </summary>
        /// <param name="fieldInfo">字段信息.</param>
        /// <param name="isContinueDraw">是否继续绘制.</param>
        private void Android_PermissionEnumReorderableList(FieldInfo fieldInfo, bool isContinueDraw)
        {
            var attr = VGameParamsManager.GetInitFieldAttr(fieldInfo);
            if (Android_Permission_ReorderableList == null)
            {
                Android_Permission_ReorderableList = new ReorderableList(
                    AutomationManager.LightGameParams.Android_DynamicPermissions,
                    typeof(List<VGameParams.AndroidDangerousPermissions>),
                    false, true,
                    true, true)
                {
                    // 监听header的改变.
                    drawHeaderCallback = delegate(Rect rect)
                    {
                        EditorGUI.LabelField(rect, attr.InspectorPropertyLabel);
                    },

                    // 元素绘制监听. 
                    drawElementCallback = delegate(Rect rect, int index, bool active, bool focused)
                    {
                        if (AutomationManager.LightGameParams.Android_DynamicPermissions == null ||
                            index >= AutomationManager.LightGameParams.Android_DynamicPermissions.Count)
                        {
                            // ignore 防止越界异常.
                            return;
                        }

                        var oldValue = AutomationManager.LightGameParams.Android_DynamicPermissions[index];
                        EditorGUI.BeginChangeCheck();
                        var changeValue =
                            (VGameParams.AndroidDangerousPermissions) EditorGUI.EnumPopup(rect, "", oldValue);
                        var endChangeCheck = EditorGUI.EndChangeCheck();
                        var result = oldValue != changeValue;

                        if (changeValue == VGameParams.AndroidDangerousPermissions.NONE)
                        {
                            AutomationManager.LightGameParams.Android_DynamicPermissions.RemoveAt(index);
                        }
                        else
                        {
                            AutomationManager.LightGameParams.Android_DynamicPermissions[index] = changeValue;
                        }

                        if (endChangeCheck && result)
                        {
                            FieldValueChange(fieldInfo.Name,
                                AutomationManager.LightGameParams.Android_DynamicPermissions);
                        }
                    },
                    onChangedCallback = delegate(ReorderableList list)
                    {
                        FieldValueChange(fieldInfo.Name,
                            AutomationManager.LightGameParams.Android_DynamicPermissions);
                    }
                };
            }

            Android_Permission_ReorderableList.DoLayoutList();
        }
    }
}

#endif