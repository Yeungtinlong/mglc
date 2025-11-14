using ShineEngine;

/// <summary>
/// 等待进入列车
/// </summary>
public partial class BattleMonsterUnitManager : BattleUnitManager
{
    public SMap<int, BattleMonsterWaitData> entryMap = new ();
    
    public void entryUpdate(float delay)
    {
        if (entryMap.Count == 0)
        {
            return;
        }

        foreach (var waitData in entryMap)
        {
            var unitSerialIdList = waitData.unitSerialIdList;
            waitData.lastTime += delay;
            
            if (unitSerialIdList.Count == 0)
            {
                continue;
            }
            
            var unit = getUnitBySerialId(unitSerialIdList[0]);
            if (unit == null || unit.monsterData == null)
            {
                continue;
            }
        
            var maxTime = unit.monsterData.waitEnterTrainTime;
            
            // 如果是第一个直接进入，无需排队
            if (waitData.isFirst)
            {
                maxTime = 0;
                waitData.isFirst = false;
            }
            if (waitData.lastTime < maxTime)
            {
                continue;
            }
            unit.monsterData.isWaitEnterTrain = false;
            unitSerialIdList.remove(0);
        
            waitData.lastTime = 0;
        }
    }

    /// <summary>
    /// 等待进入列车
    /// </summary>
    /// <param name="unitSerialId"></param>
    public void waitEnterTrain(int entryId, int unitSerialId)
    {
        if (!entryMap.tryGetValue(entryId, out var waitData))
        {
            waitData = new BattleMonsterWaitData()
            {
                isFirst = true,
                lastTime = 0,
                unitSerialIdList = new SList<int>()
            };
            entryMap[entryId] = waitData;
        }
        
        waitData.unitSerialIdList.Add(unitSerialId);
    }

    /// <summary>
    /// 重置等待数据
    /// </summary>
    public void resetWaitDataFirst()
    {
        foreach (var waitData in entryMap)
        {
            waitData.isFirst = true;
        }
    }
    
    public void entryClear()
    {
        entryMap.clear();
    }
}