using System.Collections.Generic;
using System.Runtime.InteropServices;
using ShineEngine.LitJson;
using UnityEngine;

namespace P8SDKWeChat
{
    public partial class P8SDKManagerHandler
    {
        #region WXAdInit

        private Dictionary<string, WXAdInitOption> _wxAdInitOptions;

        [DllImport("__Internal")]
        public static extern void WXAdInit(string data, string callbackId);

        public void WXAdInit(WXAdInitOption option)
        {
#if UNITY_EDITOR
            Debug.LogWarning("P8SDKManagerHandler.WXAdInit，只在发布环境中有效。");
#else
            _wxAdInitOptions ??= new Dictionary<string, WXAdInitOption>();
            WXAdInitOption o = new WXAdInitOption()
            {
                rewardedVideoAdOption = new RewardedVideoAdOption()
                {
                    adSlot = option.rewardedVideoAdOption?.adSlot,
                    adUnitId = option.rewardedVideoAdOption?.adUnitId,
                    loadAdSuccessCallback = option.rewardedVideoAdOption?.loadAdSuccessCallback,
                    loadAdFailCallback = option.rewardedVideoAdOption?.loadAdFailCallback,
                },
                interstitialAdOption = new InterstitialAdOption()
                {
                    adUnitId = option.interstitialAdOption?.adUnitId,
                    adSlot = option.interstitialAdOption?.adSlot,
                },
                bannerAdOption = option.bannerAdOption ?? new BannerAdOption()
                {
                    adUnitId = option.bannerAdOption?.adUnitId,
                    adSlot = option.bannerAdOption?.adSlot,
                    height = option.bannerAdOption?.height ?? 0f,
                    width = option.bannerAdOption?.width ?? 0f,
                    left = option.bannerAdOption?.left ?? 0f,
                    top = option.bannerAdOption?.top ?? 0f,
                },
                customAdOption = new CustomAdOption()
                {
                    adUnitId = option.customAdOption?.adUnitId,
                    adSlot = option.customAdOption?.adSlot,
                    height = option.customAdOption?.height ?? 0f,
                    width = option.customAdOption?.width ?? 0f,
                    left = option.customAdOption?.left ?? 0f,
                    top = option.customAdOption?.top ?? 0f,
                },
            };
            string callbackId = P8Utils.GetCallbackId(_wxAdInitOptions);
            _wxAdInitOptions.Add(callbackId, o);

            string json = JsonMapper.ToJson(new
            {
                rewardedVideoAdOption = new
                {
                    adUnitId = o.rewardedVideoAdOption.adUnitId,
                    adSlot = o.rewardedVideoAdOption.adSlot,
                },
                interstitialAdOption = new
                {
                    adUnitId = o.interstitialAdOption.adUnitId,
                    adSlot = o.interstitialAdOption.adSlot,
                },
                bannerAdOption = new
                {
                    adUnitId = o.bannerAdOption.adUnitId,
                    left = o.bannerAdOption.left,
                    top = o.bannerAdOption.top,
                    width = o.bannerAdOption.width,
                    height = o.bannerAdOption.height,
                    adSlot = o.bannerAdOption.adSlot,
                },
                customAdOption = new
                {
                    adUnitId = o.customAdOption.adUnitId,
                    left = o.customAdOption.left,
                    top = o.customAdOption.top,
                    width = o.customAdOption.width,
                    height = o.customAdOption.height,
                    adSlot = o.customAdOption.adSlot,
                },
            });

            WXAdInit(json, callbackId);
#endif
        }

