using ShineEngine;

/// <summary>
/// 主界面火车移动
/// </summary>
public class SceneBattleMainTrainMoveStateObj : BaseUIBattleStateObj
{
    public override void onEnter()
    {
        base.onEnter();
        
        // 显示基座
        BattleUIManager.instance.pedestalUIManager.showOrHidePedestal(true);
        
        BattleUIManager.instance.trainUIManager.setBattleCarriagePos();
        BattleUIManager.instance.cameraMoveUI.setCameraBattleUIPos();

        // 设置英雄缩放比例
        BattleUIManager.instance.unitUIManager.setBattleHeroScaleRate();
    }
}