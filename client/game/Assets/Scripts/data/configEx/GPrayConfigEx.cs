using System.Collections.Generic;
using ShineEngine;

public class GPrayConfigEx: IConfigEx
{
    public static List<GPrayConfig> allPrayList = new List<GPrayConfig>();

    public void onInit()
    {
        var allPrayCfg = GPrayConfig.getGDic();
        allPrayCfg.forEachValue((cfg) =>
        {
            allPrayList.Add(cfg);
        });
    }
}