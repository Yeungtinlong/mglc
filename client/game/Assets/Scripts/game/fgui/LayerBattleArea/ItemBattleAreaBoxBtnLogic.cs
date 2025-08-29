using ShineEngine;

public partial class ItemBattleAreaBoxBtnLogic : ItemLogic
{
    public int count = 0;

    // 动画地址
    public string aniUrl = "generated/unit/uiAnimation_idleBox_{0}.prefab";
    public string curUrl;
    
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        
        model.onClick.Set(() =>
        {
            MainC.audio.playSound(AudioUtils.uiClickSound);
            BoardIdleLogic.show();
        });
    }

    public override void onRefreshData()
    {
        base.onRefreshData();

        refreshUI();
        
        addTimer();
    }

    /// <summary>
    /// 刷新界面
    /// </summary>
    public void refreshUI()
    {
        // 刷新时间
        refreshTimeUI();
        
        // 刷新进度
        refreshProUI();
    }
    
    /// <summary>
    /// 刷新巡逻时间
    /// </summary>
    public void refreshTimeUI()
    {
        var deltaTime = UserSystemUtils.getIdleTime();
        if (deltaTime >= GConstant.idleMaxTime * TimeUtils.hourTime)
        {
            model.timeLb.text = "奖励已满";
        }
        else
        {
            model.timeLb.text = stringTools.setSecondToHourString(deltaTime / 1000);
        }
    }

    /// <summary>
    /// 刷新进度
    /// </summary>
    public void refreshProUI()
    {
        var deltaTime = UserSystemUtils.getIdleTime();
        var tmpPro = deltaTime / (float)(GConstant.idleMaxTime * TimeUtils.hourTime);
        model.proImg.fillAmount = tmpPro;

        // 宝箱动画
        refreshBoxAniUI(tmpPro);
    }

    /// <summary>
    /// 刷新箱子动画
    /// </summary>
    public void refreshBoxAniUI(float tmpPro)
    {
        string aniNum;
        if (tmpPro <= 0.25)
        {
            aniNum = "1";
        }
        else if (tmpPro <= 0.5)
        {
            aniNum = "2";
        } 
        else if (tmpPro <= 0.75)
        {
            aniNum = "3";
        }
        else
        {
            aniNum = "4";
        }

        var tmpUrl = string.Format(aniUrl, aniNum);
        if (curUrl == null || !string.Equals(tmpUrl, curUrl))
        {
            curUrl = tmpUrl;
            model.boxAniController.selectedPage = string.Format("ani{0}", aniNum);
            model.boxAniComp.logic.bindAnim(tmpUrl);
            var tmpAniName = string.Format("uiAnimation_idleBox_{0}", aniNum);
            model.boxAniComp.logic.playAnim(tmpAniName, true);
        }
    }
    
    public void addTimer()
    {
        addIntervalFunc(dt =>
        {
            count += 1;

            // 每隔10秒刷新一次
            if (count % 60 == 0)
            {
                refreshProUI();
            }

            if (count % 5 == 0)
            {
                refreshTimeUI();    
            }
        });
    }
}