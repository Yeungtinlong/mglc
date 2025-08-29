using System;

namespace ByteDance.Union
{
    /// <summary>
    /// 摸摸鱼广告模块抽象接口
    /// </summary>
    public abstract class VAbsAd : IDisposable
    {
        /// <summary>
        /// 请求预加载摸摸鱼广告
        /// </summary>
        /// <param name="adStyle">
        /// Ad_Style，传入广告类型
        /// - 0：全屏激励：fullscreen_rewarded_ad
        /// - 4：小窗新插屏：popup_interstitial_ad
        /// </param>
        public abstract void PreloadAd(int adStyle);
        
        /// <summary>
        /// 请求展示摸摸鱼广告
        /// </summary>
        /*
         <param name="type">奖励类型：道具 = 1，章节 = 2，对局 = 3，其他 = 4</param>
         <param name="name">奖励名称</param>
         <param name="amount">奖励数量：道具/其他-具体数量，章节-第几章，对局-第几局</param>
         <param name="adstyle"> Ad_Style，传入广告类型
                - 0：全屏激励：fullscreen_rewarded_ad
                - 1：小窗信息流：popup_feed_ad 1431版本废弃
                - 3：小窗激励：popup_rewarded_ad 1431版本废弃
                - 4：小窗新插屏：popup_interstitial_ad</param>
         <param name="rewardTip">奖励提示信息,CP可选填入活为空，例如“看视频后解锁下一章”等</param>
         <param name="error">展示失败回调</param>
         <param name="success">展示成功回调</param>
          */
        public abstract void ShowAd(int type, string name, int amount, int adstyle, string rewardTip,
            Action<int, string> error,
            Action<int, string, int, int, string> success);

        /// <summary>
        /// 请求展示开屏广告
        /// </summary>
        /// <param name="onAdClicked">开屏广告被点击回调</param>
        /// <param name="onAdShow">开屏广告展示回调</param>
        /// <param name="onAdSkip">开屏广告点击跳过回调</param>
        /// <param name="onAdClosed">开屏广告关闭回调</param>
        /// <param name="onAdShowFail">开屏广告展示失败回调</param>
        /// <param name="onJumpGamePage">游戏需要在此回调跳转到游戏主界面</param>
        public abstract void ShowSplashAd(Action onAdClicked, Action onAdShow, Action onAdSkip, Action onAdClosed,
            Action<int, string> onAdShowFail, Action onJumpGamePage);


        /// <summary>
        /// 请求展示banner广告
        /// </summary>
        /// <param name="location">banner广告位置，0：屏幕下方；1：屏幕上方</param>
        /// <param name="onAdClosed">banner广告关闭回调</param>
        /// <param name="onAdClicked">banner广告被点击回调</param>
        /// <param name="onAdShow">banner广告展示回调</param>
        /// <param name="onAdShowFail">banner广告展示失败回调</param>
        public abstract void ShowBanner(int location, Action onAdClosed, Action onAdClicked,
            Action<VBannerAdResult> onAdShow,
            Action<int, string> onAdShowFail);

        public abstract void Dispose();
    }
}