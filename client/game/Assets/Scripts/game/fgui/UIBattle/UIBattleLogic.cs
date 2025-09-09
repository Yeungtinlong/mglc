public partial class UIBattleData : IShowData
{

}
public partial class UIBattleLogic : BaseLogic
{
    public override void onShow()
    {
        base.onShow();
        
        DYBattleData.shareData().battle2UIAction = (param) =>
        { 
            handleBattle2UI(param);
        };
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        
        // 退出游戏
        model.exitBtn.onClick.Set(() =>
        {
            GameC.scene.openScene(new DefaultScene(), () =>
            {
                LayerHeroLogic.layerHeroLogic.model.visible = true;
                UIBattleLogic.dispose();
            });
        });
    }
}