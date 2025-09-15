using ShineEngine;

/// <summary>
/// 英雄
/// </summary>
public partial class UserSystem
{
    /// <summary>
    /// 炮台升级
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    public void onTurretLevel(EventTurretLevelData evt)
    {
        UserSystemUtils.turretLevel(evt);
    }
}