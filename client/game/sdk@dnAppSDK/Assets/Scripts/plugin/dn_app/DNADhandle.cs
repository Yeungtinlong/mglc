using System;
using System.Collections.Generic;
using System.Threading;
using LitJson;
using ShineEngine;
using UnityEngine;

/// <summary>
/// groMore 广告对接
/// </summary>
public class DNADhandle : IAdHandle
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
        if (isShowLog) Ctrl.log("[DNADhandle.init] 开始初始化");

        ResultData result = new ResultData()
        {
            code = ResultData.OK
        };
        over(result);
    }

    /// <summary>
    /// 显示回调
    /// </summary>
    /// <param name="adPoint"></param>
    /// <param name="overFunc"></param>
    public void onShow(int adPoint, Action showActon, Action<ResultData> overFunc)
    {
        Ctrl.log("[DNADhandle] 开始播放 : " + adPoint);
        _showFunc = showActon;
        _overFunc = overFunc;
        _adPoint = adPoint;

#if UNITY_EDITOR
        onPlayOver(new ResultData() {code = ResultData.OK});
        return;
#endif
        
        Wb.ADManager.Instance.OpenAd(adPoint.ToString(), (result, resultParam) =>
        {
            if (result == Wb.ADResult.NotReady)
            {
                Debug.Log("广告未准备好~");
                onPlayOver(new ResultData() {code = -1,message = "广告未准备好"});
            }
            else if (result == Wb.ADResult.Success)
            {
                Debug.Log(resultParam.ToString());
                Debug.Log("广告打开成功~");
                onPlayOver(new ResultData() {code = ResultData.OK});
            }
            else
            {
                Debug.Log(resultParam.ToString());
                Debug.Log("广告打开失败~");
                onPlayOver(new ResultData() {code = -1,message = "奖励获取失败"});
            }
        });
        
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
        }));
    }

   
}