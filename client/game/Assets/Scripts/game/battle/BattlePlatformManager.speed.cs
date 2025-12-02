using ShineEngine;

/// <summary>
/// 检查是否需要加速
/// </summary>
public partial class BattlePlatformManager
{
    // 上次检查时间，避免每帧检查
    public float lastCheckMonsterCountTime = 0;
    public float maxCheckMonsterCountTime = 1F;

    // 没有怪物时，行驶剩余最大时间
    public float maxTrainMoveLeftTime = 3F;
    
    public void checkMonsterCount(float delay)
    {
        lastCheckMonsterCountTime += delay;
        if (lastCheckMonsterCountTime < maxCheckMonsterCountTime)
        {
            return;
        }

        if (stateTime <= maxTrainMoveLeftTime)
        {
            return;
        }
        
        lastCheckMonsterCountTime = 0;
        var monsterCount = BattleManager.instance.getMonsterCount();
        if (monsterCount > 0)
        {
            return;
        }

        DYBattleData.shareData().trainTravelTime += (stateTime - maxTrainMoveLeftTime);
        stateTime = maxTrainMoveLeftTime;
        
        Ctrl.log("行驶剩余时间----3S", stateTime);
    }
}