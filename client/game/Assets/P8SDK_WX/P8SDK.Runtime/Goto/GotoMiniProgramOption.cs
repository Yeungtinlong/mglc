using System;
using UnityEngine.Scripting;

namespace P8SDKWeChat
{
    [Preserve]
    public class GotoMiniProgramOption
    {
        [Preserve]
        public class GotoMiniProgramData
        {
            public string appId;
            public string query;
            public string envVersion;
        }

        public GotoMiniProgramData data = new GotoMiniProgramData();
        public Action<GeneralCallbackResult> success;
        public Action<GeneralCallbackResult> fail;
    }
}