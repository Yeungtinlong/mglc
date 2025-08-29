#if UNITY_ANDROID

using System;
using UnityEngine;

namespace ByteDance.Union
{
    public class VAndroidRealName : VAbsRealName
    {
        private static AndroidJavaObject RealNameManager =
            LGAndroidCoreObjectFactory.LGSDKCore.CallStatic<AndroidJavaObject>("getRealNameManager");


        public static void InitGlobalCallback()
        {
            // 实名制、防沉迷全局回调
            RealNameManager.Call("setAntiAddictionGlobalCallback", new AntiAddictionGlobalCallback());

            // 设置全局实名认证回调接口
            RealNameManager.Call("setGlobalRealNameAuthCallback", new LGRealNameGlobalCallback());
        }


        /// <summary>
        /// 判断当前设备是否实名
        /// </summary>
        /// <param name="onSuccess"></param>
        /// <param name="onFail"></param>
        public override void CheckDeviceRealName(Action<bool, bool> onSuccess = null, Action<int, string> onFail = null)
        {
            RealNameManager.Call("checkDeviceRealName", new LGRealNameCallback(onSuccess, onFail));
        }

        /// <summary>
        /// 实名认证
        /// 1.支持设备实名
        /// 2.支持账号实名，配置使用账号的情况下 必须先登录
        /// </summary>
        public override void RealNameAuth()
        {
            RealNameManager.Call("realNameAuth", LGAndroidCoreObjectFactory.GetActivity());
        }

        public override void Dispose()
        {
        }

        // 实名回调
        private class LGRealNameCallback : AndroidJavaProxy
        {
            private Action<bool, bool> _onSuccess;
            private Action<int, string> _onFail;

            public LGRealNameCallback(Action<bool, bool> onSuccess = null, Action<int, string> onFail = null)
                : base(LGAndroidCoreObjectFactory.Interface_RealName_Callback)
            {
                _onSuccess = onSuccess;
                _onFail = onFail;
            }

            public void onSuccess(bool isRealNameValid, bool isAdult)
            {
                if (_onSuccess != null)
                {
                    UnityDispatcher.PostTask(delegate { _onSuccess.Invoke(isRealNameValid, isAdult); });
                }
            }

            public void onFail(int errorCode, String errorMsg)
            {
                if (_onFail != null)
                {
                    UnityDispatcher.PostTask(delegate { _onFail.Invoke(errorCode, errorMsg); });
                }
            }
        }


        // 防沉迷全局回调
        private sealed class AntiAddictionGlobalCallback : AndroidJavaProxy
        {
            public AntiAddictionGlobalCallback() : base(LGAndroidCoreObjectFactory
                .Interface_AntiAddiction_Global_Callback)
            {
            }

            // 触发防沉迷策略
            public void onTriggerAntiAddiction(AndroidJavaObject authGlobalResult)
            {
                if (GlobalAntiAddictionCallback != null)
                {
                    var errorNo = authGlobalResult.Call<int>("getErrNo");
                    var errorMsg = authGlobalResult.Call<string>("getErrMsg");
                    var autoPopup = authGlobalResult.Get<bool>("autoPopup");
                    var canPlayTime = authGlobalResult.Get<int>("canPlayTime"); // 剩余能玩时间，单位为分钟
                    var antiAddictionResult = new VAntiAddictionResult();
                    switch (errorNo)
                    {
                        case -5001:
                            antiAddictionResult.LimitType = VAntiAddictionLimitType.TeenagerOnlineTimeLimit;
                            break;
                        case -5002:
                            antiAddictionResult.LimitType = VAntiAddictionLimitType.TeenagerInLimitDuration;
                            break;
                        case -5003:
                            antiAddictionResult.LimitType = VAntiAddictionLimitType.GuestRecreate;
                            break;
                        case -5004:
                            antiAddictionResult.LimitType = VAntiAddictionLimitType.GuestExperienceTimeLimit;
                            break;
                        case -5005:
                            antiAddictionResult.LimitType = VAntiAddictionLimitType.PreReminder;
                            break;
                    }

                    antiAddictionResult.CanPlayTime = canPlayTime;
                    antiAddictionResult.AutoPopup = autoPopup;
                    UnityDispatcher.PostTask(delegate { GlobalAntiAddictionCallback.Invoke(antiAddictionResult); });
                }
            }
        }

        // 全局实名认证回调接口
        private sealed class LGRealNameGlobalCallback : AndroidJavaProxy
        {
            public LGRealNameGlobalCallback() : base(LGAndroidCoreObjectFactory.Interface_RealName_Callback)
            {
            }

            public void onSuccess(bool isRealNameValid, bool isAdult)
            {
                if (GlobalRealNameSuccessCallback != null)
                {
                    UnityDispatcher.PostTask(delegate { GlobalRealNameSuccessCallback.Invoke(isAdult); });
                }
            }

            public void onFail(int errorCode, String errorMsg)
            {
                if (GlobalRealNameFailCallback != null)
                {
                    UnityDispatcher.PostTask(delegate { GlobalRealNameFailCallback.Invoke(errorCode, errorMsg); });
                }
            }
        }
    }
}
#endif