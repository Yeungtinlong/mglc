using System;
using UnityEngine;

namespace ByteDance.Union
{
    public class VAndroidAd : VAbsAd
    {
        public override void PreloadAd(int adStyle)
        {
            var runnable = new AndroidJavaRunnable(() =>
            {
                try
                {
                    VAndroidAdObjectFactory.GetAdService()
                        .Call("preLoadAd", adStyle);
                }
                catch (Exception e)
                {
                    Log.E("Preload Ad exception " + e);
                }
            });
            LGAndroidCoreObjectFactory.GetActivity().Call("runOnUiThread", runnable);
        }

        public override void ShowAd(int type, string name, int amount, int adstyle, string rewardTip,
            Action<int, string> error, Action<int, string, int, int, string> success)
        {
            var runnable = new AndroidJavaRunnable(() =>
            {
                try
                {
                    AdShowCallback listener = new AdShowCallback(error, success);
                    VAndroidAdObjectFactory.GetAdService()
                        .Call("showAd", type, name, amount, adstyle, rewardTip, listener);
                }
                catch (Exception e)
                {
                    Log.E("Show Ad exception " + e);
                }
            });
            LGAndroidCoreObjectFactory.GetActivity().Call("runOnUiThread", runnable);
        }

        public override void ShowSplashAd(Action onAdClicked, Action onAdShow, Action onAdSkip, Action onAdClosed,
            Action<int, string> onAdShowFail,
            Action onJumpGamePage)
        {
            var runnable = new AndroidJavaRunnable(() =>
            {
                try
                {
                    SplashAdShowCallback listener = new SplashAdShowCallback(onAdClicked, onAdShow, onAdSkip,
                        onAdClosed, onAdShowFail, onJumpGamePage);
                    VAndroidAdObjectFactory.GetAdService()
                        .Call("showSplashAd", listener);
                }
                catch (Exception e)
                {
                    Log.E("Show Splash Ad exception " + e);
                }
            });
            LGAndroidCoreObjectFactory.GetActivity().Call("runOnUiThread", runnable);
        }

        public override void ShowBanner(int location, Action onAdClosed, Action onAdClicked,
            Action<VBannerAdResult> onAdShow, Action<int, string> onAdShowFail)
        {
            var runnable = new AndroidJavaRunnable(() =>
            {
                try
                {
                    BannerAdShowCallback listener =
                        new BannerAdShowCallback(onAdClosed, onAdClicked, onAdShow, onAdShowFail);
                    VAndroidAdObjectFactory.GetAdService()
                        .Call("showBanner", location, listener);
                }
                catch (Exception e)
                {
                    Log.E("Show Banner Ad exception " + e);
                }
            });
            LGAndroidCoreObjectFactory.GetActivity().Call("runOnUiThread", runnable);
        }

        public override void Dispose()
        {
        }

        private sealed class AdShowCallback : AndroidJavaProxy
        {
            /// <summary>
            /// 摸摸鱼广告播放失败，不应发放奖励.
            /// <param name="code">错误码</param>
            /// <param name="message">错误信息</param>
            /// </summary>
            private Action<int, string> _OnError;

            /// <summary>
            /// 摸摸鱼广告播放成功，应该发放奖励.
            /// </summary>
            /*
         <param name="type">奖励类型：道具 = 1，章节 = 2，对局 = 3，其他 = 4</param>
         <param name="name">奖励名称</param>
         <param name="amount">奖励数量：道具/其他-具体数量，章节-第几章，对局-第几局</param>
         <param name="adstyle"> Ad_Style，传入广告类型
                - 0：全屏激励：fullscreen_rewarded_ad
                - 4：小窗新插屏：popup_interstitial_ad
         <param name="rewardTip">奖励提示信息</param> CP可选填入活为空，例如“看视频后解锁下一章”等
         <param name="error">展示失败回调</param>
         <param name="success">展示成功回调</param>
          */
            private Action<int, string, int, int, string> _OnSuccess;

            public AdShowCallback(Action<int, string> error, Action<int, string, int, int, string> success) : base(
                VAndroidAdObjectFactory.Interface_Ad_Show_Callback)
            {
                _OnError = error;
                _OnSuccess = success;
            }

