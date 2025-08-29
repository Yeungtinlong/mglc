#if DY_MINI_GAME
using System;
using Wb.Extend;
using StarkSDKSpace;
namespace Wb
{
        //
        // 摘要:
        //     广告的回调函数
        class VideoAdCallback : StarkAdManager.VideoAdCallback
        {
            private ADParam aDParam = null;
            private const string Tag = "AD";
            public VideoAdCallback(ADParam aDParam)
            {
                this.aDParam = aDParam;
            }
            
            public void OnError(int errCode, string errorMessage)
            {
                Log.Debug(Tag, $"OnError 广告失败 errCode = {errCode}, errorMessage = {errorMessage}");
                ReSetLoadStatus();
            }

            //
            // 摘要:
            //     广告关闭回调
            //
            // 参数:
            //   watchedTime:
            //     已播放时长.
            //
            //   effectiveTime:
            //     有效播放时长(超过此时长可以授予激励).
            //
            //   duration:
            //     视频总时长.
            public void OnVideoClose(int watchedTime, int effectiveTime, int duration)
            {
                Log.Debug(Tag, $"广告关闭回调 OnVideoClose watchedTime = {watchedTime}, effectiveTime = {effectiveTime}, duration = {duration}");
                ReSetLoadStatus();
                if(watchedTime >= effectiveTime)
                {
                    aDParam.adResult = 0;
                }
                aDParam.user_option = "" + Wb.Extend.WbPlayerPrefs.GetInt("isUserEcpm");
                TjManager.Instance.TJCustomEvent("ad_video_showed", aDParam.ToString());
                
                if (aDParam != null)
                {
                    var ret = aDParam.adResult == 0;
                    var val = new Wb.LitJson.JsonData
                    {
                        ["isEnded"] = ret ? "true" : "false",
                        ["adSourceType"] = aDParam.adSourceType,
                        ["adPos"] = aDParam.adName,
                        ["ecpm"] = aDParam.ecpm,
                        ["sid"] = aDParam.sid,
                        ["user_option"] = "" + Wb.Extend.WbPlayerPrefs.GetInt("isUserEcpm")
                    };
                    TjManager.Instance.TjSendVideoShowEvent(val.ToJson());
                }
            }

            //
            // 摘要:
            //     广告加载成功
            public void OnVideoLoaded()
            {
                Log.Debug(Tag, "OnVideoLoaded 广告开始展示上报~");
                aDParam.user_option = "" + Wb.Extend.WbPlayerPrefs.GetInt("isUserEcpm");
                TjManager.Instance.TJCustomEvent("ad_video_show", aDParam.ToString());
            }

            //
            // 摘要:
            //     广告开始播放
            public void OnVideoShow(long timestamp)
            {
                ReSetLoadStatus();
                // 抖音没有回调到这里2022/09/05 广告展示成功上报~
                Log.Debug(Tag, $"OnVideoShow 广告播放成功，Unity侧触发该回调时间不准确，具体触发Show的时间参考返回毫秒时间戳 timestamp = {timestamp}");
            }
            
