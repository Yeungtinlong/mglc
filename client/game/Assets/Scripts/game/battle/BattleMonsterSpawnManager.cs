using System.Collections.Generic;
using ShineEngine;
using UnityEngine;

/// <summary>
/// 怪物生成管理器
/// </summary>
public class BattleMonsterSpawnManager
{
    // 波次配置(销毁战斗千万不能clear)
    public SList<GLevelWaveConfig> waveConfigList;

    public SMap<int, MonsterWaveParam> monsterWaveMap = new();
    /// <summary>
    /// 初始化波次数据
    /// </summary>
    /// <param name="waveList"></param>
    public void initWaveData(SList<GLevelWaveConfig> waveList)
    {
        waveConfigList = waveList;
    }
    
    /// <summary>
    /// 帧刷新
    /// </summary>
    /// <param name="delay"></param>
    public void onUpdate(float delay)
    {
        if (Input.GetKeyDown(KeyCode.A))
        {
            // spawnMonster();
        }

        var battleTime = DYBattleData.shareData().battleTime / 1000F;
        if (waveConfigList == null)
        {
            Ctrl.log("怪物波次未设置，无法出怪");
            return;
        }
        
        waveConfigList.forEach(waveConfig =>
        {
            var startTime = waveConfig.starttime;
            
            // 波次时间未到
            if (startTime > battleTime)
            {
                return;
            }

            var waveParam = getMonsterWaveParam(waveConfig);
            
            // 该波次已结束
            if (waveParam.isOver)
            {
                return;
            }

            if (battleTime >= waveParam.nextMonsterTime)
            {
                waveParam.monterNum++;
                
                spawnMonster(waveConfig.monster, waveConfig);
                
                // 出怪
                if (waveParam.monterNum >= waveConfig.num)
                {
                    waveParam.isOver = true;
                    return;
                }
                waveParam.nextMonsterTime += waveParam.monsterRate;
            }
        });
    }

    /// <summary>
    /// 该波怪数据
    /// </summary>
    /// <param name="wave">波次</param>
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
            };
            monsterWaveMap.Add(wave, param);
        }
        return param;
    }
    
    /// <summary>
    /// 生成怪物
    /// </summary>
    public void spawnMonster(int monsterId, GLevelWaveConfig waveConfig)
    {
        var unitId = monsterId;

        var monsterConfig = GMonsterConfig.getG(monsterId);
        var attrKvList = new List<AttributeKVData>();
        attrKvList.Add(new AttributeKVData() {tag = GAttributeType.Hp, value = waveConfig.hp});
        
        var startPosParam = BattleManager.instance.getStartPosParam(waveConfig.entry - 1);
        var startPos = new Vector3(startPosParam.pos.x, startPosParam.pos.y, 0);
        var baseUnit = BattleManager.instance.monsterUnitManager.createMonsterUnit(new CreateBattleUnitParam()
        {
            unitId = 1,
            posParam = startPosParam,
            targetPosParam = BattleManager.instance.getNextPosParam(startPosParam),
            attrKvList = attrKvList,
            moveSpeed = monsterConfig.speed,
        });
        
        // 创建怪物对象
        DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
        {
            type = Battle2SceneType.createMonster,
            unitId = unitId,
            serialId = baseUnit.unitSerialId,
            pos = startPos,
            maxHp = baseUnit.maxHp,
            curHp = baseUnit.hp,
        });
    }

    /// <summary>
    /// 销毁战斗
    /// </summary>
    public void destroyBattle()
    {
        waveConfigList = null;

        if (monsterWaveMap != null)
        {
            monsterWaveMap.clear();
        }
    }
}