/// <summary>
/// UI2战斗逻辑的交互
/// </summary>
public partial class BattleManager
{
    /// <summary>
    /// 处理UI2战斗
    /// </summary>
    /// <param name="param"></param>
    public void handleUI2Battle(UI2BattleParam param)
    {
        if (param.type == UI2BattleType.alterHelperState)
        {
            handleHelperState(param);
        }
        else if (param.type == UI2BattleType.selectCardUse)
        {
        }
    }
    
    /// <summary>
    /// 切换状态机状态
    /// </summary>
    /// <param name="param"></param>
    public void handleHelperState(UI2BattleParam param)
    {
        if (battleHandle == null || battleHandle.stateHelper == null)
        {
            return;
        }
        
        battleHandle.stateHelper.alterState(param.helperState);
    }
}