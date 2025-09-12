using ShineEngine;

/// <summary>
/// 英雄
/// </summary>
public partial class UserSystem
{
    /// <summary>
    /// 英雄升级
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    public void onHeroLevel(EventHeroLevelData evt)
    {
        UserSystemUtils.heroLevel(evt.id);
    }
}