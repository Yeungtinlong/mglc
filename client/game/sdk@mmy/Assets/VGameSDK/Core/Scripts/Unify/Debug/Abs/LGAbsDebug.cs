namespace ByteDance.Union
{
    /// <summary>
    /// debug相关抽象类.
    /// </summary>
    public abstract class LGAbsDebug
    {
        /// <summary>
        /// 展示sdk版本号.
        /// </summary>
        public abstract void ShowSdkVersion();

        /// <summary>
        /// 获取sdk版本号.
        /// </summary>
        public abstract string GetSDKVersion();

        /// <summary>
        /// 播放背景音乐.
        /// </summary>
        public abstract void PlayBackgroundMusic();

        /// <summary>
        /// 停止播放背景音乐.
        /// </summary>
        public abstract void StopBackgroundMusic();
    }
}