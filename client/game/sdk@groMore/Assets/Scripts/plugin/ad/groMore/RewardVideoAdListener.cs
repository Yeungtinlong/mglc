// using System;
// using ByteDance.Union;
// using plugin.ad;
// using ShineEngine;
//
// public class RewardVideoAdListener : IRewardVideoAdListener
// {
//     private readonly GroMoreAD adObj;
//
//     public RewardVideoAdListener(GroMoreAD adObj)
//     {
//         this.adObj = adObj;
//     }
//
//     public void OnError(int code, string message)
//     {
//         ThreadControl.addMainFunc((() =>
//         {
//             if (GroMoreAD.isShowLog) Ctrl.errorLog("OnError: " + message);
//             adObj.onLoadOver(new ResultData()
//             {
//                 code = code, message = message
//             });
//         }));
//     }
//
//     public void OnRewardVideoAdLoad(RewardVideoAd ad)
//     {
//         ThreadControl.addMainFunc((() =>
//         {
//             adObj.onLoadOver(new ResultData()
//             {
//                 code = ResultData.OK
//             },ad);
//         }));
//     }
//
//     public void OnExpressRewardVideoAdLoad(ExpressRewardVideoAd ad)
//     {
//     }
//
//     public void OnRewardVideoCached()
//     {
//         ThreadControl.addMainFunc((() =>
//         {
//             if (GroMoreAD.isShowLog) Ctrl.log("OnRewardVideoCached");
//         }));
//     }
//
//     public void OnRewardVideoCached(RewardVideoAd ad)
//     {
//         ThreadControl.addMainFunc((() =>
//         {
//             if (GroMoreAD.isShowLog) Ctrl.log("OnRewardVideoCached RewardVideoAd ad");
//         }));
//     }
// }


using ByteDance.Union;
using ShineEngine;
using UnityEngine;

public class RewardVideoAdListener : ABURewardVideoAdCallback
{
    private GroMoreAD adObj;

    public RewardVideoAdListener(GroMoreAD example)
    {
        this.adObj = example;
    }

    public void OnError(int code, string message)
    {
        Ctrl.errorLog("[SDK] OnError","code:" + code + " message:" + message);
        if (code == 0)
        {
            code = -1;
        }
        adObj.onLoadOver(new ResultData()
        {
            code = code, message = message
        });
    }

    public void OnRewardVideoAdLoad(object ad)
    {
        adObj.onLoadOver(new ResultData()
        {
            code = ResultData.OK
        });
    }

    public void OnRewardVideoAdCached()
    {
    }
}