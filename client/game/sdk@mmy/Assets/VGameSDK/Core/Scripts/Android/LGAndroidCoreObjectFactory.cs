#if UNITY_ANDROID

using UnityEngine;

namespace ByteDance.Union
{
    /// <summary>
    /// Core 模块 Object Factory
    /// </summary>
    public static class LGAndroidCoreObjectFactory
    {
        // 获取 Android 原生实现 Core 入口
        public static readonly AndroidJavaClass
            LGSDKCore = new AndroidJavaClass("com.ss.union.game.sdk.v.core.VGameCore");

        // 通用header参数
        public static readonly AndroidJavaClass LGLogHeaderManager =
            new AndroidJavaClass("com.ss.union.game.sdk.core.applog.header.AppLogHeaderHelper");

        // 初始化回调
        public const string Interface_Init_Callback = "com.ss.union.game.sdk.core.init.callback.LGSdkInitCallback";
        
        // deepLink回调.
        public const string Interface_DeepLink_Callback = "com.ss.union.game.sdk.core.valueAdded.callback.IDeeplinkInnerCallback";

        // 实名回调
        public const string Interface_RealName_Callback =
            "com.ss.union.game.sdk.core.realName.callback.LGRealNameCallback";

        // 防沉迷全局回调
        public const string Interface_AntiAddiction_Global_Callback =
            "com.ss.union.game.sdk.core.antiAddiction.callback.LGAntiAddictionGlobalCallback";

        /// <summary>
        /// 获取debug服务.
        /// </summary>
        /// <returns></returns>
        public static AndroidJavaObject GetDebugService()
        {
            return LGSDKCore.CallStatic<AndroidJavaObject>("getDebugService");
        }

        /// <summary>
        /// 获取增值服务.
        /// </summary>
        /// <returns></returns>
        public static AndroidJavaObject GetAddedService()
        {
            return LGSDKCore.CallStatic<AndroidJavaObject>("getAddedService");
        }

        /// <summary>
        /// 聚合广告管理类.
        /// </summary>
        /// <returns></returns>
        public static AndroidJavaObject GetMediationAdService()
        {
            return LGSDKCore.CallStatic<AndroidJavaObject>("getMediationAdService");
        }


        // UnityPlayerActivity
        private static AndroidJavaObject activity;

        /// <summary>
        /// Gets the unity main activity.
        /// </summary>
        /// <returns>Activity .</returns>
        public static AndroidJavaObject GetActivity()
        {
            if (activity == null)
            {
                var unityPlayer = new AndroidJavaClass(
                    "com.unity3d.player.UnityPlayer");
                Debug.Log("unityPlayer:" + unityPlayer);
                activity = unityPlayer.GetStatic<AndroidJavaObject>(
                    "currentActivity");
                Debug.Log("unityPlayer activity:" + activity);
            }

            return activity;
        }
    }
}
#endif