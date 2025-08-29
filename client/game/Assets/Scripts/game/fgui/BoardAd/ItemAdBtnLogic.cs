using System;

public class AdResultData
{
    public ResultData resultData;

    public int playType;
}

public partial class ItemAdBtnLogic : ItemLogic
{
    /// <summary>
    /// 广告id
    /// </summary>
    private int _adType;

    /// <summary>
    /// 广告播放完成回调
    /// </summary>
    private Action<AdResultData> _playOverFunc;

    /// <summary>
    /// 初始化广告配置
    /// </summary>
    /// <param name="adType"></param>
    /// <param name="func"></param>
    public void initAD(int adType, Action<AdResultData> func)
    {
        _adType = adType;
        _playOverFunc = func;
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        model.onClick.Set(() =>
        {
            MainC.audio.playSound(AudioUtils.uiClickSound);
            showAd();
        });
    }

    public override void onShow()
    {
    }

    public override void onParseFromParent()
    {
    }

    public override void onDispose()
    {
    }

    /// <summary>
    /// 显示广告
    /// </summary>
    public void showAd()
    {
        if (!GameC.ad.isShowing)
        {
            GameC.ad.showAd(_adType, ((playType) =>
            {
                _playOverFunc(new AdResultData()
                {
                    resultData = new ResultData() {code = ResultData.OK},
                    playType = playType
                });
            }), (data =>
            {
                TopTextInfoLogic.show(new TopTextInfoData()
                {
                    info = data.message,
                });
            }));
        }
        else
        {
            TopTextInfoLogic.show(new TopTextInfoData()
            {
                info = "广告加载中...",
            });
        }
    }
}