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
        // 技能列表
        refreshSkillList();
        
        hideContent();
    }

    /// <summary>
    /// 刷新技能列表
    /// </summary>
    public void refreshSkillList()
    {
        var heroList = UserSystemUtils.getHeroPosList();
        model.contentComp.skillList.itemRenderer = (index, item) =>
        {
            var itemSkill = item as ItemBattleSkill;
            itemSkill.logic.heroId = heroList[index].id;
            itemSkill.onClick.Set(() =>
            {
                DYBattleData.shareData().ui2SceneAction?.Invoke(new UI2SceneParam()
                {
                    type = UI2SceneType.heroCastSkill,
                    heroId = heroList[index].id,
                });
            });
        };
        model.contentComp.skillList.numItems = heroList.Count;
        model.contentComp.skillList.ResizeToFit();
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