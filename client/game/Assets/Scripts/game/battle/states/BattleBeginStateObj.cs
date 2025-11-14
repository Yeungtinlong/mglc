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
        var platformList = GLevelPlatformConfigEx.levelPlatformMap[battleData.level];
        BattleManager.instance.monsterSpawnManager.initMonsterSpawnData(platformList);
        
        targetObject.stateHelper.alterState(EnumSysBattleState.startStationView);
    }

    public override void doUpdate(int dt)
    {
        base.doUpdate(dt);
    }

    public override void doExit()
    {
        base.doExit();
        showLog("[系统战斗状态] 准备开始战斗完成 " + targetObject.dyData().serialID);
    }
}