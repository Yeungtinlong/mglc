
namespace ByteDance.Union
{
    using UnityEngine;
#if UNITY_ANDROID
//#if !UNITY_EDITOR && UNITY_ANDROID
    /// <summary>
    /// 抖音分享结果
    /// Dou yin share result.
    /// </summary>
    public sealed class LGDouYinShareResult : LGSDKBaseResult
    {
        /// <summary>
        /// 用户是否选择留在了抖音, true:留在抖音
        /// The stay in dou yin.
        /// </summary>
        public bool StayInDouYin { get; set; }

        internal void ParseAndroidObj(AndroidJavaObject androidJavaObject)
        {
            base.ParseAndroidObj(androidJavaObject);
            if (androidJavaObject == null)
            {
                return;
            }

            this.StayInDouYin = androidJavaObject.Get<bool>("stayInDouYin");
        }
    }
#endif
}
