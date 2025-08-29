using System.Collections.Generic;
using ShineEngine;

/// <summary>
/// 初始化状态
/// </summary>
public class BattleInitStateObj : BaseBattleStateObj
{
    public BattleInitStateObj(BaseBattleModelObj obj) : base(obj)
    {
    }

    public override void doEnter()
    {
        base.doEnter();

        DYBattleData dyBattleData = targetObject.dyData();
        BattleData battleData = targetObject.saveData();

        //初始化战斗时间
        dyBattleData.battleTime = 0;
        
        //初始化状态将进度置为 0
        battleData.progress = 0;
        //重置播放器
        dyBattleData.playIndex = 0;
        dyBattleData.resetPlayMode();
        BattlePlayerHandleUtils.updateBattleTimeScaleHandle?.Invoke(dyBattleData.serialID, BattlePlayerEventData.zero());
        targetObject.battlePlayerHandle.triggerInitHandle();
       
    }
}