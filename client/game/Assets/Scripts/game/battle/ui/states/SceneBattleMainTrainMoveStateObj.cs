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
        BattleUIManager.instance.trainUIManager.playWheelStart();
        BattleUIManager.instance.trainUIManager.lightOpen();
        
        // 设置英雄缩放比例
        BattleUIManager.instance.unitUIManager.setBattleHeroScaleRate();
        
        // 设置战斗怪物缩放比例
        BattleUIManager.instance.setBattleMonsterScaleRate();
        
        MainC.audio.playMusic(AudioUtils.bgmBattleMusic, true);
        AudioUtils.playUnitySound(AudioUtils.trainhonk);
    }

    public override void onExit()
    {
        base.onExit();
        
        BattleUIManager.instance.trainUIManager.playWindowOpenAni();
        BattleUIManager.instance.trainUIManager.playLadderOpenAni();
        BattleUIManager.instance.trainUIManager.playWheelStop();
        BattleUIManager.instance.trainUIManager.stopWheelMoveEffect();
        
        MainC.audio.playMusic(AudioUtils.bgmMusic, true);
        MainC.audio.playSound(AudioUtils.soundTrainStop);
    }
}