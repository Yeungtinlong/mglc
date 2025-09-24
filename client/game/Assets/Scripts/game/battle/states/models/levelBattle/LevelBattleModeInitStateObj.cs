/// <summary>
/// 关卡模式--初始化
/// </summary>
public class LevelBattleModeInitStateObj : BaseBattleModelObj
{
    public override void doEnter()
    {
        var battleData = DYBattleData.shareData();
        var level = AdventureSystemUtils.curLevelId;
        battleData.level = level;

        var platformList = GLevelPlatformConfigEx.levelPlatformMap[level];
        BattleManager.instance.monsterSpawnManager.initPlatformData(platformList);
    }
}