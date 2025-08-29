#if KS_MINI_GAME
using System;
using com.kwai.mini.game;
using com.kwai.mini.game.ad;


namespace Wb
{
    internal class RewardedVideoKs
    {
        public static void Show(string sid, Action<ADCloseResult> closeCallback = null, Action<ADShowResult> errCallback = null, Action<ADShowResult> showCallback = null)
        {
            RewardVideoAd ad = KS.CreateRewardedVideoAd(sid);
            if (showCallback != null)
            {
                ad.Show(result =>
                {
                    showCallback(result);
                });
            }
            
            if (closeCallback != null)
            {
                ad.OnClose((result =>
                {
                    closeCallback(result);
                    ad.OnDestory();
                }));
            }
            
            if (errCallback != null)
            {
                ad.OnError(result =>
                {
                    errCallback(result);
                    ad.OnDestory();
                });
            }
        }
    }
}
#endif
