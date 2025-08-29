using ShineEngine;
using System;
using UnityEngine.Scripting;
using WeChatWASM;

[Preserve]
public class WXADhandle : IAdHandle
{
    bool isShowing = false;
    
    WXRewardedVideoAd videoad;
    Action<ResultData> _overFunc;

    public const string AD_UNIT = "adunit-e557698a365c3e18";
    public void init(Action<ResultData> over)
    {
        WXCreateRewardedVideoAdParam data = new WXCreateRewardedVideoAdParam();
    
        data.adUnitId = AD_UNIT;
        videoad = WX.CreateRewardedVideoAd(data);
        videoad.OnError(OnError);
        videoad.OnClose(OnClose);

        over(new ResultData());
    }

    public void onShow(int adPoint, Action showActon, Action<ResultData> overFunc)
    {

#if UNITY_EDITOR
        overFunc(new ResultData());
        return;
#endif

        if (isShowing) return;
        isShowing = true;
        _overFunc = overFunc;
        videoad.Show((response =>
            {
                showActon?.Invoke();
            })
            , (failed) => {
                videoad.Load((success) =>
                {
                    videoad.Show((response =>
                    {
                        showActon?.Invoke();
                    }), (err) =>
                    {
                        _err(err.errCode, err.errMsg);
                    });
                }, (err) =>
                {
                    _err(err.errCode, err.errMsg);
                });
            });
    }

    private void OnError(WXADErrorResponse r)
    {
        Ctrl.log("wxAd", "OnError", r.errCode, r.errMsg);
    }
    private void OnClose(WXRewardedVideoAdOnCloseResponse r)
    {
        isShowing = false;
        if (r.isEnded)
        {
            Ctrl.log("[GravityAnalyticsSDK.statAdFinish] 广告");
            _overFunc(new ResultData());
        }
        else
        {
            _err(1, "已取消广告播放");
        }
    }



    private void _err(int ErrorCode, string ErrorMsg)
    {
        isShowing = false;
        _overFunc(new ResultData()
        {
            code = ErrorCode,
            message = ErrorMsg
        });
    }

    public void onSoundUpdate()
    {
        
    }

    public void dispose()
    {
        
    }
}