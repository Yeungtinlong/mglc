using System;
using UnityEngine.Scripting;

namespace P8SDKWeChat
{
    [Preserve]
    public class GeneralSuccessCallbackResult
    {
        public string result;
    }

    [Preserve]
    public class GeneralCallbackResult
    {
        [Preserve]
        public class Data
        {
            public string errorcode;
            public string msg;
        }
        
        public Data data = new Data();
        public string result;
    }
    
    [Preserve]
    public class GeneralCallbackOption
    {
        public Action<GeneralSuccessCallbackResult> success;
        public Action<GeneralCallbackResult> fail;
    }
}