#if DY_MINI_GAME

using System;
using UnityEngine;
using StarkSDKSpace;

namespace Wb
{
    class BannerTt
    {
        private readonly string TAG = "DNSDK: AD BannerTt ";
        private string m_bannerAdId = "";
        private int m_adIntervals = 30;
        private StarkAdManager.BannerAd m_bannerAdIns = null;
        private StarkAdManager.BannerStyle m_style = new StarkAdManager.BannerStyle();
        private Action<int, string> m_errCallback = null;
        private Action m_loadedCallback = null;
        private Action<int, int> m_resizeCallback = null;

        //
        // 摘要:
        //     创建Banner广告，返回 BannerAd 实例。支持多实例，可以在一个页面下展示多个。也可以分页面展示 竖屏情况下，Banner广告接受的宽度范围是
        //     0.8*屏幕宽度，1.0*屏幕宽度。 横屏情况下，Banner广告接受的最小宽度是 128，最大宽度是 208。 开发者可以在这之间自由指定广告宽度。广告组件会自动等比例缩放素材。
        //     创建Banner示例后，要主动调用show来进行展示 错误码由sdk传出，原因参考 https://microapp.bytedance.com/docs/zh-CN/mini-game/develop/open-capacity/ads/ads-error-code-description/
        //
        // 参数:
        //   bannerAdId:
        //     banner广告位的adid
        //
        //   style:
        //     样式："style":{"top":0, "left":0, "width":320}} width 在竖屏下会被限制在 [0.8*ScreenWidth,1.0*ScreenWidth]，横屏下会被限制在[128,
        //     208]
        //
        //   adIntervals:
        //     广告自动刷新的间隔时间，单位为秒，参数值必须大于等于 30（该参数不传入时 Banner 广告不会自动刷新）.
        //
        //   errCallback:
        //     广告错误回调，参数表明错误码和错误描述.
        //
        //   loadedCallback:
        //     广告加载回调.
        //
        //   resizeCallback:
        //     广告样式改变回调，第一个参数是width.第二个参数是height.
        public BannerTt(string bannerAdId, int adIntervals = -1, StarkAdManager.BannerStyle style = null, Action<int, string> errCallback = null, Action loadedCallback = null, Action<int, int> resizeCallback = null)
        {
            Debug.Log(TAG + $"BannerTt - bannerAdId:{bannerAdId} adIntervals:{adIntervals}");
            m_bannerAdId = bannerAdId;
            m_style = style ?? DefaultStyle();
            m_adIntervals = adIntervals > 30 ? adIntervals : 30;
            m_errCallback = errCallback ?? OnError;
            m_loadedCallback = loadedCallback ?? OnLoad;
            m_resizeCallback = resizeCallback ?? OnResize;
            m_bannerAdIns = StarkSDK.API.GetStarkAdManager().CreateBannerAd(m_bannerAdId, m_style, m_adIntervals, m_errCallback, m_loadedCallback, m_resizeCallback);
        }

        private int Px2dp(int px)
        {
            return (int)(px * (160 / Screen.dpi));
        }

        private StarkAdManager.BannerStyle DefaultStyle()
        {
            Debug.Log(TAG + "DefaultStyle - 使用默认配置，底部显示banner");
            int width = 320;
            int sw = Px2dp(Screen.width);
            int sh = Px2dp(Screen.height);
            StarkAdManager.BannerStyle style = new StarkAdManager.BannerStyle
            {
                width = width,
                left = (sw - width)/ 2,
                top = sh - ((sw - width) / 16) * 9
            };
            return style;
        }

        public void Show()
        {
            if (m_bannerAdIns != null)
                m_bannerAdIns.Show();
        }

        public void Hide()
        {
            if (m_bannerAdIns != null)
                m_bannerAdIns.Hide();
        }

        public void Destory()
        {
            if (m_bannerAdIns != null)
            {
                m_bannerAdIns.Destory();
                m_bannerAdIns = null;
            }

            m_bannerAdId = "";
            m_adIntervals = 30;
            m_bannerAdIns = null;
            m_style = null;
            m_errCallback = null;
            m_loadedCallback = null;
            m_resizeCallback = null;
        }

        public void Close()
        {
            Destory();
        }

        public void ReSize(StarkAdManager.BannerStyle style)
        {
            if (m_bannerAdIns != null)
                m_bannerAdIns.ReSize(style);
        }

        public bool IsInvalid()
        {
            if (m_bannerAdIns != null)
               return m_bannerAdIns.IsInvalid();
            return false;
        }

        public void OnError(Action<int, string> errCallback)
        {
            m_errCallback = errCallback;
        }

        public void OnLoad(Action loadedCallback)
        {
            m_loadedCallback = loadedCallback;
        }

        public void OnResize(Action<int, int> resizeCallback)
        {
            m_resizeCallback = resizeCallback;
        }

        private void OnError(int iErrCode, string errMsg)
        {
            Debug.Log(TAG + $"OnBannerResize - iErrCode:{iErrCode} errMsg:{errMsg}");
            m_errCallback?.Invoke(iErrCode, errMsg);
        }

        private void OnLoad()
        {
            Debug.Log(TAG + "OnBannerLoaded - 加载成功");
            m_loadedCallback?.Invoke();
        }

        private void OnResize(int width, int height)
        {
            // Debug.Log(TAG + $"OnBannerResize - width:{width} height:{height}");
            m_resizeCallback?.Invoke(width, height);
        }
    }
}
#endif
