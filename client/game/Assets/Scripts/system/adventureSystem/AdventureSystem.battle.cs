using ShineEngine;

public partial class AdventureSystem
{
    /// <summary>
    /// 关卡模式
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    public void onLevelBattleStart(EventBattleLevelStartData evt)
    {
        DYBattleData.shareData().isUIBattleStart = true;
        DYBattleData.shareData().battleMode = EnumBattleMode.level;
        DYBattleData.shareData().ui2SceneAction?.Invoke(new UI2SceneParam()
        {
            type = UI2SceneType.startBattle
        });
    }

    /// <summary>
    /// 战斗退出
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    public void onLevelBattleExit(EventBattleLevelExitData evt)
    {
        DYBattleData.shareData().isUIBattleStart = false;
    }
}