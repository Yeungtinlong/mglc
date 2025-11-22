public partial class UIBattleNewData : IShowData
{

}
public partial class UIBattleNewLogic : BaseLogic
{
    public static UIBattleNewLogic logic;
    
    public override void onShow()
    {
        config.isCenter = true;
        config.isNotFullScreen = false;
        
        showorHideLoading(true);
        
        // 开始战斗
        EventBattleLevelStartData.create().dispatch(() => {});
        
        // 战斗场景2UI
        DYBattleData.shareData().scene2UIAction = handleScene2UI;
        
        // 战斗2UI
        DYBattleData.shareData().battle2UIAction = handleBattle2UI;
        
        logic = this;

        // 三选一
        onSelectCardShow();

        // 查看战斗信息
        onViewBattleInfoShow();

        // 选择基座
        onSelectPedestalShow();
        
        // 怪物过多警告位置
        model.warnComp.logic.initPos(model.warnPosGra.position);
        
        addIntervalFunc(onUpdate, 16);
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();

        // 三选一
        onSelectCardBindUIEvent();
        
        // 查看战斗信息
        onViewBattleInfoBindUIEvent();
        
        // 选择基座
        onSelectPedestalBindUIEvent();
    }
    
    /// <summary>
    /// 退出游戏
    /// </summary>
    public void exitBattle()
    {
        DYBattleData.shareData().ui2BattleAction?.Invoke(new UI2BattleParam()
        {
            type = UI2BattleType.alterHelperState,
            helperState = EnumSysBattleState.destory
        });
        EventBattleLevelExitData.create().dispatch();
        dispose();
    }
    
    /// <summary>
    /// 继续游戏
    /// </summary>
    public void continueBattle()
    {
        DYBattleData.shareData().ui2BattleAction?.Invoke(new UI2BattleParam()
        {
            type = UI2BattleType.alterHelperState,
            helperState = EnumSysBattleState.inBattle
        });
    }

    /// <summary>
    /// 复活
    /// </summary>
    public void relive()
    {
        DYBattleData.shareData().ui2BattleAction?.Invoke(new UI2BattleParam()
        {
            type = UI2BattleType.alterHelperState,
            helperState = EnumSysBattleState.inBattle,
            isRelive = true,
        });
    }
    public void onUpdate(int delay)
    {
        model.warnComp.logic.onUpdate(delay);
    }
}