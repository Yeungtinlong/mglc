using ShineEngine;

public partial class UIBattleData : IShowData
{

}
public partial class UIBattleLogic : BaseLogic
{
    public static UIBattleLogic logic;
    
    public override void onShow()
    {
        base.onShow();
        
        config.isCenter = true;
        config.isNotFullScreen = false;
        
        // 开始战斗
        EventBattleLevelStartData.create().dispatch(() => {});
        // 战斗场景2UI
        DYBattleData.shareData().scene2UIAction = handleScene2UI;
        // 战斗2UI
        DYBattleData.shareData().battle2UIAction = handleBattle2UI;
        
        logic = this;

        // 三选一
        onCardShow();
        
        // 战斗信息查看
        onViewInfoShow();
        
        // 卡牌放置
        onCardPutShow();
        
        addIntervalFunc(onUpdate, 16);
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();

        // 暂停
        model.contentComp.pauseBtn.onClick.Set(() =>
        {
            DYBattleData.shareData().ui2SceneAction?.Invoke(new UI2SceneParam()
            {
                type = UI2SceneType.pauseBattle
            });

            BoardBattlePauseLogic.show();
        });
        
        // 伤害统计
        model.contentComp.statBtn.onClick.Set(() =>
        {
            model.contentComp.statComp.logic.refreshUI(model.contentComp.statBtn);
        });
        
        // 怪物
        model.contentComp.monsterBtn.onClick.Set(() =>
        {
            BoardMonsterLogic.show();
        });
        
        // 英雄技能自动释放
        model.contentComp.autoBtn.onClick.Set(() =>
        {
            var param = new UI2SceneParam()
            {
                type = UI2SceneType.skillAutoCast,
                isSkillAutoCast = model.contentComp.autoBtn.selected,
            };
            DYBattleData.shareData().ui2SceneAction?.Invoke(param);
        });

        // 倍速
        model.contentComp.speedBtn.onClick.Set(() =>
        {
            showCard();
        });
        
        // 三选一
        onCardBindUIEvent();

        // 查看战斗信息
        onViewInfoBindUIEvent();

        // 卡牌放置
        onCardPutBindUIEvent();
    }

    public override void onRefreshData()
    {
        base.onRefreshData();

        refreshUI();
    }

    /// <summary>
    /// 刷新UI
    /// </summary>
    public void refreshUI()
    {
        hideContent();
    }
    
    /// <summary>
    /// 隐藏内容
    /// </summary>
    public void hideContent()
    {
        model.contentComp.visible = false;
    }

    /// <summary>
    /// 显示内容
    /// </summary>
    public void showContent()
    {
        model.contentComp.visible = true;
        
        // 刷新经验
        refreshExp();
        
        // 刷新怪物
        refreshMonsterNumPro();
        
        // 刷新资源
        refreshRes();
        
        // 刷新新怪物
        refreshNewMonster();

        // 刷新站台UI
        refreshStationUI();
        
        // 炮台
        refreshTurretUI();
        
        // 刷新技能 
        refreshSkillUI();

        addTimeOutFunc(() =>
        {
            showCardPut();
        }, 1000);
        // 怪物过多警告位置
        model.contentComp.warnComp.logic.initPos(model.contentComp.warnPosGra.position);
    }

    /// <summary>
    /// 退出游戏
    /// </summary>
    public void exitBattle()
    {
        DYBattleData.shareData().ui2SceneAction?.Invoke(new UI2SceneParam()
        {
            type = UI2SceneType.exitBattle
        });
        EventBattleLevelExitData.create().dispatch();
        UIBattleLogic.dispose();
    }

    /// <summary>
    /// 继续游戏
    /// </summary>
    public void continueBattle()
    {
        model.contentComp.pauseBtn.visible = true;
        DYBattleData.shareData().ui2SceneAction?.Invoke(new UI2SceneParam()
        {
            type = UI2SceneType.continueBattle
        });
    }

    /// <summary>
    /// 暂停游戏
    /// </summary>
    public void pauseBattle()
    {
        DYBattleData.shareData().ui2SceneAction?.Invoke(new UI2SceneParam()
        {
            type = UI2SceneType.pauseBattle
        });    
    }
    
    /// <summary>
    /// 选卡牌战斗UI显示
    /// </summary>
    /// <param name="show"></param>
    public void selectCardBattleUI(bool show)
    {
        model.contentComp.monsterList.visible = show;
        model.contentComp.turretList.visible = show;
        model.contentComp.gBottom.visible = show;
    }
    
    public void onUpdate(int delay)
    {
        stationUpdate(delay);

        model.contentComp.warnComp.logic.onUpdate(delay);
    }
    
    public override void onDispose()
    {
        base.onDispose();
        DYBattleData.shareData().scene2UIAction = null;
        logic = null;
        
        itemBossList.clear();
    }
}