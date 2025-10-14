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
        
            var maxTime = unit.monsterData.waitEnterTrainTime <= 0 ? 1F : unit.monsterData.waitEnterTrainTime;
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
                lastTime = 0,
                unitSerialIdList = new SList<int>()
            };
            entryMap[entryId] = waitData;
        }
        waitData.unitSerialIdList.Add(unitSerialId);
    }

    public void entryClear()
    {
        entryMap.clear();
    }
}