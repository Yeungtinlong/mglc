
namespace ByteDance.Union
{
    using UnityEngine;
#if UNITY_EDITOR || (!UNITY_ANDROID && !UNITY_IOS)
    /// <summary>
    /// Game SDK Base Result.
    /// </summary>
    public class LGSDKBaseResult
    {
        /// <summary>
        /// Gets or sets the errno.
        /// </summary>
        /// <value>The errno.</value>
        public int Errno { get; set; }

        /// <summary>
        /// Gets or sets the error message.
        /// </summary>
        /// <value>The error message.</value>
        public string ErrMsg { get; set; }

        internal void ParseAndroidObj(AndroidJavaObject androidJavaObject)
        {
        }
    }
#endif
}
