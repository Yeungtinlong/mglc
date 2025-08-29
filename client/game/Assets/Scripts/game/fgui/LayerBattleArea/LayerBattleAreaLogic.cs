/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class LayerBattleAreaData : IShowData
{
    // 导航名称
    public string navName;
}

public partial class LayerBattleAreaLogic : BaseLogic
{
    
    // 动画地址
    public string aniUrl = "generated/unit/uiAnimation_guide_finger.prefab";
    
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        config.isNotFullScreen = true;
        // 返回
        model.backBtn.onClick.Set(dispose);
        // 战斗
        model.battleBtn.onClick.Set(() => { LayerBattleArrayLogic.show(); });
        // 章节奖励
        model.chapterBtn.onClick.Set(() =>
        {
            MainC.audio.playSound(AudioUtils.uiClickSound);
            BoardChapterRewardLogic.show();
        });
        
        // 点击任意地方关闭动画
        model.onClick.Set(() =>
        {
            var curAin = model.fingerAniComp.logic.getCurrentAnim();
            if (!string.IsNullOrEmpty(curAin))
            {
                model.fingerAniComp.logic.resetAnim();
            }
        });

        // 初始化红点
        initRedPoint();

        // 导航跳转过来的播放小手引导动画
        playerAin();
    }

    public override void onRefreshData()
    {
        base.onRefreshData();

        // 刷新红点
        refreshRedPoint();
        
        refreshInfo();
    }

    private void refreshInfo()
    {
        var placeId = AdventureSystemUtils.getAdvPalceId();
        var placeCfg = GAdventurePlaceConfig.getG(placeId);
        var chapterCfg = GAdventureChapterConfig.getG(placeCfg.chapter);
        model.areaLoader.url = chapterCfg.areaMap;
        model.titleComp.title = getChapterStr(chapterCfg.chapter);
        model.nameLb.text = chapterCfg.name;
    }

    private string getChapterStr(int chapter)
    {
        var chapterStr =  chapter switch
        {
            1 => "-",
            2 => "二",
            3 => "三",
            4 => "四",
            5 => "五",
            _ => ""
        } ;
        return $"第{chapterStr}章";
    }

    [BindSysEvent]
    public void onEventBattleResultData(EventBattleResultData evt)
    {
        refreshInfo();
    }

    /// <summary>
    /// 章节奖励
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    public void onChapterReward(EventChapterRewardData evt)
    {
        if (evt.isReceive())
        {
            model.chapterBtn.logic.refreshUI();
            refreshChapterRedPoint();
        }
    }
    
    /// <summary>
    /// 通过地点
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    public void onPassPlace(EventPassPlaceData evt)
    {
        model.chapterBtn.logic.refreshUI();
        refreshChapterRedPoint();
    }
    
    /// <summary>
    /// 巡逻
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    public void onIdle(EventIdleData evt)
    {
        if (evt.isReceiveType())
        {
            model.boxComp.logic.refreshUI();
            refreshIdleRedPoint();
        }
    }

    
    private void playerAin()
    {
        if (string.IsNullOrEmpty(showData.navName))
        {
            return;
        }
        
        var selectedIndex = showData.navName switch {"挂机奖励" => 1, "章节奖励" => 2, _ => 0};
        model.fingerAinController.selectedIndex = selectedIndex;
        // 播放小手动画
        var curAin = model.fingerAniComp.logic.getCurrentAnim();
        if (string.IsNullOrEmpty(curAin))
        {
            model.fingerAniComp.logic.bindAnim(aniUrl);
            model.fingerAniComp.logic.playAnim("uiAnimation_guide_finger", true);
        }
    }
}