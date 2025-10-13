using ShineEngine;

/// <summary>
/// 怪物战斗单位
/// </summary>
public partial class BattleMonsterUnitManager : BattleUnitManager
{
    // 上个怪物进入时间 
    public float lastEntryTime = 0F;

    // 等待进入列车的怪物列表
    public SList<int> unitSerialIdList = new SList<int>();
    
    public void entryUpdate(float delay)
    {
        lastEntryTime += delay;
        
        if (unitSerialIdList.Count == 0)
        {
            return;
        }

        var unit = getUnitBySerialId(unitSerialIdList[0]);
        if (unit == null || unit.monsterData == null)
        {
            return;
        }
        
        var maxTime = unit.monsterData.waitEnterTrainTime <= 0 ? 1F : unit.monsterData.waitEnterTrainTime;
        if (lastEntryTime < maxTime)
        {
            return;
        }
        unit.monsterData.isWaitEnterTrain = false;
        unitSerialIdList.remove(0);
        
        setLastEntryTime(0);
    }

    /// <summary>
    /// 设置上个怪物进入时间 
    /// </summary>
    /// <param name="time"></param>
    public void setLastEntryTime(float time)
    {
        lastEntryTime = time;
    }

    /// <summary>
    /// 等待进入列车
    /// </summary>
    /// <param name="unitSerialId"></param>
    public void waitEnterTrain(int unitSerialId)
    {
        unitSerialIdList.add(unitSerialId);
    }

    public void entryClear()
    {
        lastEntryTime = 0F;
        unitSerialIdList.clear();
    }
}