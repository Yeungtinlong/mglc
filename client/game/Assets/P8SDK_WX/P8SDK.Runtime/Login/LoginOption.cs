using System;
using UnityEngine.Scripting;

namespace P8SDKWeChat
{
    [Preserve]
    public class LoginOption
    {
        public Action<LoginSuccessCallbackResult> success;
        public Action<LoginFailCallbackResult> fail;
    }
}