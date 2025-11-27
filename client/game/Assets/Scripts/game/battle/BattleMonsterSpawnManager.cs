using System.Collections.Generic;
using ShineEngine;
using UnityEngine;

/// <summary>
/// 怪物生成管理器
/// </summary>
public class BattleMonsterSpawnManager
{
    // 出怪时间
    public float monsterTime;
    // 预生成怪时间
    public float preMonsterTime;
    // 是否可以出怪
    public bool canSpawnMonster;
    
    // 站台列表
    public SList<GLevelPlatformConfig> platformConfigList => BattleManager.instance.platformManager.platformConfigList;
    // 站台索引
    public int platformIndex => BattleManager.instance.platformManager.platformIndex;
    // 站台配置
    public GLevelPlatformConfig platformConfig => BattleManager.instance.platformManager.platformConfig;
    // 最大站台索引
    public int maxPlatformIndex => BattleManager.instance.platformManager.maxPlatformIndex;
    
    // 怪物波次数据
    public SMap<int, MonsterWaveParam> monsterWaveMap = new();
    
    /// <summary>
    /// 初始化怪物生成数据
    /// </summary>
    /// <param name="waveList"></param>
    public void initMonsterSpawnData(SList<GLevelPlatformConfig> waveList)
    {
        canSpawnMonster = true;
        
        // 预生成怪
        preMonsterSpawn(platformIndex);
        monsterTime = preMonsterTime;
    }
    
    /// <summary>
    /// 帧刷新
    /// </summary>
    /// <param name="delay"></param>
    public void onUpdate(float delay)
    {
        if (!canSpawnMonster)
        {
            return;
        }

        if (DYBattleData.shareData().reliveTime > 0)
        {
            return;
        }
        
        spawnWaveMonster(delay);
    }

    /// <summary>
    /// 出波次怪
    /// </summary>
    /// <param name="delay"></param>
    public void spawnWaveMonster(float delay)
    {
        monsterTime += delay;
        foreach (var waveId in platformConfig.waveid)
        {
            var waveConfig = GLevelWaveConfig.getG(waveId);
            if (waveConfig == null)
            {
                Ctrl.errorLog("怪物波次配置异常", waveId);
                continue;
            }
            
            var startTime = waveConfig.starttime;
            
            // 波次时间未到
            if (startTime > monsterTime)
            {
                continue;
            }

            var waveParam = getMonsterWaveParam(waveConfig);
            
            // 该波次已结束
            if (waveParam.isOver)
            {
                continue;
            }

            if (monsterTime >= waveParam.nextMonsterTime)
            {
                if (waveParam.curMonsterNum <= waveParam.monterNum && waveParam.monterNum > 0)
                {
                    waveParam.curMonsterNum += 1; 
                    continue;
                }

                if (waveParam.monterNum < waveConfig.num)
                {
                    waveParam.curMonsterNum += 1;
                    waveParam.monterNum += 1; 
                    spawnMonster(waveConfig.monster, waveConfig);    
                }
                
                // 出怪
                if (waveParam.monterNum >= waveConfig.num)
                {
                    waveParam.isOver = true;
                    
                    if (platformIndex == maxPlatformIndex)
                    {
                        checkMonsterWaveIsOver();
                    }
                    return;
                }
                waveParam.nextMonsterTime += waveParam.monsterRate;
            }
        }
    }

    /// <summary>
    /// 检查是否所有波次都结束
    /// </summary>
    public void checkMonsterWaveIsOver()
    {
        var flag = true;
        foreach (var waveId in platformConfig.waveid)
        {
            var waveConfig = GLevelWaveConfig.getG(waveId);
            var waveParam = getMonsterWaveParam(waveConfig);
            if (!waveParam.isOver)
            {
                flag = false;
                break;
            }
        }

        if (flag)
        {
            DYBattleData.shareData().isMonsterWaveOver = true;
        }
    }
    
