using ShineEngine;

public class BattlePlatformManager
{
    // 站台配置(销毁战斗千万不能clear)
    public SList<GLevelPlatformConfig> platformConfigList;
    // 站台配置
    public GLevelPlatformConfig platformConfig;
    // 站台索引
    public int platformIndex;
    // 最大站台索引
    public int maxPlatformIndex;
    // 站台时间
    public float platformTime;
    // 行驶时间
    public float travelTime;
    // 总行驶时间
    public float totalTraveTime;
    // 火车状态
    public int trainState = BattleTrainState.none;
    // 状态持续时间
    public float stateTime;
    
    /// <summary>
    /// 初始化站台数据
    /// </summary>
    /// <param name="waveList"></param>
    public void initPlatformData(SList<GLevelPlatformConfig> waveList)
    {
        platformConfigList = waveList;
        platformIndex = 0;
        maxPlatformIndex = platformConfigList.size() - 1;
        platformConfig = platformConfigList[platformIndex];
        platformTime = platformConfig.stoptime;
        travelTime = 0;
        totalTraveTime = 0;
        trainState = BattleTrainState.station;
        stateTime = platformConfig.stoptime;
        DYBattleData.shareData().entryIdList = getEntryIdList();
    }
    
    /// <summary>
    /// 帧刷新
    /// </summary>
    /// <param name="delay"></param>
    public virtual void onUpdate(float delay)
    {
        if (platformConfigList == null)
        {
            Ctrl.log("怪物波次未设置，无法出怪");
            return;
        }
        
        stateTime -= delay;
        if (stateTime <= 0)
        {
            if (trainState == BattleTrainState.station) // 站台 -> 关窗
            {
                trainState = BattleTrainState.closeWindow;
                stateTime = ConstantUtils.trainWindowTime;
                BattleManager.instance.monsterSpawnManager.setCanSpawnMonster(false);
                
                DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                {
                    type = Battle2SceneType.trainCloseWindow,
                });
            }
            else if (trainState == BattleTrainState.closeWindow) // 关窗 -> 行驶前
            { 
                DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                {
                    type = Battle2SceneType.trainWheelAniStart,
                });
                trainState = BattleTrainState.beforeMove;
                stateTime = ConstantUtils.trainBeforeMoveTime;
            }
            else if (trainState == BattleTrainState.beforeMove) // 行驶前 -> 行驶
            { 
                DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                {
                    type = Battle2SceneType.trainMove,
                });
                BattleManager.instance.stationManager.leaveData.resetData();
                BattleManager.instance.stationManager.enterData.setStateNone();
                trainState = BattleTrainState.move;
                stateTime = platformConfig.traveltime;
            }
            else if (trainState == BattleTrainState.move) // 行驶 -> 准备进站
            {
                BattleManager.instance.stationManager.enterData.resetData();
                DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                {
                    type = Battle2SceneType.trainPrepareEnterStation,
                });
                trainState = BattleTrainState.prepareEnterStation;
                stateTime = ConstantUtils.trainPrepareEnterStationTime;

                if (platformIndex < maxPlatformIndex)
                {
                    platformIndex += 1;
                    platformConfig = platformConfigList[platformIndex];
                    platformTime = platformConfig.stoptime;
                
                    DYBattleData.shareData().entryIdList = getEntryIdList();
                    
                    BattleManager.instance.monsterSpawnManager.preMonsterSpawn(platformIndex);
                }
            }
            else if (trainState == BattleTrainState.prepareEnterStation) // 准备进站 -> 进站中
            {
                trainState = BattleTrainState.enterStation;
                stateTime = ConstantUtils.trainEnterStationTime;
            }
            else if (trainState == BattleTrainState.enterStation) // 进站中 -> 开窗
            {
                BattleManager.instance.stationManager.enterData.enterOver();
                trainState = BattleTrainState.openWindow;
                stateTime = ConstantUtils.trainWindowTime;
                DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                {
                    type = Battle2SceneType.trainOpenWindow,
                });
            }
            else if (trainState == BattleTrainState.openWindow) // 开窗 -> 进站前
            {
                trainState = BattleTrainState.beforeStation;
                stateTime = ConstantUtils.trainBeforeEnterStationTime;
            }
            else if (trainState == BattleTrainState.beforeStation) // 进站前 -> 进站
            {
                DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                {
                    type = Battle2SceneType.trainStop,
                });
                trainState = BattleTrainState.station;
                stateTime = platformConfig.stoptime;
                BattleManager.instance.monsterUnitManager.setMonsterCanMove();
            }
        }
        else if (trainState == BattleTrainState.move) // 行驶中
        {
        }
        else if (trainState == BattleTrainState.enterStation) // 进站中
        {
        }
        else if (trainState == BattleTrainState.station) // 站台中
        {
            BattleManager.instance.monsterSpawnManager.setCanSpawnMonster(true);
        }
        
        // 停站时间
        var tmpPlatformTime = platformTime;
        if (tmpPlatformTime > 0) 
        {
            platformTime -= delay;
            if (platformTime > 0)
            {
            }
            else
            {
                
                platformTime = 0;
                travelTime = platformConfig.traveltime;
            }
        }
        else if (travelTime > 0) // 开始行驶
        {
            travelTime -= delay;
            if (travelTime > 0) // 行驶中
            {
            }
            else if (platformIndex < maxPlatformIndex) // 行驶结束
            {
                travelTime = 0;
                platformIndex += 1;
                platformConfig = platformConfigList[platformIndex];
                platformTime = platformConfig.stoptime;
            }
        }
    }
    
    /// <summary>
    /// 获取入口Id
    /// </summary>
    /// <returns></returns>
    public SList<int> getEntryIdList()
    {
        var entryIdList = new SList<int>();
        foreach (var waveId in platformConfig.waveid)
        {
            var waveConfig = GLevelWaveConfig.getG(waveId);
            entryIdList.Add(waveConfig.entry);
        }
        return entryIdList;
    }
    
    /// <summary>
    /// 销毁战斗
    /// </summary>
    public void destroyBattle()
    {
        platformConfigList = null;
        platformConfig = null;
    }
}