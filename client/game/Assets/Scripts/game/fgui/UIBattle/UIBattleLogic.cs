using ShineEngine;

public partial class UIBattleData : IShowData
{

}
public partial class UIBattleLogic : BaseLogic
{
    public override void onShow()
    {
        base.onShow();
        
        // 开始战斗
        EventBattleLevelStartData.create().dispatch(() => {});
        // 战斗场景2UI
        DYBattleData.shareData().scene2UIAction = handleScene2UI;
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        
        // 退出游戏
        model.exitBtn.onClick.Set(() =>
        {
            DYBattleData.shareData().ui2SceneAction?.Invoke(new UI2SceneParam()
            {
                type = UI2SceneType.exitBattle
            });
            EventBattleLevelExitData.create().dispatch();
            UIBattleLogic.dispose();
        });

        // 暂停
        model.pauseBtn.onClick.Set(() =>
        {
            model.continueBtn.visible = true;
            model.pauseBtn.visible = false;
            DYBattleData.shareData().ui2SceneAction?.Invoke(new UI2SceneParam()
            {
                type = UI2SceneType.pauseBattle
            });
        });
        
        // 继续
        model.continueBtn.onClick.Set(() =>
        {
            model.continueBtn.visible = false;
            model.pauseBtn.visible = true;
            DYBattleData.shareData().ui2SceneAction?.Invoke(new UI2SceneParam()
            {
                type = UI2SceneType.continueBattle
            });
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
        model.continueBtn.visible = false;
        hideContent();
    }

    /// <summary>
    /// 隐藏内容
    /// </summary>
    public void hideContent()
    {
        model.gContent.visible = false;
    }

    /// <summary>
    /// 显示内容
    /// </summary>
    public void showContent()
    {
        model.gContent.visible = true;
    }

    public override void onDispose()
    {
        base.onDispose();
        DYBattleData.shareData().scene2UIAction = null;
    }
}