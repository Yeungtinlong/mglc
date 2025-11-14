/// <summary>
/// 起始站台查看结束，移动相机
/// </summary>
public class BattleStartStationViewMoveCameraStateObj : BaseBattleStateObj
{    
    public int cameraMoveTime = 0;
    
    public BattleStartStationViewMoveCameraStateObj(BaseBattleModelObj obj) : base(obj)
    {
    }

    public override void doEnter()
    {
        base.doEnter();
        cameraMoveTime = (int)(ConstantUtils.cameraStationLeaveTime * 1000);
    }

    public override void doUpdate(int dt)
    {
        base.doUpdate(dt);
        if (cameraMoveTime > 0)
        {
            cameraMoveTime -= dt;
            if (cameraMoveTime <= 0)
            {
                targetObject.stateHelper.alterState(EnumSysBattleState.inBattle);
            }    
        }
    }
}