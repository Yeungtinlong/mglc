/// <summary>
/// 暂停战斗
/// </summary>
public class BattlePauseStateObj : BaseBattleStateObj
{
    public BattlePauseStateObj(BaseBattleModelObj obj) : base(obj)
    {
    }

    public override void doEnter()
    {
        base.doEnter();
        DYBattleData.shareData().rewardList = AdventureSystemUtils.getLevelPauseReward(DYBattleData.shareData().level);
    }

    public override void doUpdate(int dt)
    {
        base.doUpdate(dt);

    }
}