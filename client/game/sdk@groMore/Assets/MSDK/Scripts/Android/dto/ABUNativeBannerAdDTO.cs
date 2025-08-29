
namespace ByteDance.Union
{
    using UnityEngine;
//#if UNITY_ANDROID
#if !UNITY_EDITOR && UNITY_ANDROID
    using System;
    using System.Collections.Generic;
    using System.Runtime.InteropServices;

    /// <summary>
    /// 原生广告参数构建类
    /// Douyin share dto.
    /// </summary>
    public sealed class ABUNativeBannerAdDTO : ABUBaseConfigAdDTO
    {
    private bool disposed;

        public ABUNativeBannerAdDTO()
        {

        }

        ~ABUNativeBannerAdDTO()
        {
            this.Dispose(false);
        }

        public void Dispose()
            {
                this.Dispose(true);
                GC.SuppressFinalize(this);
            }

        public void Dispose(bool disposing)
        {
            if (this.disposed)
            {
                return;
            }

            this.disposed = true;
        }
    }
#endif
}
