
namespace ByteDance.Union
{
   
//#if UNITY_ANDROID
#if !UNITY_EDITOR && UNITY_ANDROID
    using System;
    using System.Collections.Generic;
    using System.Runtime.InteropServices;
    using UnityEngine;

    /// <summary>
    /// 全屏视频广告参数构建类
    /// Douyin share dto.
    /// </summary>
    public sealed class ABUFullScreenVideoAdDTO : ABUBaseConfigAdDTO
    {
        /// <summary>
        /// The default width of the expected image.
        /// </summary>
        public const int DEFAULT_EXPECTED_IMAGE_WIDTH = 1080;

        /// <summary>
        /// The default width of the expected image.
        /// </summary>
        public const int DEFAULT_EXPECTED_IMAGE_HEIGHT = 1920;

        /// <summary>
        /// Sets the interaction listener for this Ad.
        /// </summary>
        public void SetFullScreenVideoAdInteractionListener(
            ABUFullScreenVideoAdInteractionCallback listener)
        {
          
        }

        /// <summary>
        /// Sets the download listener.
        /// </summary>
        public void SetDownloadListener(ABUAppDownloadCallback listener)
        {
        }

        private bool disposed;
            
            public ABUFullScreenVideoAdDTO()
            {
                
            }

            ~ABUFullScreenVideoAdDTO()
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

            //this.JavaObject = new AndroidJavaObject(
            //        "com.ss.union.sdk.ad.dto.LGFullScreenVideoAdDTO");

            //Debug.Log("LGFullScreenVideoAdDTO" + this.JavaObject);
            //if (this.JavaObject != null)
            //{
            //    this.JavaObject.Set<AndroidJavaObject>("context", LightGameSDK.GetActivity());
            //}

            //this.SupDeekLink = true;
            //this.VideoPlayOrientation = ORIENTATION_HORIZONTAL;
            //this.ImageSize = new ExpectedImageSize(DEFAULT_EXPECTED_IMAGE_WIDTH, DEFAULT_EXPECTED_IMAGE_HEIGHT);
    }
#endif
}