        public void WXAdInitCallback(string msg)
        {
            if (msg == null || _wxAdInitOptions == null)
                return;
            P8JSCallback p8JSCallback = JsonMapper.ToObject<P8JSCallback>(msg);
            if (!_wxAdInitOptions.ContainsKey(p8JSCallback.callbackId))
            {
                return;
            }

            WXAdInitOption option = _wxAdInitOptions[p8JSCallback.callbackId];
            switch (p8JSCallback.type)
            {
                case "success":
                {
                    option?.rewardedVideoAdOption?.loadAdSuccessCallback?.Invoke();
                    break;
                }
                case "fail":
                {
                    option?.rewardedVideoAdOption?.loadAdFailCallback(JsonMapper.ToObject<GeneralCallbackResult>(p8JSCallback.res));
                    break;
                }
            }

            _wxAdInitOptions.Remove(p8JSCallback.callbackId);
        }

        #endregion

        #region VideoAd

        private Dictionary<string, VideoAdShowOption> _videoAdShowOptions;

        [DllImport("__Internal")]
        public static extern void VideoAdShow(string data, string callbackId);

        public void VideoAdShow(VideoAdShowOption option)
        {
#if UNITY_EDITOR
            Debug.LogWarning("P8SDKManagerHandler.VideoAdShow，只在发布环境中有效，Editor中仅回调成功。");
            option.success?.Invoke();
#else
            _videoAdShowOptions ??= new Dictionary<string, VideoAdShowOption>();
            VideoAdShowOption videoAdShowOption = new VideoAdShowOption()
            {
                success = option.success,
                close = option.close,
                fail = option.fail,
                data = new VideoAdShowOption.Data()
                {
                    adPosition = option.data?.adPosition,
                },
            };
            string callbackId = P8Utils.GetCallbackId(_videoAdShowOptions);
            _videoAdShowOptions.Add(callbackId, videoAdShowOption);
            VideoAdShow(JsonMapper.ToJson(videoAdShowOption.data), callbackId);
#endif
        }

        public void VideoAdShowCallback(string msg)
        {
            if (msg == null || _videoAdShowOptions == null)
                return;

            P8JSCallback p8JSCallback = JsonMapper.ToObject<P8JSCallback>(msg);
            string callbackId = p8JSCallback.callbackId;
            if (!_videoAdShowOptions.ContainsKey(callbackId))
                return;

            VideoAdShowOption option = _videoAdShowOptions[callbackId];
            switch (p8JSCallback.type)
            {
                case "success":
                    option.success?.Invoke();
                    break;
                case "fail":
                    option.fail?.Invoke(JsonMapper.ToObject<VideoAdShowFailCallbackResult>(p8JSCallback.res));
                    break;
                case "close":
                    option.close?.Invoke();
                    break;
            }

            _videoAdShowOptions.Remove(callbackId);
        }

        #endregion

        #region SceneAd

        private Dictionary<string, SceneAdShowOption> _sceneAdShowOptions;

        [DllImport("__Internal")]
        public static extern void SceneAdShow(string data, string callbackId);

        public void SceneAdShow(SceneAdShowOption option)
        {
#if UNITY_EDITOR
            Debug.LogWarning("P8SDKManagerHandler.SceneAdShow，只在发布环境中有效，Editor中仅回调成功。");
            option.close?.Invoke();
#else
            _sceneAdShowOptions ??= new Dictionary<string, SceneAdShowOption>();
            SceneAdShowOption sceneAdShowOption = new SceneAdShowOption()
            {
                close = option.close,
                fail = option.fail,
                data = new SceneAdShowOption.Data()
                {
                    adPosition = option.data?.adPosition,
                },
            };
            string callbackId = P8Utils.GetCallbackId(_sceneAdShowOptions);
            _sceneAdShowOptions.Add(callbackId, sceneAdShowOption);
            SceneAdShow(JsonMapper.ToJson(sceneAdShowOption.data), callbackId);
#endif
        }

        public void SceneAdShowCallback(string msg)
        {
            if (msg == null || _sceneAdShowOptions == null)
                return;

            P8JSCallback p8JsCallback = JsonMapper.ToObject<P8JSCallback>(msg);
            if (!_sceneAdShowOptions.ContainsKey(p8JsCallback.callbackId))
                return;
            SceneAdShowOption option = _sceneAdShowOptions[p8JsCallback.callbackId];
            switch (p8JsCallback.type)
            {
                case "close":
                    option.close?.Invoke();
                    break;

                case "fail":
                    option.fail?.Invoke();
                    break;
            }

            _sceneAdShowOptions.Remove(p8JsCallback.callbackId);
        }

