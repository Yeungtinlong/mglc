using System.Collections.Generic;
using ShineEngine;

/// <summary>
/// 战斗状态
/// </summary>
public class BattleInStateObj : BaseBattleStateObj
{
    public BattleInStateObj(BaseBattleModelObj obj) : base(obj)
    {
    }

    public override void doEnter()
    {
        base.doEnter();
        
        AdventureSystem.setBattleManualSkillAutoCast(targetObject.dyData().serialID, targetObject.dyData().auto);
    }

    public override void doUpdate(int dt)
    {
        dt = AdventureSystemUtils.getBattleDtTime();
        base.doUpdate(dt);
        var dyData = targetObject.dyData();
        if (dyData.pausePlaying)
        {
            dyData.pausePlayingTime -= dt;
            if (dyData.pausePlayingTime <= 0)
            {
                dyData.battlePlayerTimeScale = 1;
                BattlePlayerHandleUtils.updateBattleTimeScaleHandle?.Invoke(dyData.serialID, BattlePlayerEventData.zero());
                targetObject.stateHelper.alterState(EnumSysBattleState.move);
                dyData.pausePlaying = false;
            }
            return;
        }
        
        var isBattleEnd = AdventureSystem.updateBattle(targetObject.dyData().serialID,dyData.maxRoundBattleTime/1000f,dt/1000f);
        targetObject.battlePlayerHandle.onPlayerUpdate(dt);
        if (targetObject.dyData().playModeIsOver)
        {
            targetObject.dyData().playModeIsOver = isBattleEnd;
        }
        dyData.battleTime += dt;
        dyData.roundBattleTime += dt;
        if (targetObject.dyData().playModeIsOver)
        {
            var playDate = DYBattleData.serialData(targetObject.dyData().serialID);
            
            playDate.heroStateDataSMap.forEach((int key, BattlePlayerEventRunData playerEventRunData) =>
            {
                playerEventRunData.updateHeroCDInfo(playDate.playModeTime);
            });
            
            playDate.monsterStateDataSMap.forEach((int key, BattlePlayerEventRunData playerEventRunData) =>
            {
                playerEventRunData.updateHeroCDInfo(playDate.playModeTime);
            });
            
            showLog("[BattleInStateObj] 节点播放完成，进入 endBattle 状态...");
            targetObject.stateHelper.alterState(EnumSysBattleState.endBattle);
            return;
        }

        if (dyData.maxBattleTime > 0 && dyData.battleTime > dyData.maxBattleTime)
        {
            dyData.playResult = false;//倒计时结束，一律判输
            targetObject.stateHelper.alterState(EnumSysBattleState.endBattle);
            showLog("[BattleInStateObj] 时间到了，战斗结束");
        }
    }
}