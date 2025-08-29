#if DY_MINI_GAME

using StarkSDKSpace;
using System;
using UnityEngine;
using UnityEngine.Experimental.GlobalIllumination;
using Wb.Extend;

namespace Wb
{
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
                    Log.Debug(" AD ", "激励视频不支持设置回调");
                }
            }
            else
            {
                closeCallback?.Invoke(false);
                errCallback?.Invoke(-1, "抖音版本太低不支持播放广告");
            }
        }
    }
}
#endif