            /// <summary>
            /// 重置加载状态
            /// </summary>
            private void ReSetLoadStatus()
            {
                //重置状态
                Log.Debug("AD", "VideoAdCallback 重置广告加载状态~");
                Data.isAdLoading = false;
                AndroidUIManager.HideProgressPopup();
                TimerTask.RemoveTaskByTarget("is_ad_loading");
            }
        }
    internal class RewardedVideoTt
    {
        //
        // 摘要:
        //     展示激励视频广告，在广告未加载时会发起异步请求，弱网情况下会进行重试。失败会调用errCallback 激励视频广告只支持一个实例，申请多个激励视频广告位是无效的
        //     简单回调设置，激励视频完成和错误的回调函数 与 SetVideoAdCallBack 不冲突，在结束时都会被调用到，会同时收到close和complete
        //     错误码由sdk传出，原因参考 https://bytedance.feishu.cn/docs/doccn1lAbZzMOqI5ueq1gCyPdcg#
        //     https://microapp.bytedance.com/docs/zh-CN/mini-game/develop/open-capacity/ads/ads-error-code-description/
        //     https://microapp.bytedance.com/docs/zh-CN/mini-app/develop/api/open-interface/ads/tt-create-interstitial-ad
        //     1004 可能是由于广告请求被限制了次数，需要跟广告投放沟通 如果需要更详细的回调信息，可使用 SetVideoAdCallBack
        //
        // 参数:
        //   videoAdid:
        //     广告aid.
        //
        //   closeCallback:
        //     视频广告关闭回调，参数含义 IsComplete,表明广告是否播放完成.
        //
        //   errCallback:
        //     视频广告错误回调，参数含义 errCode, errMsg 表明错误码和错误描述.
        //
        //   adCallback:
        //     视频广告详细过程回调，一般可以不关注.
        public static void Show(string sid, Action<bool> closeCallback = null, Action<int, string> errCallback = null, StarkAdManager.VideoAdCallback adCallback = null)
        {
            if (CanIUse.StarkAdManager.SetVideoAdCallBack == false)
            {
                Log.Debug("AD", "CanIUse.StarkAdManager.SetVideoAdCallBack == false");
                AndroidUIManager.HideProgressPopup();
            }
            if (CanIUse.StarkAdManager.ShowVideoAdWithId)
            {
                StarkSDK.API.GetStarkAdManager().ShowVideoAdWithId(sid,
                (bComplete) =>
                {
                    closeCallback?.Invoke(bComplete);
                },
                (iErrCode, errMsg) =>
                {
                    errCallback?.Invoke(iErrCode, errMsg);
                });
                if (adCallback == null) return;
                if (CanIUse.StarkAdManager.SetVideoAdCallBack)
                {
                    StarkSDK.API.GetStarkAdManager().SetVideoAdCallBack(adCallback);
                }
                else
                {
                    Log.Debug("AD", "激励视频不支持设置回调");
                }
            }
            else
            {
                ReSetLoadStatus();
                closeCallback?.Invoke(false);
                errCallback?.Invoke(-1, "抖音版本太低不支持播放广告");
            }
        }
        
        /// <summary>
        /// 激励视频再得
        /// </summary>
        /// <param name="sid">广告位id</param>
        /// <param name="multiton">是否开启再得广告模式（只支持安卓系统的抖音和抖音极速版）</param>
        /// <param name="multitonRewardMsg">再得广告的奖励文案，玩家每看完一个广告都会展示，如【再看1个获得xx】multiton为true时必填</param>
        /// <param name="multitonRewardTime">额外观看广告的次数，合法的数据范围为1-4，multiton为true时必填</param>
        /// <param name="progressTip">是否开启进度提醒，开启时广告文案为【再看N个获得xx】，关闭时为【 再看1个获得xx】。N表示玩家当前还需额外观看广告的次数</param>
        /// <param name="closeCallback">关闭回调</param>
        /// <param name="errCallback">错误回调</param>
        public static void Show(
            string sid,
            bool multiton,
            string[] multitonRewardMsg,
            int multitonRewardTime,
            bool progressTip,
            Action<bool, int> closeCallback = null,
            Action<int, string> errCallback = null)
        {
            if (CanIUse.StarkAdManager.ShowVideoAdWithId)
            {
                StarkSDK.API.GetStarkAdManager().ShowVideoAdWithId(sid, multiton, multitonRewardMsg, multitonRewardTime, progressTip,
                    (bComplete,num) =>
                    {
                        closeCallback?.Invoke(bComplete, num);
                    },
                    (iErrCode, errMsg) =>
                    {
                        errCallback?.Invoke(iErrCode, errMsg);
                    });
            }
            else
            {
                ReSetLoadStatus();
                closeCallback?.Invoke(false, 0);
                errCallback?.Invoke(-1, "抖音版本太低不支持播放广告");
            }
        }
        
        /// <summary>
        /// 重置加载状态
        /// </summary>
        private static void ReSetLoadStatus()
        {
            //重置状态
            Log.Debug("AD", "RewardedVideoTt 重置广告加载状态~");
            Data.isAdLoading = false;
            AndroidUIManager.HideProgressPopup();
            TimerTask.RemoveTaskByTarget("is_ad_loading");
        }
    }
}
#endif
