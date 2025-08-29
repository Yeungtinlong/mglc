using System.Collections.Generic;
using ShineEngine;

public class GUnitLevelConfigEx: IConfigEx
{
    public static Dictionary<int,List<int>> unitLevelDic = new ();

    public void onInit()
    {
        var allUnitLevelConfigs = GUnitLevelConfig.getGDic();
        allUnitLevelConfigs.forEachValue((cfg) =>
        {
            if (!unitLevelDic.ContainsKey(cfg.unitId))
            {
                unitLevelDic.Add(cfg.unitId, new ());
            }
            unitLevelDic[cfg.unitId].Add(cfg.key);
        });
        foreach (var levelList in unitLevelDic.Values)
        {
            levelList.Sort();
        }
    }
}