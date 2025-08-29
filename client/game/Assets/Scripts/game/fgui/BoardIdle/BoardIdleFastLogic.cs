
public partial class BoardIdleFastData : IShowData
{

}
public partial class BoardIdleFastLogic : BaseLogic
{
    public bool rewardFlag = false;
    
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        
        // 广告
        model.adComp.logic.initAD(GAdvertType.IdleQuick, adPlayOverFunc);
        
        // 资源
        model.resComp.onClick.Set(() =>
        {
            var evt = EventIdleData.create();
            evt.type = evt.fastReceiveType();
            evt.isAd = false;
            evt.dispatch(() =>
            {
                if (evt.code == ErrorCode.ERROR_CODE_OK)
                {
                    rewardFlag = true;
                    dispose();
                }
            });
        });
        
        // 关闭
        model.closeBtn.onClick.Set(dispose);
    }

    public override void onShow()
    {
        base.onShow();

        refreshUI();
    }

    /// <summary>
    /// 刷新界面
    /// </summary>
    public void refreshUI()
    {
        model.descLb.setTextParams(GConstant.idleQuickTime.ToString());
        
        var adResult = UserSystemUtils.getAdIdleQuickResult();
        if (adResult == 0)
        {
            addTimeOutFunc(dispose, 1);
            return;
        }

        model.stateController.selectedIndex = adResult == 1 ? 0 : 1;
        model.leftLb.visible = adResult == 2;
        if (adResult == 2)
        {
            var haveTimes = GameC.ad.haveTimes(GAdvertType.IdleQuick);
            model.leftLb.setTextParams(haveTimes.ToString());

            model.resComp.title = GAdvertTypeConfig.getG(GAdvertType.IdleQuick).price.ToString();
        }
    }

    /// <summary>
    /// 广告播放完成
    /// </summary>
    /// <param name="resultData"></param>
    public void adPlayOverFunc(AdResultData resultData)
    {
        if (resultData.resultData.code == 0)
        {
            var evt = EventIdleData.create();
            evt.type = evt.fastReceiveType();
            evt.isAd = true;
            evt.dispatch(() =>
            {
                if (evt.code == ErrorCode.ERROR_CODE_OK)
                {
                    rewardFlag = true;
                    dispose();
                }
            });
        }
    }

    public override void onDispose()
    {
        base.onDispose();

        if (!rewardFlag)
        {
            MainC.audio.playSound(AudioUtils.uiClickSound);    
        }
    }
}