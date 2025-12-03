using System;

public partial class LayerMainData : IShowData
{

}
public partial class LayerMainLogic : BaseLogic
{
    private static LayerMainLogic _logic;
    public static LayerMainLogic logic => _logic;
    
    public override void onShow()
    {
        base.onShow();
        _logic = this;
        
        config.isCenter = true;
        config.isNotFullScreen = false;
        
        DYBattleData.shareData().ui2SceneAction?.Invoke(new UI2SceneParam()
        {
            type = UI2SceneType.enterGame
        });

        addTimeOutFunc(() =>
        {
            initRewardPosY = model.contentComp.rewardInfoComp.y;
        }, 500);
        
        // 战斗场景2UI
        DYBattleData.shareData().scene2MainUIAction = handleScene2UI;

        // 显示战斗
        enterGameUI();
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();

        // 资源
        onResBindUIEvent();
        
        // 功能按钮
        onFuncBtnBindUIEvent();
        
        // 章节
        onChapterBindUIEvent();
        
        // 测试
        onTestBindUIEvent();
    }

    public override void onRefreshData()
    {
        base.onRefreshData();

        // 刷新资源
        refreshResUI();
        
        // 章节
        refreshChapterUI();
        
        playEntryChapterAni();
    }

    public void hideHandle()
    {
        hideEntryAniItem();
    }

    /// <summary>
    /// 直接进入战斗场景
    /// </summary>
    public void enterGameUI()
    {
        DYBattleData.shareData().battleMode = EnumBattleMode.level;
        DYBattleData.shareData().ui2SceneAction?.Invoke(new UI2SceneParam()
        {
            type = UI2SceneType.startBattle
        });
    }

    /// <summary>
    /// 进入战斗场景
    /// </summary>
    public void enterGameUIWithLoading(Action beforeCb = null)
    {
        TopLoadingLogic.playLoading(() =>
        {
            beforeCb?.Invoke();
            enterGameUI();  
        });
    }

    /// <summary>
    /// 销毁战斗
    /// </summary>
    public void exitBattle()
    {
        TopLoadingLogic.playLoading(() =>
        {
            DYBattleData.shareData().ui2BattleAction?.Invoke(new UI2BattleParam()
            {
                type = UI2BattleType.alterHelperState,
                helperState = EnumSysBattleState.destory
            });
        });
    }
}