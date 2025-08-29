using System;
using ShineEngine;

public class IronSourceAD : IAdHandle
{
    public void init(Action<ResultData> over)
    {
        //检查集成有效性
        IronSource.Agent.validateIntegration();
        over(new ResultData()
        {
            code = ResultData.OK
        });
    }

    public void onSoundUpdate()
    {
    }

    public void onShow(int adPoint, Action showActon, Action<ResultData> overFunc)
    {
        //是否发奖
        bool isReward = false;
        IronSourceError sourceError = null;

        Action removeEvents = () => { };

        //奖励视频打开事件
        Action onRewardedVideoAdOpenedEvent = () => { showActon(); };

        //奖励视频广告奖励活动
        Action<IronSourcePlacement> onRewardedVideoAdRewardedEvent = (IronSourcePlacement ip) => { isReward = true; };

        //广告加载失败
        Action<IronSourceError> onRewardedVideoAdLoadFailedEvent = (IronSourceError ise) => { sourceError = ise; };

        //广告播放失败
        Action<IronSourceError> onRewardedVideoAdShowFailedEvent = (IronSourceError ise) => { sourceError = ise; };

        //奖励视频广告关闭事件
        Action onRewardedVideoAdClosedEvent = () =>
        {
            ResultData resultData = new ResultData();
            if (sourceError == null && isReward)
            {
                resultData.code = ResultData.OK;
            }
            else if (sourceError != null)
            {
                resultData.code = sourceError.getErrorCode();
                resultData.message = sourceError.getDescription() + "(" + sourceError.getCode() + ")";
            }
            else
            {
                resultData.code = -1;
                resultData.message = "未知错误";
            }

            overFunc(resultData);
            removeEvents();
        };

        //注册事件
        IronSourceEvents.onRewardedVideoAdOpenedEvent += onRewardedVideoAdOpenedEvent;
        IronSourceEvents.onRewardedVideoAdClosedEvent += onRewardedVideoAdClosedEvent;
        IronSourceEvents.onRewardedVideoAdRewardedEvent += onRewardedVideoAdRewardedEvent;
        IronSourceEvents.onRewardedVideoAdLoadFailedEvent += onRewardedVideoAdLoadFailedEvent;
        IronSourceEvents.onRewardedVideoAdShowFailedEvent += onRewardedVideoAdShowFailedEvent;

        //移除事件
        removeEvents = () =>
        {
            IronSourceEvents.onRewardedVideoAdOpenedEvent -= onRewardedVideoAdOpenedEvent;
            IronSourceEvents.onRewardedVideoAdClosedEvent -= onRewardedVideoAdClosedEvent;
            IronSourceEvents.onRewardedVideoAdRewardedEvent -= onRewardedVideoAdRewardedEvent;
            IronSourceEvents.onRewardedVideoAdLoadFailedEvent -= onRewardedVideoAdLoadFailedEvent;
            IronSourceEvents.onRewardedVideoAdShowFailedEvent -= onRewardedVideoAdShowFailedEvent;
        };

        IronSource.Agent.showRewardedVideo();
    }

    public void dispose()
    {
    }
}