#if DY_MINI_GAME

using System;
using UnityEngine;
using StarkSDKSpace;
namespace Wb
{
    internal class InterstitialTt
    {
        private const string Tag = "DNSDK: AD InterstitialTt ";
        private StarkAdManager.InterstitialAd _mInterAdIns;

        /// <summary>
        /// 创建并播放插屏广告，在广告模块启动15s内不允许展示插屏广告，在任何地方调用API.GetStarkAdManager，就会启动广告模块
        /// 两个插屏广告展示间隔不能少于30s
        /// 插屏广告支持多实例。简单回调设置，插屏广告完成和错误的回调函数
        /// 插屏广告实例只支持展示一次，出现加载错误，或 展示成功，点击关闭按钮或视频广告外的其他地方，广告实例都会自动销毁。下一次需再次创建。
        /// 提供接口可以手动销毁
        /// 错误码由sdk传出，原因参考
        /// https://microapp.bytedance.com/docs/zh-CN/mini-game/develop/open-capacity/ads/tt-create-interstitial-ad
        /// </summary>
        /// <param name="interstitialAdId">	插屏广告位的adid </param>
        /// <param name="errCallback">广告错误回调，参数含义 errCode, errMsg 表明错误码和错误描述.</param>
        /// <param name="closeCallback">广告关闭回调.</param>
        /// <param name="loadedCallback">广告加载回调.</param>
        public InterstitialTt(string interstitialAdId, Action<int, string> errCallback = null, Action closeCallback = null, Action loadedCallback = null)
        {
            _mInterAdIns = StarkSDK.API.GetStarkAdManager().CreateInterstitialAd(interstitialAdId, 
                (errCode, errMsg) =>
            {
                errCallback?.Invoke(errCode, errMsg);
            }, () =>
            {
                Debug.Log(Tag + " 插屏广告关闭");
                closeCallback?.Invoke();
            }, (() =>
            {
                loadedCallback?.Invoke();
            }));
        }

        /// <summary>
        /// 显示
        /// </summary>
        public void Show()
        {
            AndroidUIManager.HideProgressPopup();
            Debug.Log(Tag + " 显示插屏AD");
            if (_mInterAdIns != null)
                _mInterAdIns.Show();
            else
            {
                Debug.Log(Tag + " 插屏AD未创建");
            }
        }

        /// <summary>
        /// 加载
        /// </summary>
        public void Load()
        {
            Debug.Log(Tag + " 加载插屏AD");
            if (_mInterAdIns != null)
                _mInterAdIns.Load();
            else
            {
                Debug.Log(Tag + " 插屏AD未创建");
            }
        }

        /// <summary>
        /// 是否已加载
        /// </summary>
        /// <returns></returns>
        public bool IsLoad()
        {
            Debug.Log(Tag + " 是否已加载插屏AD");
            if (_mInterAdIns != null)
                return _mInterAdIns.IsLoaded();
            else
            {
                Debug.Log(Tag + " 插屏AD未创建");
                return false;
            }
        }

        /// <summary>
        /// 销毁
        /// </summary>
        public void Destory()
        {
            Debug.Log(Tag + " 销毁插屏AD");
            _mInterAdIns?.Destory();
            _mInterAdIns = null;
        }

        /// <summary>
        /// 关闭
        /// </summary>
        public void Close()
        {
            Debug.Log(Tag + " 关闭插屏AD");
            Destory();
        }
    }
}
#endif