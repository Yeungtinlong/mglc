#if UNITY_ANDROID

using UnityEngine;

namespace ByteDance.Union
{
    public class LGAndroidDebug : LGAbsDebug
    {
        
        /// <summary>
        /// 展示三方SDK版本.
        /// </summary>
        public override void ShowSdkVersion()
        {
            LGAndroidCoreObjectFactory.GetDebugService().Call("showSdkVersion");
        }

        /// <summary>
        /// 获取 摸摸鱼 SDK 版本.
        /// </summary>
        /// <returns></returns>
        public override string GetSDKVersion()
        {
            return LGAndroidCoreObjectFactory.GetDebugService().Call<string>("getSdkVersion");
        }

        /// <summary>
        /// 播放背景音乐.
        /// </summary>
        public override void PlayBackgroundMusic()
        {
            LGAndroidCoreObjectFactory.GetDebugService().Call("playBackgroundMusic");
        }

        /// <summary>
        /// 关闭背景音乐.
        /// </summary>
        public override void StopBackgroundMusic()
        {
            LGAndroidCoreObjectFactory.GetDebugService().Call("stopBackgroundMusic");
        }
    }
}
#endif