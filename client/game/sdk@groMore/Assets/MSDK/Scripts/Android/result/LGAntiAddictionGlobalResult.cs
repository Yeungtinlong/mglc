
namespace ByteDance.Union
{

    using UnityEngine;
#if UNITY_ANDROID
//#if !UNITY_EDITOR && UNITY_ANDROID
    /// <summary>
    /// anti addiction result.
    /// </summary>
    public sealed class LGAntiAddictionGlobalResult : LGSDKBaseResult
    {
        /// <summary>
        /// 触发防沉迷时，是否关闭当前应用
        /// whether or not close app when trigger anti adiction.
        /// </summary>
        public bool ExitApp { get; set; }

        /// <summary>
        /// 解析数据
        /// </summary>
        /// <param name="androidJavaObject"></param>
        internal void ParseAndroidObj(AndroidJavaObject androidJavaObject)
        {
            base.ParseAndroidObj(androidJavaObject);
            if (androidJavaObject == null)
            {
                return;
            }

            this.ExitApp = androidJavaObject.Get<bool>("exitApp");
        }
    }
#endif
}
