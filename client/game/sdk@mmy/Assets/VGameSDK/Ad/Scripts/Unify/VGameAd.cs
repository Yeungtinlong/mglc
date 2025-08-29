namespace ByteDance.Union
{
    /// <summary>
    /// 广告模块
    /// </summary>
    public class VGameAd
    {
        /// <summary>
        /// 获取摸摸鱼广告服务
        /// </summary>
        /// <returns></returns>
        public static VAdService AdService()
        {
            return VAdService.Instance;
        }
    }
}