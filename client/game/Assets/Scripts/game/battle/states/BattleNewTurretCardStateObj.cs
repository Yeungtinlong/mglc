/// <summary>
/// 建造炮台
/// </summary>
public class BattleNewTurretStateObj : BaseBattleStateObj
{
    public BattleNewTurretStateObj(BaseBattleModelObj obj) : base(obj)
    {
    }

    public override void doEnter()
    {
        base.doEnter();

        var selectCardId = DYBattleData.shareData().cardData.selectCardId;
        AdventureSystemUtils.updateSelectCardData(selectCardId);
        targetObject.stateHelper.alterState(EnumSysBattleState.inBattle);
    }

    public override void doUpdate(int dt)
    {
        base.doUpdate(dt);
    }
}