namespace ByteDance.Union
{
    /// <summary>
    /// 防沉迷限定类型.
    /// </summary>
    public enum VAntiAddictionLimitType
    {
        // 默认类型
        None,

        // 未成年用户在线时长用尽
        TeenagerOnlineTimeLimit,

        // 未成年用户处于限制时间段（宵禁20：00-8：00期间）
        TeenagerInLimitDuration,

        // 游客重复创建
        GuestRecreate,

        // 游客体验时长用尽
        GuestExperienceTimeLimit,

        // 前置提醒（剩余时间提醒）
        PreReminder,
    }
}