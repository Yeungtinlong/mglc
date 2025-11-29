/// <summary>
/// 主界面
/// </summary>
public class SceneBattleMainStateObj : BaseUIBattleStateObj
{
    public override void onEnter()
    {
        base.onEnter();
        
        // 隐藏基座
        BattleUIManager.instance.pedestalUIManager.showOrHidePedestal(false);
        
        // 设置主界面相机位置
        BattleUIManager.instance.cameraMoveUI.setCameraMainUIPos();
        // 车厢主界面位置
        BattleUIManager.instance.trainUIManager.setMainCarriagePos();

        // 设置英雄缩放比例
        BattleUIManager.instance.unitUIManager.setMainHeroScaleRate();
    }
}