    /// <summary>
    /// 该波怪数据
    /// </summary>
    /// <param name="waveConfig">波次</param>
    /// <returns></returns>
    public MonsterWaveParam getMonsterWaveParam(GLevelWaveConfig waveConfig)
    {
        var wave = waveConfig.wave;
        if (!monsterWaveMap.tryGetValue(waveConfig.wave, out var param))
        {
            var rate = waveConfig.duration / (float)waveConfig.num;
            param = new MonsterWaveParam()
            {
                wave = wave,
                monterNum = 0,
                monsterRate = rate,
                nextMonsterTime = waveConfig.starttime + rate,
                isOver = false,
                baseSoulNum = waveConfig.soul / waveConfig.num,
                soulNumArr = getSoulNumArr(waveConfig),
            };
            monsterWaveMap.Add(wave, param);
        }
        return param;
    }
    
    /// <summary>
    /// 灵魂球随机分给怪物
    /// </summary>
    /// <param name="waveConfig"></param>
    /// <returns></returns>
    public int[] getSoulNumArr(GLevelWaveConfig waveConfig)
    {
        int soulNum = waveConfig.soul % waveConfig.num;
        var arr = new int[waveConfig.num];

        // 创建一个索引列表，用于随机选择
        var indices = new List<int>();
        for (int i = 0; i < waveConfig.num; i++)
        {
            indices.Add(i);
        }
    
        // 随机分配soulNum个灵魂球
        var random = new System.Random();
        for (int i = 0; i < soulNum && indices.Count > 0; i++)
        {
            // 随机选择一个索引
            int randomIndex = random.Next(indices.Count);
            int selectedIndex = indices[randomIndex];
        
            // 将对应位置的值设为1
            arr[selectedIndex] = 1;
        
            // 从可选索引中移除已选的索引
            indices.RemoveAt(randomIndex);
        }
        
        return arr;
    }
    
