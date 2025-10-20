/// <summary>
/// 三选一
/// </summary>
public class BattleSelectCardStateObj : BaseBattleStateObj
{
    public BattleSelectCardStateObj(BaseBattleModelObj obj) : base(obj)
    {
    }

    public override void doEnter()
    {
        base.doEnter();
        
        DYBattleData.shareData().cardData.canSelectCardIdList = AdventureSystemUtils.getCardCanSelectList();
    }

    public override void doUpdate(int dt)
    {
        base.doUpdate(dt);
    }
}