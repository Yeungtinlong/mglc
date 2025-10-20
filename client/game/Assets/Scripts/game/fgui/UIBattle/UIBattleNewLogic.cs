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
}