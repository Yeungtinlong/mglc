
namespace ByteDance.Union
{
    using UnityEngine;
#if UNITY_ANDROID
//#if !UNITY_EDITOR && UNITY_ANDROID
    /// <summary>
    /// Dou yin share result.
    /// </summary>
    public sealed class LGAIVideoEditorShareResult : LGSDKBaseResult
    {
        /// <summary>
        /// 智能视频编辑后的视频路径
        /// The ai edited video path.
        /// </summary>
        public string AiEditedVideoPath { get; set; }

        /// <summary>
        /// 用户是否选择留在了抖音, true:留在抖音
        /// The stay in dou yin.
        /// </summary>

        public bool StayInDouYin { get; set; }


        internal void ParseAndroidObj(AndroidJavaObject androidJavaObject)
        {
            if (androidJavaObject == null)
            {
                return;
            }
            base.ParseAndroidObj(androidJavaObject);
            this.AiEditedVideoPath = androidJavaObject.Get<string>("aiEditedVideoPath");
            this.StayInDouYin = androidJavaObject.Get<bool>("stayInDouYin");
        }
    }
#endif
}
