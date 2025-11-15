using ShineEngine;

/// <summary>
/// 关卡站台
/// </summary>
public class GLevelPlatformConfigEx : IConfigEx
{
    // 关卡波次
    public static SMap<int, SList<GLevelPlatformConfig>> levelPlatformMap = new();
    
    public void onInit()
    {
        GLevelPlatformConfig.getGDic().forEachValue(config =>
        {
            if (config != null)
            {
                if (!levelPlatformMap.contains(config.level))
                {
                    levelPlatformMap.put(config.level, new SList<GLevelPlatformConfig>());
                }
                levelPlatformMap.get(config.level).add(config);
            }
        });
        
        var levelList = GLevelConfig.getGDic().getSortedKeyList();
        foreach (var level in levelList)
        {
            if (levelPlatformMap[level] == null)
            {
                levelPlatformMap[level] = levelPlatformMap[111];
            }
        }
        
        levelPlatformMap.forEachValue(list =>
        {
            list.sort((o1, o2) => o1.wave - o2.wave);
        });
    }
}