namespace ByteDance.Union
{
#if !UNITY_EDITOR && UNITY_ANDROID

    /// <summary>
    /// 录屏操作枚举类
    /// Screen record operate.
    /// </summary>
    public enum LGScreenRecordOperate
    {
        /// <summary>
        /// The start.
        /// </summary>
        START,

        /// <summary>
        /// The pause.
        /// </summary>
        PAUSE,

        /// <summary>
        /// The resume.
        /// </summary>
        RESUME,

        /// <summary>
        /// The stop.
        /// </summary>
        STOP,
    }
#endif
}
