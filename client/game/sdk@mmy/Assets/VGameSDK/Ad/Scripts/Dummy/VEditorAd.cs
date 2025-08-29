using System;

namespace ByteDance.Union
{
    public class VEditorAd : VAbsAd
    {
        public override void PreloadAd(int adStyle)
        {
        }

        public override void ShowAd(int type, string name, int amount, int adstyle, string rewardTip,
            Action<int, string> error, Action<int, string, int, int, string> success)
        {
        }

        public override void ShowSplashAd(Action onAdClicked, Action onAdShow, Action onAdSkip, Action onAdClosed,
            Action<int, string> onAdShowFail,
            Action onJumpGamePage)
        {
        }

        public override void ShowBanner(int location, Action onAdClosed, Action onAdClicked,
            Action<VBannerAdResult> onAdShow,
            Action<int, string> onAdShowFail)
        {
        }

        public override void Dispose()
        {
        }
    }
}