using System;
using UnityEngine;

#if UNITY_ANDROID

namespace ByteDance.Union
{
    public class VAndroidCoreBase : VAbsCoreBase
    {
        public override void Init(Action<VInitSuccessInfo> successCallback, Action<int, string> failCallBack)
        {
            var runnable = new AndroidJavaRunnable(() =>
            {
                try
                {
                    var initCallBackProxy = new SDKInitCallback(successCallback, failCallBack);
                    LGAndroidCoreObjectFactory.LGSDKCore.CallStatic("init", LGAndroidCoreObjectFactory.GetActivity(),
                        initCallBackProxy);
                }
                catch
                {
                }
            });
            LGAndroidCoreObjectFactory.GetActivity().Call("runOnUiThread", runnable);
        }

        /// <summary>
        /// 调起原生浏览器
        /// </summary>
        /// <param name="url"></param>
        public override void Android_StartBrowser(string url)
        {
            LGAndroidCoreObjectFactory.GetAddedService().Call("startBrowser", url);
        }

        /// <summary>
        /// 注册H5与游戏交互，跳转到游戏界面
        /// </summary>
        /// <param name="deeplinkFromInnerCallback">回调.</param>
        public override void Android_RegisterDeepLinkInnerCallBack(Action<string> deeplinkFromInnerCallback)
        {
            LGAndroidCoreObjectFactory.GetAddedService().Call(
                "registerDeeplinkInnerCallback",
                new DeepLinkInnerCallback(deeplinkFromInnerCallback));
        }

        public override void OpenUserProtocol()
        {
            var runnable = new AndroidJavaRunnable(() =>
            {
                try
                {
                    LGAndroidCoreObjectFactory.LGSDKCore.CallStatic("openUserProtocol");
                }
                catch
                {
                }
            });
            LGAndroidCoreObjectFactory.GetActivity().Call("runOnUiThread", runnable);
        }

        public override void OpenPrivacyProtocol()
        {
            var runnable = new AndroidJavaRunnable(() =>
            {
                try
                {
                    LGAndroidCoreObjectFactory.LGSDKCore.CallStatic("openPrivacyProtocol");
                }
                catch
                {
                }
            });
            LGAndroidCoreObjectFactory.GetActivity().Call("runOnUiThread", runnable);
        }

        public override void OpenIdentifyProtocol()
        {
            var runnable = new AndroidJavaRunnable(() =>
            {
                try
                {
                    LGAndroidCoreObjectFactory.LGSDKCore.CallStatic("openIdentifyProtocol");
                }
                catch
                {
                }
            });
            LGAndroidCoreObjectFactory.GetActivity().Call("runOnUiThread", runnable);
        }

        public override void Dispose()
        {
        }


        /// <summary>
        /// 与h5交互回调.
        /// </summary>
        private sealed class DeepLinkInnerCallback : AndroidJavaProxy
        {
            private Action<string> deeplinkFromInnerCallback;

            public DeepLinkInnerCallback(Action<string> deeplinkFromInnerCallback) : base(LGAndroidCoreObjectFactory
                .Interface_DeepLink_Callback)
            {
                this.deeplinkFromInnerCallback = deeplinkFromInnerCallback;
            }

            public void deeplinkFromInner(string message)
            {
                if (deeplinkFromInnerCallback != null)
                {
                    UnityDispatcher.PostTask(() => { deeplinkFromInnerCallback.Invoke(message); });
                }
            }
        }

        // 初始化回调
        private sealed class SDKInitCallback : AndroidJavaProxy
        {
            private Action<VInitSuccessInfo> _successCallback;
            private Action<int, string> _failCallback;

            public SDKInitCallback(Action<VInitSuccessInfo> successCallback, Action<int, string> failCallback) : base(
                LGAndroidCoreObjectFactory
                    .Interface_Init_Callback)
            {
                _successCallback = successCallback;
                _failCallback = failCallback;
            }

            public void onInitSuccess(string deviceID, string installID, string ssID, string uuID)
            {
                // 初始化回调
                if (_successCallback != null)
                {
                    VInitSuccessInfo successInfo = new VInitSuccessInfo();
                    successInfo.DeviceID = deviceID;
                    successInfo.InstallID = installID;
                    successInfo.SsID = ssID;
                    successInfo.UserUniqueID = uuID;
                    UnityDispatcher.PostTask(() => { _successCallback.Invoke(successInfo); });
                }

                VAndroidRealName.InitGlobalCallback();
            }

            public void onInitFailed(int errCode, string errMessage)
            {
                if (_failCallback != null)
                {
                    UnityDispatcher.PostTask(() => { _failCallback.Invoke(errCode, errMessage); });
                }
            }
        }
    }
}
#endif