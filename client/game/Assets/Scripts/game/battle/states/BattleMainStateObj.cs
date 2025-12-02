/// <summary>
/// 主界面
/// </summary>
public class BattleMainStateObj : BaseBattleStateObj
{
    public BattleMainStateObj(BaseBattleModelObj obj) : base(obj)
    {
    }

    public override void doEnter()
    {
        base.doEnter();
        
        var battleData = DYBattleData.shareData();
        var platformList = GLevelPlatformConfigEx.levelPlatformMap[battleData.level];
        BattleManager.instance.monsterSpawnManager.initMonsterSpawnData(platformList);
        
        BattleManager.instance.rageTextManager.initRangeTextData();
    }

    public override void doUpdate(int dt)
    {
        base.doUpdate(dt);
    }
}