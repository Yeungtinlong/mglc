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
    public class DefaultGameSDK : IGameSDK
    {
        public static string TAG = "DefaultGameSDK";

        public void initSDK(Action<ResultData> overFunc)
        {
            Ctrl.log("[DefaultGameSDK] 初始化开始...");
            overFunc?.Invoke(new ResultData());
        }

        public virtual string getDeviceID()
        {
            if (MainC.save.hasKey("deviceUniqueIdentifier"))
            {
                return MainC.save.getString("deviceUniqueIdentifier");
            }

            string deviceID = SystemInfo.deviceUniqueIdentifier;
            MainC.save.setString("deviceUniqueIdentifier", deviceID);
            
            return deviceID;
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
            return null;
        }

        public Action getUserAgreementAction()
        {
            return null;
        }
    }
}