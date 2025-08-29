// using ByteDance.Union;
// using ShineEngine;
// using UnityEngine;
//
// namespace plugin.ad
// {
//     public class RewardAdInteractionListener : IRewardAdInteractionListener
//     {
//         private readonly GroMoreAD _adObj;
//
//         private bool isReward = false;
//
//         public RewardAdInteractionListener(GroMoreAD adObj)
//         {
//             this._adObj = adObj;
//         }
//
//         public void OnAdShow()
//         {
//             ThreadControl.addMainFunc((() =>
//             {
//                 if (GroMoreAD.isShowLog) Ctrl.log("[广告] rewardVideoAd show");
//             }));
//         }
//
//         public void OnAdVideoBarClick()
//         {
//             ThreadControl.addMainFunc((() => { if (GroMoreAD.isShowLog) Ctrl.log("[广告] rewardVideoAd bar click"); }));
//             //GroMoreAD.text = "rewardVideoAd bar click";
//         }
//
//         public void OnAdClose()
//         {
//             ThreadControl.addMainFunc((() => { if (GroMoreAD.isShowLog) Ctrl.log("[广告] rewardVideoAd close"); }));
//
//             var result = new ResultData();
//             if (isReward)
//             {
//                 result.code = ResultData.OK;
//             }
//             else
//             {
//                 result.code = -4;
//                 result.message = "验证失败";
//             }
//
//             _adObj.onPlayOver(result);
//         }
//
//         public void OnVideoSkip()
//         {
//             ThreadControl.addMainFunc((() =>
//             {
//                 if (GroMoreAD.isShowLog) Ctrl.log("[广告] rewardVideoAd skip");
//                 //GroMoreAD.text = "rewardVideoAd skip";
//                 if (!isReward)
//                 {
//                     _adObj.onPlayOver(new ResultData()
//                     {
//                         code = -2,
//                         message = "观看完整广告才可获得奖励"
//                     });
//                 }
//             }));
//         }
//
//
//         public void OnVideoComplete()
//         {
//             ThreadControl.addMainFunc((() =>
//             {
//                 if (GroMoreAD.isShowLog) Ctrl.log("[广告] rewardVideoAd complete");
//                 //GroMoreAD.text = "rewardVideoAd complete";
//             }));
//         }
//
//         public void OnVideoError()
//         {
//             ThreadControl.addMainFunc((() =>
//             {
//                 if (GroMoreAD.isShowLog) Ctrl.logError("[广告] rewardVideoAd error");
//                 //GroMoreAD.text = "rewardVideoAd error";
//                 _adObj.onPlayOver(new ResultData()
//                 {
//                     code = -3,
//                     message = "广告错误 OnVideoError"
//                 });
//             }));
//         }
//
//         public void OnRewardVerify(
//             bool rewardVerify, int rewardAmount, string rewardName)
//         {
//             ThreadControl.addMainFunc((() =>
//             {
//                 if (GroMoreAD.isShowLog) Ctrl.log("[广告] rewardVideoAd verify:" + rewardVerify + " amount:" + rewardAmount +
//                                                   " name:" + rewardName);
//                 //GroMoreAD.text =
//                 // "verify:" + rewardVerify + " amount:" + rewardAmount +
//                 // " name:" + rewardName;
//                 isReward = rewardVerify;
//             }));
//         }
//     }
// }

using ByteDance.Union;
using ShineEngine;

public class RewardAdInteractionListener : ABURewardAdInteractionCallback
{
    private GroMoreAD _adObj;

    private bool isReward;

    public RewardAdInteractionListener(GroMoreAD adObj)
    {
        this._adObj = adObj;
    }

    public void OnAdShow()
    {
    }

    public void OnViewRenderFail(int code, string message)
    {
        Ctrl.errorLog("[SDK] OnViewRenderFail"," code:" + code + ", errMsg:" + message);
        _adObj.onPlayOver(new ResultData()
        {
            code = code,
            message = message
        });
    }

    public void OnRewardVerifyFail()
    {
        Ctrl.errorLog("[SDK] OnRewardVerifyFail","验证失败");
        _adObj.onPlayOver(new ResultData()
        {
            code = -1,
            message = "验证失败"
        });
    }

    public void OnAdVideoBarClick()
    {
    }

    public void OnAdClose()
    {
        var result = new ResultData();
        if (isReward)
        {
            result.code = ResultData.OK;
        }
        else
        {
            result.code = -4;
            result.message = "验证失败";
        }

        _adObj.onPlayOver(result);
    }

    public void OnVideoComplete()
    {
    }

    public void OnVideoError(int errCode, string errMsg)
    {
        string logs = " < Unity Log > ..." + "play error code:" + errCode + ",errMsg:" + errMsg;
        Ctrl.errorLog("[SDK] OnVideoError", logs);
        if (GroMoreAD.isShowLog) Ctrl.errorLog("[广告] OnVideoError code:" + errCode + ", errMsg:" + errMsg);
        _adObj.onPlayOver(new ResultData()
        {
            code = errCode,
            message = errMsg
        });
    }

    public void OnRewardVerify(
        bool rewardVerify)
    {
        isReward = rewardVerify;
    }

    public void OnSkippedVideo()
    {
    }

    /// <summary>
    /// Ons the other rit  in waterfall occur filll error.Call back after show.
    /// fillFailMessageInfo:Json string whose outer layer is an array,and the array elements are dictionaries.
    /// The keys of Internal dictionary are the following:
    /// 1."mediation_rit": 广告代码位
    /// 2.@"adn_name": 属于哪家广告adn
    /// 3."error_message": 错误信息
    /// 4."error_code": 错误码
    /// </summary>
    public void OnWaterfallRitFillFail(string fillFailMessageInfo)
    {
        //聚合SDK提供单次waterfall请求后每个代码位的具体错误获取，提升开发者问题排查效率，帮助开发者及时解决线上问题。【当前仅iOS端支持】
        Ctrl.errorLog("[SDK] 聚合瀑布流详情：" , fillFailMessageInfo);
        // _adObj.onPlayOver(new ResultData()
        // {
        //     code = -3,
        //     message = fillFailMessageInfo
        // });
    }

    /// <summary>
    /// Fail to show ad.Now only for iOS.
    /// errcode 错误码
    /// errorMsg 错误描述
    /// </summary>
    public void OnAdShowFailed(int errcode, string errorMsg)
    {
        Ctrl.errorLog("[SDK] OnAdShowFailed","Errcode:" + errcode + ", errMsg:" + errorMsg);
        if (GroMoreAD.isShowLog) Ctrl.errorLog("[广告] OnAdShowFailed code:" + errcode + ", errMsg:" + errorMsg);
        _adObj.onPlayOver(new ResultData()
        {
            code = errcode,
            message = errorMsg
        });
    }
}