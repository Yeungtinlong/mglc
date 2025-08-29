using System;

namespace ByteDance.Union
{
    public class VAdService : Singeton<VAdService>
    {
        private VAbsAd _absAd;


        public VAdService()
        {
#if UNITY_EDITOR
            this._absAd = new VEditorAd();
#elif UNITY_ANDROID
            this._absAd = new VAndroidAd();
#elif UNITY_IOS
            this._absAd = new VEditorAd();
#endif
        }

        public void PreloadAd(int adStyle)
        {
            if (_absAd != null)
            {
                _absAd.PreloadAd(adStyle);
            }
        }

        public void ShowAd(int type, string name, int amount, int adstyle, string rewardTip,
            Action<int, string> error, Action<int, string, int, int, string> success)
        {
            if (_absAd != null)
            {
                _absAd.ShowAd(type, name, amount, adstyle, rewardTip, error, success);
            }
        }

        public void ShowSplashAd(Action onAdClicked, Action onAdShow, Action onAdSkip, Action onAdClosed,
            Action<int, string> onAdShowFail, Action onJumpGamePage)
        {
            if (_absAd != null)
            {
                _absAd.ShowSplashAd(onAdClicked, onAdShow, onAdSkip, onAdClosed, onAdShowFail, onJumpGamePage);
            }
        }

        public void ShowBanner(int location, Action onAdClosed, Action onAdClicked, Action<VBannerAdResult> onAdShow,
            Action<int, string> onAdShowFail)
        {
            if (_absAd != null)
            {
                _absAd.ShowBanner(location, onAdClosed, onAdClicked, onAdShow, onAdShowFail);
            }
        }

        public void Dispose()
        {
            if (_absAd != null)
            {
                _absAd.Dispose();
            }
        }
    }
}