using System.Collections.Generic;
using ShineEngine;
using UnityEngine;

/// <summary>
/// 战斗数据
/// </summary>
public partial class BattleDataManager
{
    // 路径点数据
    public List<List<PathPos>> pathList = new ();

    // 预生成怪物位置点数据
    public SMap<int, SList<MonsterSpawnPos>> preMonsterSpawnPosMap = new ();
    
    // 生成怪物位置点数据
    public SMap<int, SList<MonsterSpawnPos>> monsterSpawnPosMap = new ();

    /// <summary>
    /// 最大预生成怪数量
    /// </summary>
    /// <param name="entry"></param>
    /// <returns></returns>
    public int getMaxPreMonsterSpawnCount(int entry)
    {
        if (!preMonsterSpawnPosMap.contains(entry))
        {
            return 0;
        }
        return preMonsterSpawnPosMap[entry].Count;
    }

    /// <summary>
    /// 预生成怪入口数
    /// </summary>
    /// <returns></returns>
    public int getMaxPreEntryCount()
    {
        return preMonsterSpawnPosMap.Count;
    }
    
    /// <summary>
    /// 怪物生成点
    /// </summary>
    /// <param name="entry"></param>
    /// <returns></returns>
    public SList<MonsterSpawnPos> monsterSpawnPosList(int entry)
    {
        return monsterSpawnPosMap[entry];
    }
    
    /// <summary>
    /// 获取起始位置点
    /// </summary>
    /// <param name="startIndex">第几条路径(-1)</param>
    /// <param name="prePosIndex">预生成的第几个怪</param>
    /// <returns></returns>
    public PathPosParam getStartPosParam(int startIndex, int prePosIndex = -1)
    {
        MonsterSpawnPos spawnPosData = null;
        if (prePosIndex >= 0)
        {
            spawnPosData = preMonsterSpawnPosMap[startIndex + 1].get(prePosIndex);
        }
        else
        {
            var tmpList = monsterSpawnPosMap[startIndex + 1];
            spawnPosData = tmpList[MathUtils.randomRange2(0, tmpList.Count - 1)];
        }
        return new PathPosParam()
        {
            startIndex = startIndex,
            posIndex = 0,
            nextIndex = 0,
            pos = spawnPosData.pos,
            dir = spawnPosData.dir,
            isEntryTrain = false,
            preMonsterPosId = spawnPosData.preMonsterPosId,
        };
    }

    /// <summary>
    /// 获取下一个位置点
    /// </summary>
    /// <param name="param"></param>
    /// <returns></returns>
    public PathPosParam getNextPosParam(PathPosParam param)
    {
        if (param.nextIndex == -1) return null;
        
        var pathPos = pathList[param.startIndex][param.nextIndex];
        return new PathPosParam()
        {
            startIndex = param.startIndex,
            posIndex = pathPos.posIndex,
            nextIndex = pathPos.nextIndex,
            pos = getRandomPos(pathPos.bounds),
            dir = pathPos.dir,
            isEntryTrain = pathPos.isEntryTrain,
            isEntryPos = pathPos.isEntryPos,
        };
    }
    
    /// <summary>
    /// 获取随机位置
    /// </summary>
    /// <param name="posObj"></param>
    /// <returns></returns>
    public Vector2 getRandomPos(Bounds bounds)
    {
        float randomX = Random.Range(bounds.min.x, bounds.max.x);
        float randomY = Random.Range(bounds.min.y, bounds.max.y);
        
        return new Vector2(randomX, randomY);
    }
}