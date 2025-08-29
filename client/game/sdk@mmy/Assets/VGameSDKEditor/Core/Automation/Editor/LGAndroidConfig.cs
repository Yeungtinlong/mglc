#if UNITY_ANDROID
using System.IO;
using System.Net;
using System.Net.Http;
using System.Threading.Tasks;
using System.Xml;
using UnityEditor;
using UnityEngine;

namespace ByteDance.Union
{
    public class LGAndroidConfig
    {
        public string LgAppID;
        public string LgApplogScheme;
        public string LgAccountOneKeyAppIDCm;
        public string LgAccountOneKeyAppKeyCm;
        public string LgAccountOneKeyAppIDCu;
        public string LgAccountOneKeyAppKeyCu;
        public string LgAccountOneKeyAppIDCt;
        public string LgAccountOneKeyAppKeyCt;
        public string HuaweiAppKey;
        public string HuaweiAppId;
        public string UmengMessageSecret;
        public string UmengAppKey;
        public string XiaomiPushAppID;
        public string XiaomiPushAppKey;
        public string MeizuPushAppID;
        public string MeizuPushAppKey;
        public string OppoPushAppKey;
        public string OppoPushAppSecret;
        public string VivoAPIKey;
        public string VivoAppID;
        public string LgPayKey;
        public string lgPrivacyUpdateTime;
        public string lgPrivacyValidTime;
        
        private static LGAndroidConfig _config;
        public static LGAndroidConfig Config => _config ?? (_config = ReadXmlConfig());
        private const string LightGameSDKParamPath = "Assets/Plugins/Android/res/values/v_config_from_server.xml";
        private static readonly string SaveDir = Application.dataPath + "/Plugins/Android/res/values";
        private static readonly string SavePath = SaveDir + "/v_config_from_server.xml";
        public static void ReloadConfig()
        {
            _config = ReadXmlConfig();
        }
        private static LGAndroidConfig ReadXmlConfig()
        {
            LGAndroidConfig config = new LGAndroidConfig();
            _config = config;
            if (!File.Exists(LightGameSDKParamPath))
            {
                return _config;
            }
            XmlDocument xmlDoc = new XmlDocument();

            var xmlReaderSettings = new XmlReaderSettings {IgnoreWhitespace = true, IgnoreComments = true};
            var xmlReader = XmlReader.Create(LightGameSDKParamPath, xmlReaderSettings);
            xmlDoc.Load(xmlReader);
            xmlReader.Dispose();
            
            XmlElement resourceNode = xmlDoc.SelectSingleNode("resources") as XmlElement;
            for (int i = 0; i < resourceNode.ChildNodes.Count; i++)
            {
                XmlElement element = (XmlElement)resourceNode.ChildNodes[i];
                var name = element.Attributes["name"].Value;
                switch (name)
                {
                    case "lg_app_id": 
                        config.LgAppID = element.InnerText;
                        break;
                    case "lg_applog_scheme": 
                        config.LgApplogScheme = element.InnerText;
                        break;
                    case "lg_account_one_key_app_id_cm": 
                        config.LgAccountOneKeyAppIDCm = element.InnerText;
                        break;
                    case "lg_account_one_key_app_key_cm": 
                        config.LgAccountOneKeyAppKeyCm = element.InnerText;
                        break;
                    case "lg_account_one_key_app_id_cu": 
                        config.LgAccountOneKeyAppIDCu = element.InnerText;
                        break;
                    case "lg_account_one_key_app_key_cu": 
                        config.LgAccountOneKeyAppKeyCu = element.InnerText;
                        break;
                    case "lg_account_one_key_app_id_ct": 
                        config.LgAccountOneKeyAppIDCt = element.InnerText;
                        break;
                    case "lg_account_one_key_app_key_ct": 
                        config.LgAccountOneKeyAppKeyCt = element.InnerText;
                        break;
                    case "huawei_app_key": 
                        config.HuaweiAppKey = element.InnerText;
                        break;
                    case "huawei_appId": 
                        config.HuaweiAppId = element.InnerText;
                        break;
                    case "umeng_message_secret": 
                        config.UmengMessageSecret = element.InnerText;
                        break;
                    case "umeng_app_key": 
                        config.UmengAppKey = element.InnerText;
                        break;
                    case "xiaomi_push_app_id": 
                        config.XiaomiPushAppID = element.InnerText;
                        break;
                    case "xiaomi_push_app_key": 
                        config.XiaomiPushAppKey = element.InnerText;
                        break;
                    case "meizu_push_app_id": 
                        config.MeizuPushAppID = element.InnerText;
                        break;
                    case "meizu_push_app_key": 
                        config.MeizuPushAppKey = element.InnerText;
                        break;
                    case "oppo_push_app_key": 
                        config.OppoPushAppKey = element.InnerText;
                        break;
                    case "oppo_push_app_secret": 
                        config.OppoPushAppSecret = element.InnerText;
                        break;
                    case "vivo_api_key": 
                        config.VivoAPIKey = element.InnerText;
                        break;
                    case "vivo_app_id": 
                        config.VivoAppID = element.InnerText;
                        break;
                    case "lg_pay_key": 
                        config.LgPayKey = element.InnerText;
                        break;
                    case "lg_privacy_time_update":
                        config.lgPrivacyUpdateTime = element.InnerText;
                        break;
                    case "lg_privacy_time_valid":
                        config.lgPrivacyValidTime = element.InnerText;
                        break;
                    default:
                        break;
                }
            }
            return config;
        }
        
        
        [MenuItem(VMenuName.DownloadAndroidConfig)]
        public static async Task Download()
        {
            if (string.IsNullOrEmpty(VGameParams.Instance.SecretKey))
            {
                if (EditorUtility.DisplayDialog("缺少参数", "填写开平秘钥", "ok"))
                {
                    Selection.activeObject = VGameParams.Instance;
                    
                }
                return;
            }
            HttpResponseMessage responseMessage = await Download2();
            string msg;
            if (responseMessage != null)
            {
                HttpStatusCode? code = responseMessage?.StatusCode;
                switch (code)
                {
                    case HttpStatusCode.OK:
                        msg = $"{SavePath} 更新成功";
                        break;
                    case HttpStatusCode.BadRequest:
                        msg = $"更新失败:HttpStatusCode为{code},请检查【Android Package Name】以及【SecretKey】是否与开平后台一致";
                        break;
                    default:
                        msg = $"更新失败:HttpStatusCode为{code}";
                        break;
                }
            }
            else
            {
                msg = "请检查您的网络";
            }
            bool isOk = EditorUtility.DisplayDialog("配置更新", msg, "ok");
            if (isOk)
            {
                ReloadConfig();
                Selection.activeObject = VGameParams.Instance;
                AssetDatabase.Refresh();
            }
        }

        public static async Task<HttpResponseMessage> Download2()
        {
            if (string.IsNullOrEmpty(VGameParams.Instance.SecretKey)) return null;
            if (!Directory.Exists(SaveDir)) 
                Directory.CreateDirectory(SaveDir);
            EditorUtility.DisplayProgressBar("正在更新Android配置文件", "正在更新", 0.5f);
            var package = PlayerSettings.GetApplicationIdentifier(BuildTargetGroup.Android);
            HttpResponseMessage responseMessage = await LGEditorHttpNetwork.Download(VGameParams.Instance.SecretKey, package, SavePath);
            Debug.Log("下载Android 配置文件结束");
            EditorUtility.ClearProgressBar();
            return responseMessage;
        }
    }
}
#endif

