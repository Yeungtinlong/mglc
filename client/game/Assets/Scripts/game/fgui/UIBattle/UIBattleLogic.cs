public partial class UIBattleData : IShowData
{

}
public partial class UIBattleLogic : BaseLogic
{
    public override void onShow()
    {
        base.onShow();
        
        // 战斗场景2UI
        DYBattleData.shareData().scene2UIAction = handleBattle2UI;
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        
        // 退出游戏
        model.exitBtn.onClick.Set(() =>
        {
            // DYBattleData.shareData().ui2BattleAction?.Invoke(new UI2BattleParam()
            // {
            //     type = UI2BattleType.exitBattle
            // });
            
            GameC.scene.openScene(new DefaultScene(), () =>
            {
                LayerHeroLogic.layerHeroLogic.model.visible = true;
                UIBattleLogic.dispose();
            });
        });

        // 暂停
        model.pauseBtn.onClick.Set(() =>
        {
            model.continueBtn.visible = true;
            model.pauseBtn.visible = false;
            // DYBattleData.shareData().ui2BattleAction?.Invoke(new UI2BattleParam()
            // {
            //     type = UI2BattleType.pauseBattle
            // });
        });
        
        // 继续
        model.continueBtn.onClick.Set(() =>
        {
            model.continueBtn.visible = false;
            model.pauseBtn.visible = true;
            // DYBattleData.shareData().ui2BattleAction?.Invoke(new UI2BattleParam()
            // {
            //     type = UI2BattleType.continueBattle
            // });
        });
    }

    public override void onRefreshData()
    {
        base.onRefreshData();

        refreshUI();
    }

    public void refreshUI()
    {
        model.continueBtn.visible = false;
    }
}