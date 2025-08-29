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
    public class DYGameSDK : IGameSDK
    {
        public static string TAG = "DYGameSDK";

        public void initSDK(Action<ResultData> overFunc)
        {
            Ctrl.log("[DYGameSDK] 初始化开始...");
#if UNITY_EDITOR
            overFunc?.Invoke(new ResultData());
            return;
#endif
            Wb.CoreManager.Instance.SetDebug(false);
            Debug.LogWarning("[DYGameSDK] 初始化开始...");
            Wb.CoreManager.Instance.DouYinInit("40208", "w6y94ealnobbxil094ypx9duisprgld5qywe4qxhqyxl6h6wvd",
                (ret, openId, userCode) =>
                {
                    Debug.LogWarning(TAG + " 初始化结束 ret:" + ret + ", openId:" + openId + ", userCode:" + userCode);
                    if (ret)
                    {
                        NativeUser nativeUser = new NativeUser();
                        nativeUser.openID = openId;
                        nativeUser.unionID = openId;
                        DnSDK.nativeUser = nativeUser;
                        overFunc?.Invoke(new ResultData());

                        StarkSDK.API.GetStarkAppLifeCycle().OnShowWithDict += objects =>
                        {
                            var str = JsonUtility.ToJson(objects);
                            Ctrl.log(TAG + "游戏进入前台:" + str);
                            var launchData = new DyLaunchData();
                            if (objects.TryGetValue("launchFrom", out var launchFrom))
                            {
                                launchData.launchFrom = (string)launchFrom;
                            }

                            if (objects.TryGetValue("location", out var location))
                            {
                                launchData.location = (string)location;
                            }

                            GameC.player.getData().syncData.dyLaunchData = launchData;
                        };
                    }
                    else
                    {
                        Debug.LogWarning(TAG + "DYGameSDK: 初始化失败 openId: " + openId + ", userCode: " + userCode);
                        var result = new ResultData();
                        result.code = -1;
                        overFunc?.Invoke(result);
                    }
                }, Wb.MiniPayRate.Shi);
        }

        public string getDeviceID()
        {
            return SystemInfo.deviceUniqueIdentifier;
        }

        public bool isRootDevice()
        {
            return false;
        }

        public string getVersionType()
        {
            var envVersion = "trial";
#if !UNITY_EDITOR && DY_MINI_GAME
        Debug.LogWarning("[抖音环境]" + StarkSDK.s_ContainerEnv.GetVersionType());
        envVersion = StarkSDK.s_ContainerEnv.GetVersionType() == VersionType.Release ? "release" : "trial";
#endif
            return envVersion;
        }

        public bool isTestStage()
        {
            bool isTest = false;
#if !UNITY_EDITOR && SHINE_SDK_DYSDK
            isTest = StarkSDK.s_ContainerEnv.GetVersionType() != VersionType.Release;
            Debug.Log("[GMainApp] 抖音小游戏 环境：" + StarkSDK.s_ContainerEnv.GetVersionType());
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