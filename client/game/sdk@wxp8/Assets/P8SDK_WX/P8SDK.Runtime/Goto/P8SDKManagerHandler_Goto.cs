using System.Collections.Generic;
using System.Runtime.InteropServices;
using ShineEngine.LitJson;
using UnityEngine;

namespace P8SDKWeChat
{
    public partial class P8SDKManagerHandler
    {
        private Dictionary<string, GotoMiniProgramOption> _gotoMiniProgramOptions;

        [DllImport("__Internal", EntryPoint = "GotoMiniProgram")]
        public static extern void GotoMiniProgram_Internal(string data, string callbackId);

        public void GotoMiniProgram(GotoMiniProgramOption option)
        {
#if UNITY_EDITOR
            Debug.LogWarning("P8SDKManagerHandler.GotoMiniProgram，只在发布环境中有效，Editor中仅回调成功。");
            option.success?.Invoke(new GeneralCallbackResult());
#else
            GotoMiniProgramOption gotoMiniProgramOption = new GotoMiniProgramOption()
            {
                data = option.data,
                success = option.success,
                fail = option.fail,
            };

            _gotoMiniProgramOptions ??= new Dictionary<string, GotoMiniProgramOption>();
            string callbackId = P8Utils.GetCallbackId(_gotoMiniProgramOptions);
            _gotoMiniProgramOptions.Add(callbackId, gotoMiniProgramOption);
            GotoMiniProgram_Internal(JsonMapper.ToJson(gotoMiniProgramOption.data), callbackId);
#endif
        }

        public void GotoMiniProgramCallback(string json)
        {
            if (json == null || _gotoMiniProgramOptions == null)
                return;
            
            P8JSCallback p8JsCallback = JsonMapper.ToObject<P8JSCallback>(json);
            if (!_gotoMiniProgramOptions.ContainsKey(p8JsCallback.callbackId))
                return;

            GotoMiniProgramOption option = _gotoMiniProgramOptions[p8JsCallback.callbackId];
            switch (p8JsCallback.type)
            {
                case "success":
                {
                    option.success?.Invoke(JsonMapper.ToObject<GeneralCallbackResult>(p8JsCallback.res));
                    break;
                }
                case "fail":
                {
                    option.fail?.Invoke(JsonMapper.ToObject<GeneralCallbackResult>(p8JsCallback.res));
                    break;
                }
            }

            _gotoMiniProgramOptions.Remove(p8JsCallback.callbackId);
        }
    }
}