using ShineEngine;

/// <summary>
/// 红点
/// </summary>
public partial class UserSystem
{
    /// <summary>
    /// 红点解锁
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    public void onRedPointUnlock(EventRedPointUnlockData evt)
    {
        if (evt.id > 0)
        {
            UserSystemUtils.getRedPosition(evt.id).isUnlock = true;    
        }
    }
}