using ShineEngine;
using Sproto;

/// <summary>
/// 战斗状态
/// </summary>
public class BattleBeginStateObj : BaseBattleStateObj
{
    public BattleBeginStateObj(BaseBattleModelObj obj) : base(obj)
    {
    }

    public override void doEnter()
    {
        base.doEnter();
        showLog("[系统战斗状态] 准备开始战斗 ", targetObject.dyData().serialID);
        targetObject.dyData().beginBattleTime = 0;
        
        var battleData = DYBattleData.shareData();
        var level = AdventureSystemUtils.curLevelId;
        battleData.level = level;

        var platformList = GLevelPlatformConfigEx.levelPlatformMap[level];
        BattleManager.instance.platformManager.initPlatformData(platformList);
        BattleManager.instance.monsterSpawnManager.initMonsterSpawnData(platformList);
        
        targetObject.stateHelper.alterState(EnumSysBattleState.inBattle);
    }

    public override void doUpdate(int dt)
    {
        base.doUpdate(dt);
        var maxBeginTime = targetObject.dyData().defaultBeginBattleTime;
        if (targetObject.dyData().beginBattleTime < maxBeginTime)
        {
            targetObject.dyData().beginBattleTime += dt;
            if (targetObject.dyData().beginBattleTime >= maxBeginTime)
            {
                targetObject.dyData().beginBattleTime = maxBeginTime;
                targetObject.stateHelper.alterState(EnumSysBattleState.inBattle);
            }
        }
    }

    public override void doExit()
    {
        base.doExit();
        showLog("[系统战斗状态] 准备开始战斗完成 " + targetObject.dyData().serialID);
    }
}