            public void onError(int code, string message)
            {
                if (_OnError != null)
                {
                    UnityDispatcher.PostTask(() => { _OnError.Invoke(code, message); });
                }
            }

            public void onSuccess(int type, string name, int amount, int adstyle, string rewardTip)
            {
                if (_OnSuccess != null)
                {
                    UnityDispatcher.PostTask(() => { _OnSuccess.Invoke(type, name, amount, adstyle, rewardTip); });
                }
            }
        }

        private sealed class SplashAdShowCallback : AndroidJavaProxy
        {
            private Action _onAdClicked;
            private Action _onAdShow;
            private Action _onAdSkip;
            private Action _onAdClosed;
            private Action<int, string> _onAdShowFail;
            private Action _onJumpGamePage;

            public SplashAdShowCallback(Action onAdClicked, Action onAdShow, Action onAdSkip, Action onAdClosed,
                Action<int, string> onAdShowFail,
                Action onJumpGamePage) : base(
                VAndroidAdObjectFactory.Interface_SplashAd_Show_Callback)
            {
                _onAdClicked = onAdClicked;
                _onAdShow = onAdShow;
                _onAdSkip = onAdSkip;
                _onAdClosed = onAdClosed;
                _onAdShowFail = onAdShowFail;
                _onJumpGamePage = onJumpGamePage;
            }

            public void onAdClicked()
            {
                if (_onAdClicked != null)
                {
                    UnityDispatcher.PostTask(() => { _onAdClicked.Invoke(); });
                }
            }

            public void onAdShow()
            {
                if (_onAdShow != null)
                {
                    UnityDispatcher.PostTask(() => { _onAdShow.Invoke(); });
                }
            }

            public void onAdSkip()
            {
                if (_onAdSkip != null)
                {
                    UnityDispatcher.PostTask(() => { _onAdSkip.Invoke(); });
                }
            }

            public void onAdClosed()
            {
                if (_onAdClosed != null)
                {
                    UnityDispatcher.PostTask(() => { _onAdClosed.Invoke(); });
                }
            }

            public void onAdShowFail(int code, string msg)
            {
                if (_onAdShowFail != null)
                {
                    UnityDispatcher.PostTask(() => { _onAdShowFail.Invoke(code, msg); });
                }
            }

            public void onJumpGamePage()
            {
                if (_onJumpGamePage != null)
                {
                    UnityDispatcher.PostTask(() => { _onJumpGamePage.Invoke(); });
                }
            }
        }

        private sealed class BannerAdShowCallback : AndroidJavaProxy
        {
            private Action _onAdClosed;
            private Action _onAdClicked;
            private Action<VBannerAdResult> _onAdShow;
            private Action<int, string> _onAdShowFail;

            public BannerAdShowCallback(Action onAdClosed, Action onAdClicked,
                Action<VBannerAdResult> onAdShow, Action<int, string> onAdShowFail) : base(
                VAndroidAdObjectFactory.Interface_BannerAd_Show_Callback)
            {
                _onAdClosed = onAdClosed;
                _onAdClicked = onAdClicked;
                _onAdShow = onAdShow;
                _onAdShowFail = onAdShowFail;
            }

            public void onAdClosed()
            {
                if (_onAdClosed != null)
                {
                    UnityDispatcher.PostTask(() => { _onAdClosed.Invoke(); });
                }
            }

            public void onAdClicked()
            {
                if (_onAdClicked != null)
                {
                    UnityDispatcher.PostTask(() => { _onAdClicked.Invoke(); });
                }
            }

            public void onAdShow(AndroidJavaObject bannerAd)
            {
                if (_onAdShow != null)
                {
                    UnityDispatcher.PostTask(() =>
                    {
                        _onAdShow.Invoke(VAndroidAdObjectFactory.ParseBannerAdResult(bannerAd));
                    });
                }
            }

            public void onAdShowFail(int code, string msg)
            {
                if (_onAdShowFail != null)
                {
                    UnityDispatcher.PostTask(() => { _onAdShowFail.Invoke(code, msg); });
                }
            }
        }
    }
}