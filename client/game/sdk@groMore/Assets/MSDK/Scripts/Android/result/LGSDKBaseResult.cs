
namespace ByteDance.Union
{
    using UnityEngine;
//#if UNITY_ANDROID
#if !UNITY_EDITOR && UNITY_ANDROID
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
            if (androidJavaObject == null)
            {
                return;
            }

            this.Errno = androidJavaObject.Call<int>("getErrNo");
            this.ErrMsg = androidJavaObject.Call<string>("getErrMsg");
        }
    }
#endif
}
