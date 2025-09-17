/// <summary>
/// 主界面
/// </summary>
public static partial class UserSystemUtils
{
    /// <summary>
    /// 初始化红点
    /// </summary>
    public static void initMainRedPoint()
    {
        // 战斗红带你
        initBattleRedPoint();
    }
    
    /// <summary>
    /// 初始化战斗红点
    /// </summary>
    public static void initBattleRedPoint()
    {
        var count = 0;
        
        // 关卡奖励
        count = AdventureSystemUtils.isLevelRewardCanReceive() ? 1 : 0;
        
        getRedPosition(GRedPointType.MainBattle).redPointNum = count;
    }
}
