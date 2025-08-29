
namespace ByteDance.Union
{
    using UnityEngine;
#if UNITY_EDITOR || (!UNITY_ANDROID && !UNITY_IOS)

    /// <summary>
    /// 全屏视频广告参数构造类
    /// Full screen video ad dto.
    /// </summary>
    public sealed class ABUFullScreenVideoAdDTO : ABUBaseConfigAdDTO
    {
        public ABUFullScreenVideoAdDTO() : base()
        {
        }
    }
#endif
}
