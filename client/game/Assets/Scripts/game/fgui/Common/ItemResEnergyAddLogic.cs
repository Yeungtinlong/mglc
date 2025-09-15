

using ShineEngine;

public partial class ItemResEnergyAddLogic : ItemLogic
{
    // 最大体力
    public int energyMaxCount = UserSystemUtils.getEnergyMaxCount();

    // 倒计时剩余时间
    public long leftTime = 0;
    
    public override void onShow()
    {
        base.onShow();

        addIntervalFunc(dt =>
        {
            refreshCountdown(dt);
        }, 100);

        model.resComp.iconLoader.url = GItemConfig.getG(EnumResType.energy).icon1;
    }

    public override void onRefreshData()
    {
        base.onRefreshData();

        refreshUI();
    }
    
    /// <summary>
    /// 刷新界面
    /// </summary>
    public void refreshUI()
    {
        leftTime = UserSystemUtils.getEnergyLeftTime();
        
        // 刷新体力数
        refreshEnergyCount();
        
        // 倒计时
        refreshCountdown(0);
    }

    /// <summary>
    /// 刷新倒计时
    /// </summary>
    /// <param name="dt"></param>
    public void refreshCountdown(int dt)
    {
        var count = GPlayer.data.user.energyData.count;
        if (count >= energyMaxCount)
        {
            model.timeLb.visible = false;
            return;
        }
        
        model.timeLb.visible = true;

        leftTime -= dt;
        if (leftTime < 0)
        {
            leftTime = 0;
        }
        
        model.timeLb.text = stringTools.setSecondToMinuteString(leftTime / 1000);
    }

    /// <summary>
    /// 刷新体力
    /// </summary>
    public void refreshEnergyCount()
    {
        model.resComp.numLb.text = GPlayer.data.user.energyData.count + "/" + energyMaxCount;
    }

    [BindSysEvent]
    public void updateRes(EventResUpdateData evt)
    {
        if (evt.resId == EnumResType.energy)
        {
            refreshUI();
        }
    }
}