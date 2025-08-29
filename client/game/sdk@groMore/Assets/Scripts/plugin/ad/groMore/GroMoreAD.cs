using System;
using System.Collections.Generic;
using System.Threading;
using ByteDance.Union;
using LitJson;
using ShineEngine;
using UnityEngine;

/// <summary>
/// groMore 广告对接
/// </summary>
public class GroMoreAD : IAdHandle
{
#if UNITY_ANDROID && !UNITY_EDITOR
    private AndroidJavaObject mAdManager;
#endif

    /// <summary>
    /// 展示出来回调
    /// </summary>
    private Action _showFunc = null;

    /// <summary>
    /// 广告回调
    /// </summary>
    private Action<ResultData> _overFunc = null;

    private int _adPoint = 0;

    /// <summary>
    /// 显示日志标记
    /// </summary>
    public static bool isShowLog = true;

    /// <summary>
    /// 加载中标记
    /// </summary>
    private bool isLoading = false;

    /// <summary>
    /// 是否已经缓冲完成
    /// </summary>
    public bool isLoaded = false;

    /// <summary>
    /// 是否加载完成直接播放
    /// </summary>
    private bool isLoadFinishPlay = false;

    /// <summary>
    /// 初始化
    /// </summary>
    /// <param name="over"></param>
    public void init(Action<ResultData> over)
    {
        if (isShowLog) Ctrl.log("[GroMoreAD.init] 开始初始化");

        ResultData result = new ResultData()
        {
            code = ResultData.OK
        };
        over(result);

        //测试
        // ABUAdSDK.LauchVisualDebugTool();

        //预加载
        cacheAd(false);

        SystemControl.applicationPauseFunc += b =>
        {
            if (!b)
            {
                //预加载
                cacheAd(false);
            }
        };
    }

    /// <summary>
    /// 显示回调
    /// </summary>
    /// <param name="adPoint"></param>
    /// <param name="overFunc"></param>
    public void onShow(int adPoint, Action showActon, Action<ResultData> overFunc)
    {
        Ctrl.log("[GROMORE] 开始播放 : " + adPoint);
        _showFunc = showActon;
        _overFunc = overFunc;
        _adPoint = adPoint;

// #if UNITY_EDITOR
        onPlayOver(new ResultData() {code = ResultData.OK});
        return;
// #endif

        if (GPlayer.data.user.adData.isFreeAd)
        {
            onPlayOver(new ResultData() {code = ResultData.OK});
            return;
        }

        if (isLoaded)
        {
            _onShow();
        }
        else
        {
            cacheAd(true);
        }
    }

    /// <summary>
    /// 缓冲广告
    /// </summary>
    private void cacheAd(bool isFinishPlay)
    {
        isLoadFinishPlay = isFinishPlay;
        try
        {
            if (isLoaded)
            {
                Ctrl.log("[GROMORE] cacheAD 加载中，直接完成 Thread:" + Thread.CurrentThread.ManagedThreadId);
                onLoadOver(new ResultData());
                return;
            }

            if (!isLoading)
            {
                isLoading = true;
                Ctrl.log("[GroMore] cacheAD 开始缓冲 Thread:" + Thread.CurrentThread.ManagedThreadId);
                loadRewardVideo();
            }
            else
            {
                Ctrl.log("[GroMore] cacheAD 已经在缓冲中，无需在此调用缓冲 Thread:" + Thread.CurrentThread.ManagedThreadId);
            }
        }
        catch (Exception e)
        {
            ResultData result = new ResultData();
            result.code = -1;
            result.message = "缓冲出现异常";
            Ctrl.errorLog(e.Message, e.StackTrace);
            onLoadOver(result);
        }
    }

    /// <summary>
    /// 每妙回调一次（非fixUpdate 不可依赖1秒这个时间计算逻辑）
    /// </summary>
    public void onSoundUpdate()
    {
    }

    public void dispose()
    {
    }

