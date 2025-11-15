using ShineEngine;

public class GLevelPresetConfigEx : IConfigEx
{
    // 基座加成
    public static SMap<int, SMap<int, GLevelPresetConfig>> presetMap = new ();
    
    public void onInit()
    {
        GLevelPresetConfig.getGDic().forEachValue(tmpConfig =>
        {
            if (tmpConfig.baseid == 0 || tmpConfig.level == 0)
            {
                return;
            }

            if (!presetMap.tryGetValue(tmpConfig.level, out var tmpMap))
            {
                tmpMap = new SMap<int, GLevelPresetConfig>();
                presetMap.put(tmpConfig.level, tmpMap);
            }
            tmpMap[tmpConfig.baseid] = tmpConfig;
        });
    }
}