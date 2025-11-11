using ShineEngine;

public partial class AdventureSystem
{
    /// <summary>
    /// 关卡前往
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    public void onLevelBattleGo(EventBattleLevelGoData evt)
    {
        if (!UserSystemUtils.updateEnergyCount(-GConstant.UseTicketNum))
        {
            evt.code = ErrorCode.ERROR_CODE_PARAM_INVALID;
            evt.message = "chepiaobuzu";
        }
    }
    
    /// <summary>
    /// 关卡模式
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    public void onLevelBattleStart(EventBattleLevelStartData evt)
    {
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
    }
    
    /// <summary>
    /// 战斗退出
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    public void onBattleResult(EventBattleResultData evt)
    {
        AdventureSystemUtils.levelBattleResult();
    }
}