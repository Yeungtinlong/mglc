using System;
using System.Collections;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using ShineEngine.LitJson;
using UnityEngine;

namespace P8SDKWeChat
{
    public partial class P8SDKManagerHandler
    {
        private bool _isLogin = false;
        private const int RETRY_TIMES = 10;
        private const int RETRY_INTERVAL_SEC = 2;
        private static readonly WaitForSeconds _retryWaitForSeconds = new WaitForSeconds(RETRY_INTERVAL_SEC);

        private Dictionary<string, LoginOption> _loginOptions;

        private void WaitForLoginInvoke(string callerName, Action successCallback, Action failCallback)
        {
            StartCoroutine(WaitForLoginCoroutine(callerName, successCallback, failCallback));
        }

        private IEnumerator WaitForLoginCoroutine(string callerName, Action successCallback, Action failCallback)
        {
            int waitTime = 1;
            while (!_isLogin && waitTime <= RETRY_TIMES)
            {
                P8SDK.Log($"{callerName}未成功，正在等待{nameof(Login)}结果，第{waitTime}次等待。");
                yield return _retryWaitForSeconds;
                waitTime++;
            }

            if (_isLogin)
            {
                successCallback?.Invoke();
            }
            else
            {
                LogToJs($"{callerName}失败，因{nameof(Login)}未被调用或未成功。");
                failCallback?.Invoke();
            }
        }

        [DllImport("__Internal", EntryPoint = "Login")]
        private static extern void Login_Internal(string callbackId);

        public void Login(LoginOption option)
        {
            var origin = option.success;
            Action<LoginSuccessCallbackResult> successCallback = res =>
            {
                _isLogin = true;
                origin?.Invoke(res);
            };
            option.success = successCallback;

#if UNITY_EDITOR
            Debug.LogWarning("P8SDKManagerHandler.Login，只在发布环境中有效，Editor中仅回调成功。");
            option.success?.Invoke(new LoginSuccessCallbackResult());
#else
            _loginOptions ??= new Dictionary<string, LoginOption>();
            LoginOption loginOption = new LoginOption()
            {
                success = option.success,
                fail = option.fail,
            };
            string callbackId = P8Utils.GetCallbackId(_loginOptions);
            _loginOptions.Add(callbackId, loginOption);
            Login_Internal(callbackId);
#endif
        }

        public void LoginCallback(string msg)
        {
            if (msg == null || _loginOptions == null)
                return;

            P8JSCallback p8JsCallback = JsonMapper.ToObject<P8JSCallback>(msg);
            if (!_loginOptions.ContainsKey(p8JsCallback.callbackId))
                return;
            LoginOption option = _loginOptions[p8JsCallback.callbackId];
            switch (p8JsCallback.type)
            {
                case "success":
                    option.success?.Invoke(JsonMapper.ToObject<LoginSuccessCallbackResult>(p8JsCallback.res));
                    goto default;

                case "fail":
                    option.fail?.Invoke(JsonMapper.ToObject<LoginFailCallbackResult>(p8JsCallback.res));
                    goto default;

                default:
                    option.success = null;
                    option.fail = null;
                    break;
            }

            if (option.success == null && option.fail == null)
            {
                _loginOptions.Remove(p8JsCallback.callbackId);
            }
        }
    }
}