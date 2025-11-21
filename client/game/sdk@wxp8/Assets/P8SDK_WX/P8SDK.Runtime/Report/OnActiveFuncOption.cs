using System;
using UnityEngine.Scripting;

namespace P8SDKWeChat
{
    [Preserve]
    public class OnActiveFuncOption
    {
        public Action<GeneralSuccessCallbackResult> success { get; set; }
        public Action<GeneralCallbackResult> fail { get; set; }
    }
}