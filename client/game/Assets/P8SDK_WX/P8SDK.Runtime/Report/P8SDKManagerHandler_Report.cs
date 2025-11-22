using System.Collections.Generic;
using System.Runtime.InteropServices;
using ShineEngine.LitJson;
using UnityEngine;

namespace P8SDKWeChat
{
    public partial class P8SDKManagerHandler
    {
        #region OnActiveFunc

        [DllImport("__Internal", EntryPoint = "OnActiveFunc")]
        public static extern void OnActiveFunc_Internal(string callbackId);

        public void OnActiveFunc(GeneralCallbackOption option)
        {
            WaitForLoginInvoke(nameof(OnActiveFunc), () =>
            {
#if UNITY_EDITOR
                Debug.LogWarning("P8SDKManagerHandler.OnActiveFunc，只在发布环境中有效，Editor中仅回调成功。");
                option?.success?.Invoke(new GeneralSuccessCallbackResult());
#else
                _generalCallbackOptions ??= new Dictionary<string, GeneralCallbackOption>();
                GeneralCallbackOption callbackOption = new GeneralCallbackOption()
                {
                    success = option.success,
                    fail = option.fail,
                };
                string callbackId = P8Utils.GetCallbackId(_generalCallbackOptions);
                _generalCallbackOptions.Add(callbackId, callbackOption);
                OnActiveFunc_Internal(callbackId);
#endif
            }, () => { option?.fail?.Invoke(new GeneralCallbackResult()); });
        }

        public void OnActiveFuncCallback(string msg)
        {
            if (msg == null || _generalCallbackOptions == null)
                return;

            P8JSCallback p8JsCallback = JsonMapper.ToObject<P8JSCallback>(msg);
            if (!_generalCallbackOptions.ContainsKey(p8JsCallback.callbackId))
                return;

            GeneralCallbackOption option = _generalCallbackOptions[p8JsCallback.callbackId];
            switch (p8JsCallback.type)
            {
                case "success":
                    option.success?.Invoke(JsonMapper.ToObject<GeneralSuccessCallbackResult>(p8JsCallback.res));
                    break;
                case "fail":
                    option.fail?.Invoke(JsonMapper.ToObject<GeneralCallbackResult>(p8JsCallback.res));
                    break;
            }

            _generalCallbackOptions.Remove(p8JsCallback.callbackId);
        }

        #endregion

        #region PushLoginData

        private Dictionary<string, PushLoginDataOption> _pushLoginDataOptions;

        [DllImport("__Internal", EntryPoint = "PushLoginData")]
        public static extern void PushLoginData_Internal(string data, string callbackId);

        public void PushLoginData(PushLoginDataOption option)
        {
            StartCoroutine(WaitForLoginCoroutine(nameof(PushLoginData), () =>
            {
#if UNITY_EDITOR
                Debug.LogWarning("P8SDKManagerHandler.PushLoginData，只在发布环境中有效，Editor中仅回调成功。");
                option?.success?.Invoke(new GeneralCallbackResult());
#else
            _pushLoginDataOptions ??= new Dictionary<string, PushLoginDataOption>();
            PushLoginDataOption pushLoginDataOption = new PushLoginDataOption()
            {
                loginData = option.loginData,
                success = option.success,
                fail = option.fail,
            };
            string callbackId = P8Utils.GetCallbackId(_pushLoginDataOptions);
            _pushLoginDataOptions.Add(callbackId, pushLoginDataOption);
            PushLoginData_Internal(JsonMapper.ToJson(pushLoginDataOption.loginData), callbackId);
#endif
            }, () => { option?.fail?.Invoke(new GeneralCallbackResult()); }));
        }

        public void PushLoginDataCallback(string msg)
        {
            if (msg == null || _pushLoginDataOptions == null)
                return;

            P8JSCallback p8JsCallback = JsonMapper.ToObject<P8JSCallback>(msg);
            if (!_pushLoginDataOptions.ContainsKey(p8JsCallback.callbackId))
                return;

            PushLoginDataOption option = _pushLoginDataOptions[p8JsCallback.callbackId];
            switch (p8JsCallback.type)
            {
                case "success":
                    option.success?.Invoke(JsonMapper.ToObject<GeneralCallbackResult>(p8JsCallback.res));
                    break;
                case "fail":
                    option.fail?.Invoke(JsonMapper.ToObject<GeneralCallbackResult>(p8JsCallback.res));
                    break;
            }

            _pushLoginDataOptions.Remove(p8JsCallback.callbackId);
        }

        #endregion

        #region UpgradeRecord

        private Dictionary<string, UpgradeRecordOption> _upgradeRecordOptions;

        [DllImport("__Internal", EntryPoint = "UpgradeRecord")]
        public static extern void UpgradeRecord_Internal(string data, string callbackId);

        public void UpgradeRecord(UpgradeRecordOption option)
        {
            WaitForLoginInvoke(nameof(UpgradeRecord), () =>
            {
#if UNITY_EDITOR
                Debug.LogWarning("P8SDKManagerHandler.UpgradeRecord，只在发布环境中有效，Editor中仅回调成功。");
                option?.success?.Invoke(new GeneralSuccessCallbackResult());
#else
                _upgradeRecordOptions ??= new Dictionary<string, UpgradeRecordOption>();
                UpgradeRecordOption upgradeRecordOption = new UpgradeRecordOption()
                {
                    gradeData = option.gradeData,
                    success = option.success,
                    fail = option.fail,
                };
                string callbackId = P8Utils.GetCallbackId(_upgradeRecordOptions);
                _upgradeRecordOptions.Add(callbackId, upgradeRecordOption);
                UpgradeRecord_Internal(JsonMapper.ToJson(upgradeRecordOption.gradeData), callbackId);
#endif
            }, () => { option?.fail?.Invoke(new GeneralCallbackResult()); });
        }

