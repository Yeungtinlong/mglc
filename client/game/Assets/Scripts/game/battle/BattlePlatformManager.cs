using ShineEngine;

public partial class BattlePlatformManager
{
    // 站台配置(销毁战斗千万不能clear)
    public SList<GLevelPlatformConfig> platformConfigList;
    // 站台配置
    public GLevelPlatformConfig platformConfig;
    // 站台索引
    public int platformIndex;
    // 移动站台索引
    public int movePlatformIndex;
    // 最大站台索引
    public int maxPlatformIndex;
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
        movePlatformIndex = 0;
        maxPlatformIndex = platformConfigList.size() - 1;
        platformConfig = platformConfigList[platformIndex];
        
        trainState = BattleTrainState.station;
        stateTime = platformConfig.stoptime;
        
        var battleData = DYBattleData.shareData();
        battleData.entryIdList = getEntryIdList();
        battleData.trainTravelTime = 0;
        battleData.totalTrainTravelTime = getTotalTravelTime();
        battleData.platformIndex = 0;
        battleData.isLastPlatform = false;
        battleData.maxPlatformIndex = maxPlatformIndex;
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
                movePlatformIndex = platformIndex;
            }
            else if (trainState == BattleTrainState.move) // 行驶 -> 准备进站
            {
                BattleManager.instance.stationManager.enterData.resetData();
                DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                {
                    type = Battle2SceneType.trainPrepareEnterStation,
                    isLastPlatform = platformIndex >= maxPlatformIndex,
                });
                trainState = BattleTrainState.prepareEnterStation;
                stateTime = ConstantUtils.trainPrepareEnterStationTime;

                if (platformIndex < maxPlatformIndex)
                {
                    platformIndex += 1;
                    platformConfig = platformConfigList[platformIndex];
                    DYBattleData.shareData().entryIdList = getEntryIdList();
                    BattleManager.instance.monsterSpawnManager.preMonsterSpawn(platformIndex);
                }
                else
                {
                    DYBattleData.shareData().isLastPlatform = true;
                }
            }
            else if (trainState == BattleTrainState.prepareEnterStation) // 准备进站 -> 进站中
            {
                trainState = BattleTrainState.enterStation;
                if (DYBattleData.shareData().isLastPlatform)
                {
                    stateTime = ConstantUtils.trainEnterStationTime;    
                }
                else
                {
                    stateTime = ConstantUtils.trainEnterStationTime1;
                }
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
                
                fixTravelTime();
            }
            else if (trainState == BattleTrainState.beforeStation) // 进站前 -> 进站
            {
                DYBattleData.shareData().platformIndex = platformIndex;
                DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                {
                    type = Battle2SceneType.trainStop,
                });
                trainState = BattleTrainState.station;
                stateTime = platformConfig.stoptime;
                BattleManager.instance.monsterUnitManager.resetWaitDataFirst();
                BattleManager.instance.monsterUnitManager.setMonsterCanMove();
            }
        }
        else if (trainState == BattleTrainState.prepareEnterStation) // 准备进站中
        {
            DYBattleData.shareData().trainTravelTime += delay;
        }
        else if (trainState == BattleTrainState.move) // 行驶中
        {
            DYBattleData.shareData().trainTravelTime += delay;
            checkMonsterCount(delay);
        }
        else if (trainState == BattleTrainState.enterStation) // 进站中
        {
            DYBattleData.shareData().trainTravelTime += delay;
        }
        else if (trainState == BattleTrainState.station) // 站台中
        {
            BattleManager.instance.monsterSpawnManager.setCanSpawnMonster(true);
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
    /// 获取总的行驶时间
    /// </summary>
    /// <returns></returns>
    public float getTotalTravelTime()
    {
        var tmpTime = 0f;

        for (int i = 0; i < platformConfigList.Count; i++)
        {
            var platformConfig = platformConfigList[i];
            tmpTime += platformConfig.traveltime + ConstantUtils.trainPrepareEnterStationTime + ConstantUtils.trainEnterStationTime;
        }
        
        return tmpTime;
    }

    /// <summary>
    /// 修正列车行驶时间
    /// </summary>
    public void fixTravelTime()
    {
        if (platformIndex >= maxPlatformIndex && DYBattleData.shareData().isLastPlatform)
        {
            DYBattleData.shareData().trainTravelTime = DYBattleData.shareData().totalTrainTravelTime;
            return;
        }
        
        var tmpTime = 0f;
        for (int i = 0; i < platformConfigList.Count; i++)
        {
            if (i >= platformIndex)
            {
                break;
            }
            var platformConfig = platformConfigList[i];
            tmpTime += platformConfig.traveltime + ConstantUtils.trainPrepareEnterStationTime + ConstantUtils.trainEnterStationTime;
        }
        DYBattleData.shareData().trainTravelTime = tmpTime;
    }

    /// <summary>
    /// 是否在站台
    /// </summary>
    /// <returns></returns>
    public bool isInPlatform()
    {
        return trainState == BattleTrainState.station;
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