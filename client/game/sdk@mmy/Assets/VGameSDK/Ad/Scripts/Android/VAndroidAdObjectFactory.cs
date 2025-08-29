using UnityEngine;

#if UNITY_ANDROID

namespace ByteDance.Union
{
    public class VAndroidAdObjectFactory
    {
        // 获取 Android 原生实现 Ad 入口
        public static readonly AndroidJavaClass VAdManager =
            new AndroidJavaClass("com.ss.union.game.sdk.v.ad.VGameAd");

        // 摸摸鱼广告展示回调
        public const string Interface_Ad_Show_Callback =
            "com.ss.union.game.sdk.v.ad.callback.IAdListener";

        // 摸摸鱼开屏广告展示回调
        public const string Interface_SplashAd_Show_Callback =
            "com.ss.union.game.sdk.v.ad.callback.ISplashListener";

        // 摸摸鱼Banner广告展示回调
        public const string Interface_BannerAd_Show_Callback =
            "com.ss.union.game.sdk.v.ad.callback.IBannerListener";

        public static AndroidJavaObject GetAdService()
        {
            return VAdManager.CallStatic<AndroidJavaObject>("getAdService");
        }

        public static VBannerAdResult ParseBannerAdResult(AndroidJavaObject androidJavaObject)
        {
            if (androidJavaObject == null)
            {
                return null;
            }

            VBannerAdResult result = new VBannerAdResult(androidJavaObject);
            result.Loaction = androidJavaObject.Get<int>("location");
            result.RequestId = androidJavaObject.Get<string>("requestId");
            
            return result;
        }
    }
}
#endif