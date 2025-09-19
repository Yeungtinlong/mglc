/// <summary>
/// 关卡模式--初始化
/// </summary>
public class LevelBattleModeInitStateObj : BaseBattleModelObj
{
    public override void doEnter()
    {
        var level = AdventureSystemUtils.curLevelId;
        DYBattleData.shareData().level = level;
        BattleManager.instance.monsterSpawnManager.initWaveData(GLevelWaveConfigEx.levelWaveMap[level]);
    }
}