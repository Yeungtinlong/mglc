using UnityEngine;

#if UNITY_ANDROID

namespace ByteDance.Union
{
    public class LGAndroidApm : LGAbsApm
    {
        /// <summary>
        /// 上报崩溃
        /// </summary>
        /// <param name="stackTrace"></param>
        public override void ReportException(string stackTrace)
        {
            var runnable = new AndroidJavaRunnable(() =>
            {
                try
                {
                    LGAndroidCoreObjectFactory.LGSDKCore.CallStatic("reportException", "unityCrashType", stackTrace);
                }
                catch
                {
                    // ignore
                }
            });
            LGAndroidCoreObjectFactory.GetActivity().Call("runOnUiThread", runnable);
        }

        /// <summary>
        /// 触发崩溃，用于测试 apm
        /// </summary>
        public override void TriggerCrash()
        {
            var runnable = new AndroidJavaRunnable(() =>
            {
                    LGAndroidCoreObjectFactory.LGSDKCore.CallStatic("triggerCrash");
            });
            LGAndroidCoreObjectFactory.GetActivity().Call("runOnUiThread", runnable);
        }

        /// <summary>
        /// 添加tags，在崩溃异常信息上报时会携带上传的参数
        /// </summary>
        /// <param name="key"></param>
        /// <param name="value"></param>
        public override void AddApmTags(string key, string value)
        {
            var runnable = new AndroidJavaRunnable(() =>
            {
                LGAndroidCoreObjectFactory.LGSDKCore.CallStatic("addApmTags", key, value);
            });
            LGAndroidCoreObjectFactory.GetActivity().Call("runOnUiThread", runnable);
        }
        
        public override void Dispose()
        {
            
        }
    }
}
#endif