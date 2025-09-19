using ShineEngine;

public class GLevelWaveConfigEx : IConfigEx
{
    // 关卡波次
    public static SMap<int, SList<GLevelWaveConfig>> levelWaveMap = new();
    
    public void onInit()
    {
        GLevelWaveConfig.getGDic().forEachValue(config =>
        {
            if (config != null)
            {
                if (!levelWaveMap.contains(config.level))
                {
                    levelWaveMap.put(config.level, new SList<GLevelWaveConfig>());
                }
                levelWaveMap.get(config.level).add(config);
            }
        });
        
        levelWaveMap.forEachValue(list =>
        {
            list.sort((o1, o2) => o1.wave - o2.wave);
        });
    }
}