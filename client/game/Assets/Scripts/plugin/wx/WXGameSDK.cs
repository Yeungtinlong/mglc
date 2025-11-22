using System;
using System.Collections.Generic;
using ShineEngine;
#if DY_MINI_GAME
using StarkSDKSpace;
#endif
using UnityEngine;
using UnityEngine.Scripting;
using WeChatWASM;
using SystemInfo = UnityEngine.SystemInfo;
#if SHINE_SDK_DNSDK
using WeChatWASM;
#endif

namespace Shine
{
    [Preserve]
    public class WXGameSDK : IGameSDK
    {
        public static string TAG = "WXGameSDK";

        public void initSDK(Action<ResultData> overFunc)
        {
            Ctrl.log("[WXGameSDK] 初始化开始...");
#if UNITY_EDITOR
            overFunc(new ResultData());
            return;
#endif
#if SHINE_SDK_WECHATMINI
            WX.InitSDK((result) =>
            {
                Ctrl.log($"[WX.InitSDK] 初始化结果:{result}");
            });
            
            overFunc(new ResultData());
#endif
        }

        public virtual string getDeviceID()
        {
            return SystemInfo.deviceUniqueIdentifier;
        }

        public string getVersionType()
        {
            var envVersion = "trial";
#if !UNITY_EDITOR && (SHINE_SDK_WECHATMINI)
        envVersion = WX.GetAccountInfoSync()?.miniProgram?.envVersion;
#endif
            return envVersion;
        }

        public bool isTestStage()
        {
            bool isTest = false;
#if !UNITY_EDITOR && (SHINE_SDK_WECHATMINI)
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