    /// <summary>
    /// 生成怪物
    /// </summary>
    public void spawnMonster(int monsterId, GLevelWaveConfig waveConfig, int prePosIndex = -1)
    {
        var waveParam = getMonsterWaveParam(waveConfig);
        var unitId = monsterId;

        var monsterConfig = GMonsterConfig.getG(monsterId);
        var attrKvList = new List<AttributeKVData>();
        attrKvList.Add(new AttributeKVData() {tag = GAttributeType.Hp, value = waveConfig.hp});
        if (monsterConfig.attribute.Length > 0)
        {
            for (int i = 0; i < monsterConfig.attribute.Length; i++)
            {
                var attr = monsterConfig.attribute[i];
                attrKvList.Add(new AttributeKVData() {tag = attr[0], value = attr[1]});
            }
        }
        
        var startPosParam = BattleManager.instance.getStartPosParam(waveConfig.entry - 1, prePosIndex);
        var startPos = new Vector3(startPosParam.pos.x, startPosParam.pos.y, 0);
        var baseUnit = BattleManager.instance.monsterUnitManager.createMonsterUnit(new CreateBattleUnitParam()
        {
            unitId = unitId,
            posParam = startPosParam,
            targetPosParam = BattleManager.instance.getNextPosParam(startPosParam),
            attrKvList = attrKvList,
            moveSpeed = monsterConfig.speed,
            stationMoveSpeed = monsterConfig.speed1,
        });
        
        baseUnit.isCanMove = prePosIndex == -1;
        baseUnit.monsterData.soul = waveParam.baseSoulNum + waveParam.soulNumArr[waveParam.monterNum - 1];
        baseUnit.monsterData.exp = waveConfig.exp / (float)waveConfig.num;
        baseUnit.monsterData.waitEnterTrainTime = waveConfig.speed;
        baseUnit.monsterData.entryId = waveConfig.entry;
        baseUnit.monsterData.isRageText = false;
        baseUnit.monsterData.isBoss = monsterConfig.boss == 1;
        
        // 创建怪物对象
        DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
        {
            type = Battle2SceneType.createMonster,
            unitId = unitId,
            serialId = baseUnit.unitSerialId,
            pos = startPos,
            maxHp = baseUnit.maxHp,
            curHp = baseUnit.hp,
            preMonsterPosId = startPosParam.preMonsterPosId,
        });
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
    /// 预生成怪物
    /// </summary>
    /// <param name="platformIndex"></param>
    public void preMonsterSpawn(int platformIndex)
    {
        BattleManager.instance.battleDataManager.initPreMonsterSpawnPosIndex();
        
        float delay = 0.016F;
        var platformConfig = BattleManager.instance.platformManager.platformConfigList[platformIndex];

        // 入口生成怪物数据
        var entrySpawnMap = new SMap<int, TmpPreSpawnMonsterEntryData>();
        // 这个站台最多怪物数
        var platformMaxMonsterNum = 0;
        foreach (var waveId in platformConfig.waveid)
        {
            var tmpWaveConfig = GLevelWaveConfig.getG(waveId);
            platformMaxMonsterNum += tmpWaveConfig.num;

            if (!entrySpawnMap.tryGetValue(tmpWaveConfig.entry, out var entrySpawnData))
            {
                entrySpawnData = new TmpPreSpawnMonsterEntryData()
                {
                    spawnCount = 0,
                    maxCount = 0,
                    isOver = false,
                };
                entrySpawnMap[tmpWaveConfig.entry] = entrySpawnData;
            }
            entrySpawnData.maxCount += tmpWaveConfig.num;
        }

        var entryOverCount = 0;
        var maxEntryOverCount = entrySpawnMap.Count;

        // 已生成怪物数
        var spawnMonsterNum = 0;
        
        preMonsterTime = 0F;
        
        var maxCount = 10000;
        var count = 0;
        while (spawnMonsterNum < platformMaxMonsterNum)
        {
            preMonsterTime += delay;

            if (entryOverCount >= maxEntryOverCount)
            {
                break;
            }
            
            foreach (var waveId in platformConfig.waveid)
            {
                var waveConfig = GLevelWaveConfig.getG(waveId);
                if (waveConfig == null)
                {
                    Ctrl.errorLog("怪物波次配置异常", waveId);
                    continue;
                }

                entrySpawnMap.tryGetValue(waveConfig.entry, out var entrySpawnData);
                if (entrySpawnData.isOver)
                {
                    continue;
                }
                var maxSpawnCount = BattleManager.instance.battleDataManager.getMaxPreMonsterSpawnCount(waveConfig.entry);
                if ((entrySpawnData.spawnCount >= maxSpawnCount ||
                     entrySpawnData.spawnCount >= entrySpawnData.maxCount) && !entrySpawnData.isOver)
                {
                    entrySpawnData.isOver = true;
                    entryOverCount++;
                    continue;
                }
                
                var waveParam = getMonsterWaveParam(waveConfig);
                if (preMonsterTime >= waveParam.nextMonsterTime && waveParam.monterNum < waveConfig.num)
                {
                    waveParam.monterNum += 1;
                    spawnMonster(waveConfig.monster, waveConfig, entrySpawnData.spawnCount);
                    spawnMonsterNum += 1;
                    waveParam.nextMonsterTime += waveParam.monsterRate;
                    entrySpawnData.spawnCount += 1;
                }
            }

            monsterTime = preMonsterTime;
            count += 1;
            if (count >= maxCount)
            {
                Ctrl.errorLog("预生成怪物错误, 死循环了");
                break;
            }
        }

        foreach (var waveId in platformConfig.waveid)
        {
            var waveConfig = GLevelWaveConfig.getG(waveId);
            var waveParam = getMonsterWaveParam(waveConfig);
            waveParam.nextMonsterTime = waveParam.monsterRate * (waveParam.monterNum + 1);
        }

        // 默认第1站预生成的怪是可以移动的
        if (platformIndex == 0)
        {
            BattleManager.instance.monsterUnitManager.setMonsterCanMove();    
        }
    }

    /// <summary>
    /// 是否可以出怪
    /// </summary>
    public void setCanSpawnMonster(bool canSpawn)
    {
        canSpawnMonster = canSpawn;
    }
    
    /// <summary>
    /// 销毁战斗
    /// </summary>
    public void destroyBattle()
    {
        if (monsterWaveMap != null)
        {
            monsterWaveMap.clear();
        }
    }
}

public class TmpPreSpawnMonsterEntryData
{
    // 是否已完成
    public bool isOver;

    // 生成怪物数量
    public int spawnCount;

    // 最大数量
    public int maxCount;
}