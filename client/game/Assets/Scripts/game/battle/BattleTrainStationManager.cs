public class BattleTrainStationManager
{
    // 离站
    public TrainLeaveStationData leaveData = new TrainLeaveStationData();
    
    // 进站
    public TrainEnterStationData enterData = new TrainEnterStationData();
    
    public virtual void onUpdate(float delay)
    {
        // 离站
        leaveStation(delay);
        
        // 进站
        enterStation(delay);
    }

    /// <summary>
    /// 离站
    /// </summary>
    /// <param name="delay"></param>
    public void leaveStation(float delay)
    {
        if (leaveData.curTime > 0)
        {
            leaveData.curTime -= delay;
            var posY = DYBattleData.shareData().stationPosY;
            posY -= GConstant.DrivingSpeed * delay;
            DYBattleData.shareData().stationPosY = posY;
        }
    }

    /// <summary>
    /// 进站
    /// </summary>
    /// <param name="delay"></param>
    public void enterStation(float delay)
    {
        if (enterData.enterState == 0)
        {
            return;
        }
        
        if (enterData.enterState == 1)
        {
            enterData.enterState = 2;
            if (DYBattleData.shareData().isLastPlatform)
            {
                DYBattleData.shareData().stationPosY = DYBattleData.shareData().initStationPosY + GConstant.DrivingSpeed * 
                    (ConstantUtils.trainEnterStationTime + ConstantUtils.trainPrepareEnterStationTime);    
            }
        }
        
        if (enterData.enterState == 3)
        {
            DYBattleData.shareData().stationPosY = DYBattleData.shareData().initStationPosY;
            return;
        }
        
        var posY = DYBattleData.shareData().stationPosY;
        posY -= GConstant.DrivingSpeed * delay;
        DYBattleData.shareData().stationPosY = posY;
        if (DYBattleData.shareData().stationPosY < DYBattleData.shareData().initStationPosY)
        {
            DYBattleData.shareData().stationPosY = DYBattleData.shareData().initStationPosY;
            enterData.enterState = 3;
        }
    }
}

/// <summary>
/// 离站
/// </summary>
public class TrainLeaveStationData
{
    public float maxTime = 3F;

    public float curTime = 0;
    
    public void resetData()
    {
        curTime = maxTime;
    }
}

/// <summary>
/// 进站
/// </summary>
public class TrainEnterStationData
{
    // 1开始进站 2进站中 3进站完成
    public int enterState;

    public void resetData()
    {
        enterState = 1;
    }

    // 已进站
    public void enterOver()
    {
        enterState = 3;
    }

    public void setStateNone()
    {
        enterState = 0;
    }
}