        #endregion

        #region BannerAd

        [DllImport("__Internal", EntryPoint = "BannerAdShow")]
        private static extern void BannerAdShow_Internal(string data);

        [DllImport("__Internal", EntryPoint = "BannerAdHide")]
        private static extern void BannerAdHide_Internal();

        public void BannerAdShow(BannerAdShowOption option = null)
        {
#if UNITY_EDITOR
            Debug.LogWarning("P8SDKManagerHandler.BannerAdShow，只在发布环境中有效。");
#else
            BannerAdShowOption bannerAdShowOption = new BannerAdShowOption()
            {
                adPosition = option?.adPosition,
            };
            BannerAdShow_Internal(JsonMapper.ToJson(bannerAdShowOption));
#endif
        }

        public void BannerAdHide()
        {
#if UNITY_EDITOR
            Debug.LogWarning("P8SDKManagerHandler.BannerAdHide，只在发布环境中有效。");
#else
            BannerAdHide_Internal();
#endif
        }

        #endregion

        #region CustomAd

        [DllImport("__Internal", EntryPoint = "CustomAdShow")]
        public static extern void CustomAdShow_Internal(string data);

        public void CustomAdShow(CustomAdShowOption option = null)
        {
#if UNITY_EDITOR
            Debug.LogWarning("P8SDKManagerHandler.CustomAdShow，只在发布环境中有效。");
#else
            CustomAdShowOption customAdShowOption = new CustomAdShowOption()
            {
                adPosition = option?.adPosition,
            };
            CustomAdShow_Internal(JsonMapper.ToJson(customAdShowOption));
#endif
        }

        [DllImport("__Internal", EntryPoint = "CustomAdHide")]
        public static extern void CustomAdHide_Internal();

        public void CustomAdHide()
        {
#if UNITY_EDITOR
            Debug.LogWarning("P8SDKManagerHandler.CustomAdHide，只在发布环境中有效。");
#else
            CustomAdHide_Internal();
#endif
        }

        [DllImport("__Internal", EntryPoint = "CustomAdOnClose")]
        public static extern void CustomAdOnClose_Internal(string callbackId);

        public void CustomAdOnClose(GeneralCompleteCallbackOption option)
        {
#if UNITY_EDITOR
            Debug.LogWarning("P8SDKManagerHandler.CustomAdOnClose，只在发布环境中有效。");
#else
            _generalCompleteCallbackOptions ??= new Dictionary<string, GeneralCompleteCallbackOption>();
            GeneralCompleteCallbackOption generalCompleteCallbackOption = new GeneralCompleteCallbackOption()
                { complete = option.complete, };

            string callbackId = P8Utils.GetCallbackId(_generalCompleteCallbackOptions);
            _generalCompleteCallbackOptions.Add(callbackId, generalCompleteCallbackOption);
            CustomAdOnClose_Internal(callbackId);
#endif
        }

        public void CustomAdOnCloseCallback(string msg)
        {
            if (msg == null || _generalCompleteCallbackOptions == null)
                return;

            P8JSCallback p8JSCallback = JsonMapper.ToObject<P8JSCallback>(msg);
            if (!_generalCompleteCallbackOptions.ContainsKey(p8JSCallback.callbackId))
                return;

            GeneralCompleteCallbackOption option = _generalCompleteCallbackOptions[p8JSCallback.callbackId];
            switch (p8JSCallback.type)
            {
                case "complete":
                    option.complete?.Invoke();
                    break;
            }

            _generalCompleteCallbackOptions.Remove(p8JSCallback.callbackId);
        }

        #endregion
    }
}