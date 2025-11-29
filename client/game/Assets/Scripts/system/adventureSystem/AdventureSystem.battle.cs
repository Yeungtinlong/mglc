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