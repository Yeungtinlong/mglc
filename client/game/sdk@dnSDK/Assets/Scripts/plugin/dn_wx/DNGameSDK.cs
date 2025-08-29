using System;
using System.Collections.Generic;
using ShineEngine;
#if DY_MINI_GAME
using StarkSDKSpace;
#endif
using UnityEngine;
using UnityEngine.Scripting;
using SystemInfo = UnityEngine.SystemInfo;
#if SHINE_SDK_DNSDK
using WeChatWASM;
#endif

namespace Shine
{
    [Preserve]
    public class DNGameSDK : IGameSDK
    {
        public static string TAG = "DNGameSDK";

        public void initSDK(Action<ResultData> overFunc)
        {
            Ctrl.log("[DNGameSDK] 初始化开始...");
#if UNITY_EDITOR
            overFunc(new ResultData());
            return;
#endif
#if SHINE_SDK_DNSDK
            WX.InitSDK((result) =>
            {
                Ctrl.log($"[WX.InitSDK] 初始化结果:{result}");
            });
            Wb.CoreManager.Instance.MiniGameInit(
                "39694",
                "u5ls9ppasgdvd2kufyphbwc1a5su8l93p8y4yahcsw01050fa1",
                "",
                "",
                Wb.MiniPayRate.Shi,
                (ret, openId, userCode) =>
                {
                    Ctrl.log($"[DNSDK] 初始化返回结果 ret:{ret} openId:{openId} userCode:{userCode}");
                    Wb.TjManager.Instance.TJCustomEvent("app_loading_show");

                    if (!ret)
                    {
                        Debug.Log("[DNSDK] MiniGameInit 初始化失败");
                        WX.ShowModal(new ShowModalOption()
                        {
                            title = "提⽰", content = "SDK初始化失败，请重启！", success = (res) => { WX.RestartMiniProgram(null); }
                        });
                    }
                    else
                    {
                        overFunc(new ResultData());
                    }
                });
#endif
        }

        public virtual string getDeviceID()
        {
            return SystemInfo.deviceUniqueIdentifier;
        }

        public string getVersionType()
        {
            var envVersion = "trial";
#if !UNITY_EDITOR && (SHINE_SDK_WECHATMINI || SHINE_SDK_DNSDK)
        envVersion = WX.GetAccountInfoSync()?.miniProgram?.envVersion;
#endif
            return envVersion;
        }

        public bool isTestStage()
        {
            bool isTest = false;
#if !UNITY_EDITOR && (SHINE_SDK_WECHATMINI || SHINE_SDK_DNSDK)
            isTest = WX.GetAccountInfoSync().miniProgram.envVersion != "release";
            Debug.Log("[DNGameSDK] 微信小游戏 环境：" + WX.GetAccountInfoSync().miniProgram.envVersion);
#endif
            return isTest;
        }

        public Action getPrivacyPolicyActon()
        {
            return null;
        }

        public Action getUserAgreementAction()
        {
            return null;
        }
    }
}