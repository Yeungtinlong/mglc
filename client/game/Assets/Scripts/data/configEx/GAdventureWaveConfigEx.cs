using System.Collections.Generic;

public class GAdventureWaveConfigEx : IConfigEx
{
    private static Dictionary<int, List<GAdventureWaveConfig>> advWaveDict =
        new Dictionary<int, List<GAdventureWaveConfig>>();

    public void onInit()
    {
        var allPlaceCfg = GAdventurePlaceConfig.getGDic();
        allPlaceCfg.forEach((id, cfg) =>
        {
            if (!advWaveDict.ContainsKey(id))
            {
                advWaveDict.Add(id,new List<GAdventureWaveConfig>());
            }

            for (var i = 0; i < cfg.waveArr.Length; i++)
            {
                advWaveDict[id].Add(GAdventureWaveConfig.getG(cfg.waveArr[i]));
            }
        });
    }

    public static List<GAdventureWaveConfig> getAdvWaveList(int placeId)
    {
        List<GAdventureWaveConfig> waveCfgList = new List<GAdventureWaveConfig>();

        advWaveDict.TryGetValue(placeId, out waveCfgList);

        return waveCfgList;
    }
}