
namespace ByteDance.Union
{

    using UnityEngine;
#if UNITY_ANDROID
//#if !UNITY_EDITOR && UNITY_ANDROID
    /// <summary>
    /// Dou yin share result.
    /// </summary>
    public sealed class LGScreenRecordResult : LGSDKBaseResult
    {

        /// <summary>
        /// 获取录屏生成的视频文件路径
        /// Gets or sets the record file path.
        /// </summary>
        /// <value>The record file path.</value>
        public string RecordFilePath { get; set; }

        internal void ParseAndroidObj(AndroidJavaObject androidJavaObject)
        {
            base.ParseAndroidObj(androidJavaObject);
            if (androidJavaObject == null)
            {
                return;
            }

            this.RecordFilePath = androidJavaObject.Get<string>("recordFilePath");
        }
    }
#endif
}
