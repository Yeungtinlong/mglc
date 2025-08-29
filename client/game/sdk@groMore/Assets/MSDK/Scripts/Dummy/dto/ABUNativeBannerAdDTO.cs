
namespace ByteDance.Union
{
    using UnityEngine;
#if UNITY_EDITOR || (!UNITY_ANDROID && !UNITY_IOS)

    /// <summary>
    /// 原生Banner 广告参数构造类
    /// LGNative banner ad dto.
    /// </summary>
    public sealed class ABUNativeBannerAdDTO : ABUBaseConfigAdDTO
    {
        public ABUNativeBannerAdDTO() : base()
        {
        }
    }
#endif
}
