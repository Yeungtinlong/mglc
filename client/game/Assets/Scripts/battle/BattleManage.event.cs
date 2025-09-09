public partial class BattleManager
{
    public void initBattleEvent()
    {
        DYBattleData.shareData().updateBattleEventAction = param =>
        {
            handleBattleEvent(param);
        };
    }
    
    /// <summary>
    /// 处理战斗事件
    /// </summary>
    /// <param name="param"></param>
    public void handleBattleEvent(BattleEventParam param)
    {
        if (param.eventType == BattleEventType.createMonster)
        {
        }
        else if (param.eventType == BattleEventType.destoryMonster)
        {
        }
        else if (param.eventType == BattleEventType.createBullet)
        {
        }
        else if (param.eventType == BattleEventType.destroyBullet)
        {
        }
    }
}