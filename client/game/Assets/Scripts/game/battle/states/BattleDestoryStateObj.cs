/// <summary>
/// 销毁战斗
/// </summary>
public class BattleDestoryStateObj : BaseBattleStateObj
{
    public BattleDestoryStateObj(BaseBattleModelObj obj) : base(obj)
    {
    }

    public override void doEnter()
    {
        base.doEnter();
        
        BattleManager.instance.destoryBattle();
        
        DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
        {
            type = Battle2SceneType.alterHelperState,
            helperState = EnumBattleState.destory,
        });
    }

    public override void doExit()
    {
    }
}