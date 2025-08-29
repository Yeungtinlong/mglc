using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace ByteDance.Union
{
    public class VGameParams : ScriptableObject
    {
        private const string VGameDir = "Assets/VGameSDK";

        private const string VGameResDir = "Assets/VGameSDK/Resources";

        private const string VGameParamsFile =
            "Assets/VGameSDK/Resources/VGameParams.asset";

        private static VGameParams instance;

        public static VGameParams Instance
        {
            get
            {
                if (instance == null)
                {
#if UNITY_EDITOR
                    if (!AssetDatabase.IsValidFolder(VGameDir))
                    {
                        AssetDatabase.CreateFolder("Assets", "VGameSDK");
                    }

                    if (!AssetDatabase.IsValidFolder(VGameResDir))
                    {
                        AssetDatabase.CreateFolder(VGameDir, "Resources");
                    }

                    instance = (VGameParams) AssetDatabase.LoadAssetAtPath(
                        VGameParamsFile, typeof(VGameParams));

                    if (instance == null)
                    {
                        instance = ScriptableObject.CreateInstance<VGameParams>();
                        AssetDatabase.CreateAsset(instance, VGameParamsFile);
                    }
#endif
                }

                return instance;
            }
        }

        #region Editor
        [SerializeField]
        [InspectorGameParams(LGEditorPlatformType.Editor, LGEditorComponentType.CoreBase, "Secret Key",
            "",false,"SDK App Secret（必填）")]
        public string SecretKey;
        #endregion
        
        #region Android 端

        #region Android-Core

        #region Android-Core-Base

        [SerializeField]
        [InspectorGameParams(LGEditorPlatformType.Android, LGEditorComponentType.CoreBase, "Android_Is_Debug_Mode",
            "lg_debug_switch", false, "是否 Debug 模式，debug=true时，沙盒环境开启。debug=false时，沙盒环境关闭。出正式包时需要设置为false")]
        public bool Android_Is_Debug_Mode = true;

     
        [SerializeField]
        [InspectorGameParams(LGEditorPlatformType.Android, LGEditorComponentType.CoreBase, "Android_Channel",
            "lg_app_channel", false, "对应 Android 端渠道信息，摸摸鱼渠道应为：vapp,（必填）")]
        public string Android_Channel = "vapp";

        [SerializeField]
        [InspectorGameParams(LGEditorPlatformType.Android, LGEditorComponentType.CoreBase, "Android_AppName",
            "lg_app_name", false, "对应开放平台的游戏应用名称,（必填）")]
        public string Android_AppName;

        [SerializeField]
        [InspectorGameParams(LGEditorPlatformType.Android, LGEditorComponentType.CoreBase, "Android_DynamicPermissions",
            "lg_permission_request", false, "动态权限（选填）" +
                                            "\n 说明：" +
                                            "\n -----1. 如果游戏没有自己特有的权限，此处可以不用添加权限，SDK默认会申请以下权限。" +
                                            "\n -----2. 如果游戏有自己特有的权限，我们建议添加以下权限，可以让广告投放更精准。" +
                                            "\n AndroidDangerousPermissions.READ_PHONE_STATE" +
                                            "\n AndroidDangerousPermissions.WRITE_EXTERNAL_STORAGE" +
                                            "\n AndroidDangerousPermissions.READ_EXTERNAL_STORAGE" +
                                            "\n AndroidDangerousPermissions.ACCESS_COARSE_LOCATION" +
                                            "\n AndroidDangerousPermissions.ACCESS_FINE_LOCATION")]
        public List<AndroidDangerousPermissions> Android_DynamicPermissions = new List<AndroidDangerousPermissions>
        {
            AndroidDangerousPermissions.READ_PHONE_STATE,
            AndroidDangerousPermissions.READ_EXTERNAL_STORAGE,
            AndroidDangerousPermissions.WRITE_EXTERNAL_STORAGE,
            AndroidDangerousPermissions.ACCESS_FINE_LOCATION,
            AndroidDangerousPermissions.ACCESS_COARSE_LOCATION
        };

        #endregion

        #endregion

        #region Android-账号模块

        [SerializeField]
        [InspectorGameParams(LGEditorPlatformType.Android, LGEditorComponentType.Account, "Android_Login_Mode",
            "lg_account_login_mode", true, "登录模式选择（NO_LOGIN 表示不接入账号登录；SILENT_LOGIN 表示静默登录；WINDOW_LOGIN 表示弹窗登录）")]
        public LoginMode Android_Login_Mode = LoginMode.NO_LOGIN;

        [SerializeField]
        [InspectorGameParams(LGEditorPlatformType.Android, LGEditorComponentType.Account,
            "Android_Silent_Login_Fail_Show_Toast",
            "lg_account_silent_login_fail_show_toast_switch", false, "静默登录失败后是否弹 toast 提示")]
        public bool Android_Silent_Login_Fail_Show_Toast = true;

        [SerializeField]
        [InspectorGameParams(LGEditorPlatformType.Android, LGEditorComponentType.Account,
            "Android_NickNameSystemEnabled",
            "lg_account_nick_name_system_switch", false, "是否使用昵称体系")]
        public bool Android_Use_Nick_System = true;
        
        [SerializeField]
        [InspectorGameParams(LGEditorPlatformType.Android, LGEditorComponentType.Account,
            "Android_GuestLoginEnabled",
            "lg_account_guest_login_switch",true,"CP是否允许游客登录")]
        public bool Android_Guest_Login_Switch;
        
        [SerializeField]
        [InspectorGameParams(LGEditorPlatformType.Android, LGEditorComponentType.Account,
            "Android_CanShowGuestLoginButton",
            "lg_account_can_show_guest_login_button",true,"登录弹窗面板是否展示游客登录按钮")]
        public bool Android_Can_Show_Guest_Login_Button = true;

        #endregion

        #endregion

        // 登录类型
        public enum LoginMode : int
        {
            // 不接入sdk登录login
            NO_LOGIN = -1,

            // 静默登录
            SILENT_LOGIN = 1,

            // 弹窗登录
            WINDOW_LOGIN = 2,
        }

        // Android平台危险权限列表
        public enum AndroidDangerousPermissions
        {
            // 允许程序读取用户日历数据
            READ_CALENDAR,

            // 允许一个程序写入但不读取用户日历数据
            WRITE_CALENDAR,

            // 允许访问摄像头进行拍照
            CAMERA,

            // 允许程序读取用户联系人数据
            READ_CONTACTS,

            // 允许程序写入但不读取用户联系人数据
            WRITE_CONTACTS,

            // 访问一个帐户列表在Accounts Service中
            GET_ACCOUNTS,

            // 允许一个程序访问精良位置(如GPS)
            ACCESS_FINE_LOCATION,

            // 允许一个程序访问CellID或WiFi热点来获取粗略的位置
            ACCESS_COARSE_LOCATION,

            // 允许程序录制音频
            RECORD_AUDIO,

            // 允许一个程序初始化一个电话拨号不需通过拨号用户界面需要用户确认
            READ_PHONE_STATE,

            // 访问电话状态
            CALL_PHONE,

            // 查看电话日志
            READ_CALL_LOG,

            // 写入电话日志
            WRITE_CALL_LOG,

            // 允许应用程序添加系统中的语音邮件
            ADD_VOICEMAIL,

            // 允许程序使用SIP视频服务
            USE_SIP,

            // 允许应用程序监视、修改、忽略拨出的电话
            PROCESS_OUTGOING_CALLS,

            // 允许该应用存取监测您身体状况的传感器所收集的数据，例如您的心率
            BODY_SENSORS,

            // 允许程序发送SMS短信
            SEND_SMS,

            // 允许程序监控一个将收到短信息，记录或处理
            RECEIVE_SMS,

            // 允许程序读取短信息
            READ_SMS,

            // 允许程序监控将收到WAP PUSH信息
            RECEIVE_WAP_PUSH,

            // 允许一个程序监控将收到MMS彩信,记录或处理
            RECEIVE_MMS,

            // 允许程序写入外部存储，如SD卡上写文件
            READ_EXTERNAL_STORAGE,

            // 访问您设备上的照片、媒体内容和文件
            WRITE_EXTERNAL_STORAGE,

            // 空权限
            NONE,
        }
    }
}