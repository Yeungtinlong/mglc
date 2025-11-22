using System;
using UnityEngine.Scripting;

namespace P8SDKWeChat
{
    [Preserve]
    public class RewardedVideoAdOption
    {
        /// <summary>
        /// 激励视频id
        /// </summary>
        public string adUnitId;

        /// <summary>
        /// 激励视频名称，在微信后台申请的广告位的名称。
        /// </summary>
        public string adSlot;
        
        /// <summary>
        /// 加载广告成功回调
        /// </summary>
        public Action loadAdSuccessCallback;

        /// <summary>
        /// 加载广告失败回调
        /// </summary>
        public Action<GeneralCallbackResult> loadAdFailCallback;
    }

    [Preserve]
    public class InterstitialAdOption
    {
        /// <summary>
        /// 插屏视频id
        /// </summary>
        public string adUnitId;

        /// <summary>
        /// 插屏视频名称，在微信后台申请的广告位的名称。
        /// </summary>
        public string adSlot;
    }

    [Preserve]
    public class BannerAdOption
    {
        public string adUnitId;
        public float left;
        public float top;
        public float width;
        public float height;

        /// <summary>
        /// banner广告名称，在微信后台申请的广告位的名称。
        /// </summary>
        public string adSlot;
    }

    [Preserve]
    public class CustomAdOption
    {
        public string adUnitId;
        public float left;
        public float top;
        public float width;
        public float height;

        /// <summary>
        /// 模版广告名称，在微信后台申请的广告位的名称。
        /// </summary>
        public string adSlot;
    }

    [Preserve]
    public class WXAdInitOption
    {
        /// <summary>
        /// 激励广告参数
        /// </summary>
        public RewardedVideoAdOption rewardedVideoAdOption = new RewardedVideoAdOption();

        /// <summary>
        /// 插屏广告参数
        /// </summary>
        public InterstitialAdOption interstitialAdOption = new InterstitialAdOption();

        /// <summary>
        /// banner广告参数 
        /// </summary>
        public BannerAdOption bannerAdOption = new BannerAdOption();

        /// <summary>
        /// 模版广告参数
        /// </summary>
        public CustomAdOption customAdOption = new CustomAdOption();
    }
}