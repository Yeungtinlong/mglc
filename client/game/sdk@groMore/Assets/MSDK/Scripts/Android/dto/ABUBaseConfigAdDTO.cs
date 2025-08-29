
namespace ByteDance.Union
{
    using UnityEngine;
//#if UNITY_ANDROID
#if !UNITY_EDITOR && UNITY_ANDROID

    /// <summary>
    /// 广告参数构建类
    /// The Ad DTO for android.
    /// </summary>
    public class ABUBaseConfigAdDTO
    {
        public const int ORIENTATION_VERTICAL = 1;
        // 屏幕方向 ：水平
        public const int ORIENTATION_HORIZONTAL = 2;

        /// <summary>
        /// Initializes a new instance of the <see cref="T:ByteDance.Union.LGBaseConfigAdDTO"/> class.
        /// </summary>
        public ABUBaseConfigAdDTO()
        {
        }

        internal AndroidJavaObject JavaObject { get; set; }

        /// <summary>
        /// Gets or sets the code identifier.
        /// </summary>
        /// <value>The code identifier.</value>
        public void SetCodeID(string codeID)
        {
        }
        
        /// <summary>
        /// Gets or sets the size of the image.
        /// </summary>
        /// <value>The size of the image.</value>
        public void SetExpectedImageSize(ExpectedImageSize ImageSize)
        {
        }

        /// <summary>
        /// Gets or sets a value indicating whether this <see cref="T:ByteDance.Union.LGBaseConfigAdDTO"/> sup deek link.
        /// </summary>
        /// <value><c>true</c> if sup deek link; otherwise, <c>false</c>.</value>
        public void SetSupDeepLink(bool supDeepLink)
        {
        }

        /// <summary>
        /// Gets or sets the request ad count.
        /// </summary>
        /// <value>The request ad count.</value>
        public void  SetRequestAdCount(int count)
        {
        }

        /// <summary>
        /// Sets the video play orientation.
        /// </summary>
        /// <param name="orientation">Orientation.</param>
        public void SetVideoPlayOrientation(int orientation)
        {
        }

        /// <summary>
        /// 设置当前广告是否是模板广告
        /// </summary>
        /// <param name="isExpressAd">是否是模板广告</param>
        public void SetCurrentAdIsExpress(bool isExpressAd)
        {
        }

        /// <summary>
        /// Expected image size.
        /// </summary>
        public class ExpectedImageSize
        {
            /// <summary>
            /// Gets or sets the width.
            /// </summary>
            /// <value>The width.</value>
            public int Width { get; set; }

            /// <summary>
            /// Gets or sets the height.
            /// </summary>
            /// <value>The height.</value>
            public int Height { get; set; }

            /// <summary>
            /// Initializes a new instance of the <see cref="T:ByteDance.Union.LGBaseConfigAdDTO.ExpectedImageSize"/> class.
            /// </summary>
            /// <param name="width">Width.</param>
            /// <param name="height">Height.</param>
            public ExpectedImageSize(int width, int height)
            {
            }
        }

        /// <summary>
        /// AD Type.
        /// </summary>
        public enum AdType
        {
            /// <summary>
            /// The type native banner.
            /// </summary>
            TYPE_NATIVE_BANNER = 1,

            /// <summary>
            /// The type full screen video.
            /// </summary>
            TYPE_FULL_SCREEN_VIDEO = 8,

            /// <summary>
            /// The type reward video.
            /// </summary>
            TYPE_REWARD_VIDEO = 7,
        }
    }
#endif
}
