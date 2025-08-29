namespace ByteDance.Union
{
    /// <summary>
    /// 防沉迷结果.
    /// </summary>
    public class VAntiAddictionResult
    {
        /// <summary>
        /// 触发防沉迷后的限定类型.
        /// </summary>
        public VAntiAddictionLimitType LimitType;

        /// <summary>
        /// 剩余游戏能玩多长时间，单位为分钟，对应的防沉迷限定类型为LGAntiAddictionLimitType.PreReminder
        /// </summary>
        public int CanPlayTime;

        /// <summary>
        /// * 是否已自动弹窗提示
        /// true：已自动弹窗提示，需要强制关闭游戏
        /// false：未弹窗提示
        /// </summary>
        public bool AutoPopup;
    }
}