        public void UpgradeRecordCallback(string msg)
        {
            if (msg == null || _upgradeRecordOptions == null)
                return;

            P8JSCallback p8JsCallback = JsonMapper.ToObject<P8JSCallback>(msg);
            if (!_upgradeRecordOptions.ContainsKey(p8JsCallback.callbackId))
                return;

            UpgradeRecordOption option = _upgradeRecordOptions[p8JsCallback.callbackId];
            switch (p8JsCallback.type)
            {
                case "success":
                    option.success?.Invoke(JsonMapper.ToObject<GeneralSuccessCallbackResult>(p8JsCallback.res));
                    break;
                case "fail":
                    option.fail?.Invoke(JsonMapper.ToObject<GeneralCallbackResult>(p8JsCallback.res));
                    break;
            }

            _upgradeRecordOptions.Remove(p8JsCallback.callbackId);
        }

        #endregion

        #region SignLog

        private Dictionary<string, SignLogOption> _signLogOptions;

        [DllImport("__Internal", EntryPoint = "SignLog")]
        public static extern void SignLog_Internal(string data, string callbackId);

        public void SignLog(SignLogOption option)
        {
            WaitForLoginInvoke(nameof(SignLog), () =>
            {
#if UNITY_EDITOR
                Debug.LogWarning("P8SDKManagerHandler.SignLog，只在发布环境中有效，Editor中仅回调成功。");
                option?.success?.Invoke(new GeneralSuccessCallbackResult());
#else
                _signLogOptions ??= new Dictionary<string, SignLogOption>();
                SignLogOption signLogOption = new SignLogOption()
                {
                    loginOrder = option.loginOrder,
                    success = option.success,
                    fail = option.fail,
                };
                string callbackId = P8Utils.GetCallbackId(_signLogOptions);
                _signLogOptions.Add(callbackId, signLogOption);
                SignLog_Internal(JsonMapper.ToJson(signLogOption.loginOrder), callbackId);
#endif
            }, () => { option?.fail?.Invoke(new GeneralCallbackResult()); });
        }

        public void SignLogCallback(string msg)
        {
            if (msg == null || _signLogOptions == null)
                return;

            P8JSCallback p8JsCallback = JsonMapper.ToObject<P8JSCallback>(msg);
            if (!_signLogOptions.ContainsKey(p8JsCallback.callbackId))
                return;

            SignLogOption option = _signLogOptions[p8JsCallback.callbackId];
            switch (p8JsCallback.type)
            {
                case "success":
                    option.success?.Invoke(JsonMapper.ToObject<GeneralSuccessCallbackResult>(p8JsCallback.res));
                    break;
                case "fail":
                    option.fail?.Invoke(JsonMapper.ToObject<GeneralCallbackResult>(p8JsCallback.res));
                    break;
            }

            _signLogOptions.Remove(p8JsCallback.callbackId);
        }

        #endregion

        #region LevelUpgrade

        [DllImport("__Internal", EntryPoint = "LevelUpgrade")]
        public static extern void LevelUpGrade_Internal(string data);

        public void LevelUpgrade(LevelUpgradeOption option)
        {
            WaitForLoginInvoke(nameof(LevelUpgrade), () =>
            {
#if UNITY_EDITOR
                Debug.LogWarning("P8SDKManagerHandler.LevelUpgrade，只在发布环境中有效，Editor中仅回调成功。");
#else
                LevelUpGrade_Internal(JsonMapper.ToJson(option));
#endif
            }, null);
        }

        #endregion

        private Dictionary<string, WxVideoAutoLogOption> _videoAutoLogOptions;

        [DllImport("__Internal", EntryPoint = "WxVideoAutoLog")]
        public static extern void WxVideoAutoLog_Internal(string data, string callbackId);

        public void WxVideoAutoLog(WxVideoAutoLogOption option)
        {
            StartCoroutine(WaitForLoginCoroutine(nameof(WxVideoAutoLog), () =>
                {
#if UNITY_EDITOR
                    Debug.LogWarning("P8SDKManagerHandler.WxVideoAutoLog，只在发布环境中有效，Editor中仅回调成功。");
                    option?.success?.Invoke();
#else
                    WxVideoAutoLogOption o = new WxVideoAutoLogOption()
                    {
                        data = option?.data ?? new WxVideoAutoLogOption.Data(),
                        success = option?.success,
                        fail = option?.fail,
                    };
                    
                    string callbackId = P8Utils.GetCallbackId(_videoAutoLogOptions);
                    _videoAutoLogOptions ??= new Dictionary<string, WxVideoAutoLogOption>();
                    _videoAutoLogOptions.Add(callbackId, o);
                    WxVideoAutoLog_Internal(JsonMapper.ToJson(o.data), callbackId);
#endif
                },
                () => { option?.fail?.Invoke(new GeneralCallbackResult()); })
            );
        }

        public void WxVideoAutoLogCallback(string msg)
        {
            if (msg == null || _signLogOptions == null)
                return;

            P8JSCallback p8JsCallback = JsonMapper.ToObject<P8JSCallback>(msg);
            if (!_signLogOptions.ContainsKey(p8JsCallback.callbackId))
                return;

            WxVideoAutoLogOption option = _videoAutoLogOptions[p8JsCallback.callbackId];
            switch (p8JsCallback.type)
            {
                case "success":
                {
                    option?.success?.Invoke();
                    break;
                }
                case "fail":
                {
                    option?.fail?.Invoke(JsonMapper.ToObject<GeneralCallbackResult>(p8JsCallback.res));
                    break;
                }
            }

            _videoAutoLogOptions.Remove(p8JsCallback.callbackId);
        }
    }
}