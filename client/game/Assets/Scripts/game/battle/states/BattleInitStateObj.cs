/// <summary>
/// 初始化状态
/// </summary>
public class BattleInitStateObj : BaseBattleStateObj
{
    public BattleInitStateObj(BaseBattleModelObj obj) : base(obj)
    {
    }

    public override void doEnter()
    {
        base.doEnter();

        DYBattleData dyBattleData = targetObject.dyData();
        
        dyBattleData.battleTime = 0;
        dyBattleData.isSpeed = false;
        dyBattleData.soulBallNum = 10;
        dyBattleData.isMonsterWaveOver = false;
        dyBattleData.rageVal = 0;
        dyBattleData.expData = new BattleExpData();
    }
}