using ShineEngine;
using UnityEngine;

public partial class TrainUIManager
{
    // 站台
    public GameObject stationObj1;

    // 预生成怪物点位置id 和 对象的映射关系(通过id可以找到该对象，更新怪物位置使用)
    public SMap<int, GameObject> idObjMap = new SMap<int, GameObject>();
    
    /// <summary>
    /// 站台
    /// </summary>
    private void stationStart()
    {
        if (stationObj1 != null)
        {
            return;
        }
        
        stationObj1 = transform.Find("station1").gameObject;
        if (stationObj1.GetComponent<StationUI>() == null)
        {
            stationObj1.AddComponent<StationUI>();
        }
    }
    
    /// <summary>
    /// 站台移动
    /// </summary>
    public void stationMove()
    {
        stationObj1.GetComponent<StationUI>().stationMove();
    }
    
    /// <summary>
    /// 重置位置
    /// </summary>
    public void stationPosReset()
    {
        stationObj1.GetComponent<StationUI>().stationPosReset();
    }

    /// <summary>
    /// 移动站台到顶部
    /// </summary>
    public void setStationToTop()
    {
        stationObj1.GetComponent<StationUI>().setStationToTop();
        initStationData();
    }
    
    /// <summary>
    /// 火车进站了(站台开始移动)
    /// </summary>
    public void trainEnterStation()
    {
        stationObj1.GetComponent<StationUI>().trainEnterStation();
    }

    public void initStationData()
    {
        stationStart();
        
        var param = new Scene2BattleParam()
        {
            type = Scene2BattleType.monsterSpawnPos,
        };
        
        // 怪物生成点
        monsterSpawnPos(param);
        
        // 设置怪物行走路径点
        BattleManager.instance.scene2BattleAction?.Invoke(param);
    }
    
    /// <summary>
    /// 怪物生成点
    /// </summary>
    /// <param name="param"></param>
    public void monsterSpawnPos(Scene2BattleParam param)
    {
        var monsterSpawnPosList = stationObj1.GetComponentsInChildren<MonsterSpawnPosUI>();
        
        // 预生成点列表
        var preSpawnMap = new SMap<int, SList<MonsterSpawnPos>>();
        var spawnMap = new SMap<int, SList<MonsterSpawnPos>>();
        
        for (int i = 0; i < monsterSpawnPosList.Length; i++)
        {
            var posComp = monsterSpawnPosList[i];
            var pathNum = posComp.pathNum;
            if (pathNum == 0)
            {
                Ctrl.errorLog("怪物生成点{0}未配置路径", posComp.gameObject.name);
                continue;
            }
            
            if (posComp.isPreMonsterSpawn)
            {
                if (!preSpawnMap.tryGetValue(pathNum, out var preSpawnList))
                {
                    preSpawnList = new SList<MonsterSpawnPos>();
                    preSpawnMap[pathNum] = preSpawnList;
                }

                var posId = getPosId(pathNum, preSpawnList.Count);
                preSpawnList.add(new MonsterSpawnPos()
                {
                    pos = posComp.initPos,
                    dir = posComp.dir,
                    isPreSpawn = true,
                    preMonsterPosId = posId,
                });
                
                idObjMap[posId] = posComp.gameObject;
            }
            else
            {
                if (!spawnMap.tryGetValue(pathNum, out var spawnList))
                {
                    spawnList = new SList<MonsterSpawnPos>();
                    spawnMap[pathNum] = spawnList;
                }
                spawnList.add(new MonsterSpawnPos()
                {
                    pos = posComp.initPos,
                    dir = posComp.dir,
                    isPreSpawn = false,
                    preMonsterPosId = 0,
                });
            }
        }

        param.preMonsterSpawnMap = preSpawnMap;
        param.monsterSpawnMap = spawnMap;
    }
    
    /// <summary>
    /// 位置点Id
    /// </summary>
    /// <param name="pathNum"></param>
    /// <param name="index"></param>
    /// <returns></returns>
    public int getPosId(int pathNum, int index)
    {
        return pathNum * 1000 + index;
    }
}