    private void _onShow()
    {
        isLoaded = false;
        Ctrl.log("[GROMORE] 加载完直接播放" + " Thread:" + Thread.CurrentThread.ManagedThreadId);
        try
        {
            // 设置已定义的场景
            Dictionary<string, object> ritSceneMap = new Dictionary<string, object>();
            ritSceneMap.Add(ABUConstantHelper.ABUShowExtroInfoKeySceneType,
                ABURitSceneType.ABURitSceneType_game_finish_rewards);
            ABURewardVideoAd.ShowRewardVideoAdWithRitScene(new RewardAdInteractionListener(this), ritSceneMap);
            Ctrl.log("[GROMORE] 广告播放接口调用完成" + " Thread:" + Thread.CurrentThread.ManagedThreadId);
            if (_showFunc != null)
            {
                TimeDriver.instance.callLater(_showFunc);
            }
        }
        catch (Exception e)
        {
            Ctrl.log("[GROMORE] _onShow 异常" + " Thread:" + Thread.CurrentThread.ManagedThreadId);
            onPlayOver(new ResultData() {code = -1, message = "播放出现异常"});
            Ctrl.errorLog(e.Message, e.StackTrace);
        }
    }

    /// <summary>
    /// 加载完成
    /// </summary>
    /// <param name="result"></param>
    /// <param name="rewardAd"></param>
    public void onLoadOver(ResultData result)
    {
        Ctrl.log("[GROMORE] 加载完成结果：" + JsonMapper.ToJson(result) + " Thread:" + Thread.CurrentThread.ManagedThreadId);
        isLoading = false;
        if (result.code != ResultData.OK)
        {
            try
            {
                _overFunc?.Invoke(result);
            }
            catch (Exception e)
            {
                Ctrl.errorLog(e.Message, e.StackTrace);
            }

            _overFunc = null;
            isLoaded = false;
        }
        else
        {
            Ctrl.log("[GROMORE] onLoadOver 标记加载完成" + " Thread:" + Thread.CurrentThread.ManagedThreadId);
            isLoaded = true;
            if (isLoadFinishPlay)
            {
                _onShow();
            }
        }

        isLoadFinishPlay = false;
    }

    /// <summary>
    /// 播放完成回调
    /// </summary>
    /// <param name="result"></param>
    public void onPlayOver(ResultData result)
    {
        Ctrl.log("[GROMORE] 播放结果1：" + JsonMapper.ToJson(result) + " Thread:" + Thread.CurrentThread.ManagedThreadId);
        ThreadControl.addMainFunc((() =>
        {
            try
            {
                _overFunc(result);
            }
            catch (Exception e)
            {
                Ctrl.errorLog(e.Message, e.StackTrace);
            }

            _overFunc = null;
            cacheAd(false);
        }));
    }

    private void loadRewardVideo()
    {
        Ctrl.log("[GROMORE] 开始加载" + " Thread:" + Thread.CurrentThread.ManagedThreadId);

#if UNITY_EDITOR
        onLoadOver(new ResultData());
        return;
#endif

        string unitID = "";
#if UNITY_IOS
        unitID = "947494078";
#else
        unitID = "947486257";
#endif

        var adSlot = new ABUAdUnit.Builder()
            .SetCodeId(unitID)
            .SetImageAcceptedSize(1080, 1920)
            .SetRewardName("金币") // 奖励的名称
            .SetRewardAmount(3) // 奖励的数量
            .SetUserID("user123") // 用户id,必传参数   只对穿山甲adn有效
            .SetMediaExtra("media_extra") // 附加参数，可选    只对穿山甲adn有效
            .SetExpressIfCan(false) // 加载模板需要设置为true 加载模板时需要设置为Yes
#if UNITY_ANDROID
            .SetTTVideoOption(getRewardVideoTTVideoOption())
#endif
            .Build();

        ABURewardVideoAd.LoadRewardVideoAd(adSlot, new RewardVideoAdListener(this));
    }

    private AndroidJavaObject getRewardVideoTTVideoOption()
    {
#if UNITY_ANDROID && !UNITY_EDITOR
        if (mAdManager == null)
        {
            mAdManager = ABUAdSDK.GetAdManager();
        }

        AndroidJavaObject ttVideoOption = mAdManager.Call<AndroidJavaObject>("getRewardTTVideoOption",true);
        return ttVideoOption;
#else
        return null;
#endif
    }
}