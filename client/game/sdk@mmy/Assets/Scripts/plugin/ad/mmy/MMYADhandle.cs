using System;
using ByteDance.Union;
using LitJson;
using ShineEngine;

public class MMYADhandle : IAdHandle
{
    private static bool isShowLog = true;

    public void init(Action<ResultData> over)
    {
        VGameCore.Init((info =>
        {
            if (isShowLog) Ctrl.log("[MMYADhandle] 初始化完成 :" + JsonMapper.ToJson(info));
            over(new ResultData());
        }), ((code, message) =>
        {
            if (isShowLog) Ctrl.log("[MMYADhandle] 初始化失败 code:" + code + " message:" + message);
            over(new ResultData()
            {
                code = code,
                message = message
            });
        }));
    }

    public void onShow(int adPoint, Action showActon, Action<ResultData> overFunc)
    {
        // 奖励类型：道具 = 1，章节 = 2，对局 = 3，其他 = 4
        int rewardType = 1;
        // 奖励名称
        string rewardName = "我是奖励名称";
        // 奖励数量：道具/其他-具体数量，章节-第⼏章，对局-第⼏局
        int rewardAmount = 1;
        /* Ad_Style，传⼊⼴告类型
         * - 0：全屏激励：fullscreen_rewarded_ad
         * - 1：⼩窗信息流：popup_feed_ad
         * - 3：⼩窗激励：popup_rewarded_ad
         * - 4：⼩窗新插屏：popup_interstitial_ad
         */
        int adStyle = 0;
        //提示信息 默认如下, CP可填⼊，例如“看视频后解锁下⼀章”，“看视频后解锁该道具”，“看视频后解锁获得多倍奖励”等等
        string rewardTip = "看视频解锁";
        // 摸摸⻥⼴告播放失败回调
        Action<int, string> errorListener = (ErrorCode, ErrorMsg) =>
        {
            // "播放⼴告失败，错误码 = " + ErrorCode + " 错误消息 = " + ErrorMsg
            if (ErrorCode == 0)
            {
                ErrorCode = -1;
            }

            overFunc(new ResultData()
            {
                code = ErrorCode,
                message = ErrorMsg
            });
        };
        // 摸摸⻥⼴告播放成功回调，发放奖励
        Action<int, string, int, int, string> successListener =
            (RewardType, RewardName, RewardAmount, AdStyle, RewardTip) =>
            {
                // "播放⼴告成功，发放奖励。类型 = " + RewardType + " 奖励名称 = " + RewardName + " 奖励数量 = " + RewardAmount
                overFunc(new ResultData());
            };
        VGameAd.AdService().ShowAd(rewardType, rewardName, rewardAmount, adStyle, rewardTip, errorListener,
            successListener);
    }

    public void onSoundUpdate()
    {
    }

    public void dispose()
    {
    }
}