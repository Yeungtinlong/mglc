using System;
using System.Collections.Generic;
using ShineEngine;
#if DY_MINI_GAME
using StarkSDKSpace;
#endif
using UnityEngine;
using UnityEngine.Scripting;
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
            
            
            
            overFunc?.Invoke(new ResultData());
        }

        public virtual string getDeviceID()
        {
            return SystemInfo.deviceUniqueIdentifier;
        }

        public bool isRootDevice()
        {
            return false;
        }
        
        public string getVersionType()
        {
            if (MainC.remoteConfig.isAuditing())
            {
                return "trial";
            }
            return "release";
        }
        
        public bool isTestStage()
        {
            Ctrl.log("DefaultGameSDK：MainC.remoteConfig.isAuditing()" + MainC.remoteConfig.isAuditing());
            if (MainC.remoteConfig.isAuditing())
            {
                return true;
            }

            return false;
        }
        
        public Action getPrivacyPolicyActon()
        {
            // 隐私政策
            return () =>
            {
                Wb.CoreManager.Instance.OpenPrivacyPolicy();
            };
        }

        public Action getUserAgreementAction()
        {
            // 用户协议
            return () =>
            {
                Wb.CoreManager.Instance.OpenUserAgreement();
            };
        }
        
    }
}