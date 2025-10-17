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
        
        // 通知UI显示三选一界面
        DYBattleData.shareData().battle2UIAction?.Invoke(new Battle2UIParam()
        {
            type = Battle2UIType.showSelectCard,
        });
    }

    public override void doUpdate(int dt)
    {
        base.doUpdate(dt);
    }
}