/// <summary>
/// 查看起始站台
/// </summary>
public class BattleStartStationViewStateObj : BaseBattleStateObj
{
    public int viewLeftTime = 0;
    
    public BattleStartStationViewStateObj(BaseBattleModelObj obj) : base(obj)
    {
    }

    public override void doEnter()
    {
        base.doEnter();
        viewLeftTime = (int)(GConstant.Platformtime * 1000);
    }

    public override void doUpdate(int dt)
    {
        base.doUpdate(dt);
        viewLeftTime -= dt;
        if (viewLeftTime <= 0)
        {
            targetObject.stateHelper.alterState(EnumSysBattleState.startStationViewCameraMove);
        }
    }
}