using System.Collections.Generic;
using ShineEngine;

public class GEquipmentConfigEx: IConfigEx
{
    public static Dictionary<int,List<int>> equipmentQualityDic = new ();

    public void onInit()
    {
        var allEquipmentConfigs = GEquipmentConfig.getGDic();
        allEquipmentConfigs.forEachValue((cfg) =>
        {
            if (!equipmentQualityDic.ContainsKey(cfg.quality))
            {
                equipmentQualityDic.Add(cfg.quality, new ());
            }
            equipmentQualityDic[cfg.quality].Add(cfg.key);
        });
    }
}