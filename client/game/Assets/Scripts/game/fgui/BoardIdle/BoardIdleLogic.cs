public partial class BoardIdleData : IShowData
{

}
public partial class BoardIdleLogic : BaseLogic
{
    public int count = 0;

    // 是否领取奖励
    public bool rewardCloseFlag = false; 
    
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        
        // 关闭
        model.closeBtn.onClick.Set(dispose);
        
        // 领取
        model.okBtn.onClick.Set(() =>
        {
            var idleEvt = EventIdleData.create();
            idleEvt.type = idleEvt.receiveType();
            idleEvt.dispatch(() =>
            {
                if (idleEvt.code == ErrorCode.ERROR_CODE_OK)
                {
                    rewardCloseFlag = true;
                    dispose();
                }
                else
                {
                    MainC.audio.playSound(AudioUtils.uiClickSound);
                }
            });
        });
        
        // 快速领取
        model.quickBtn.onClick.Set(() =>
        {
            MainC.audio.playSound(AudioUtils.uiClickSound);
            var adResult = UserSystemUtils.getAdIdleQuickResult();
            if (adResult == 0)
            {
                TopTextInfoLogic.show("今日快速巡逻次数已用完");
                return;
            }

            BoardIdleFastLogic.show();
        });
    }

    public override void onRefreshData()
    {
        base.onRefreshData();

        refreshUI();

        model.maxTimeLb.text = GConstant.idleMaxTime + "小时";
        
        addTimer();
    }
    
    /// <summary>
    /// 刷新界面
    /// </summary>
    public void refreshUI()
    {
        // 刷新奖励
        refreshRewardUI();

        // 刷新倒计时
        refreshTimeUI();
    }

    /// <summary>
    /// 刷新奖励界面
    /// </summary>
    public void refreshRewardUI()
    {
        var rewardList = UserSystemUtils.getTmpIdleRewardTotalList();
        rewardList = ResSystemUtils.mergeRewardList(rewardList);
        
        model.rewardList.itemRenderer = (index, item) =>
        {
            var itemRes = item as ItemRes;
            itemRes.logic.refreshRewardUI(rewardList[index]);
        };
        model.rewardList.numItems = rewardList.Count;
    }

    /// <summary>
    /// 刷新巡逻时间
    /// </summary>
    public void refreshTimeUI()
    {
        var deltaTime = UserSystemUtils.getIdleTime();
        model.timeLb.text = stringTools.setSecondToHourString(deltaTime / 1000);
    }

    /// <summary>
    /// 添加个定时器
    /// </summary>
    public void addTimer()
    {
        addIntervalFunc((dt) =>
        {
            count += 1;
            
            // 奖励每隔5秒刷新一次
            if (count % 60 == 0)
            {
                refreshRewardUI(); 
            }
            
            if (count % 5 == 0)
            {
                refreshTimeUI();    
            }
        });
    }

    public override void onDispose()
    {
        base.onDispose();

        if (!rewardCloseFlag)
        {
            MainC.audio.playSound(AudioUtils.uiClickSound);    
        }
    }
}