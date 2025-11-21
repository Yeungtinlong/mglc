using System.Runtime.InteropServices;
using UnityEngine;

namespace P8SDKWeChat
{
    public partial class P8SDKManagerHandler
    {
        [DllImport("__Internal")]
        public static extern void P8Log(string msg);

        public void LogToJs(string msg)
        {
#if UNITY_EDITOR
            Debug.Log(msg);
#else
            P8Log(msg);
#endif
        }

        // [DllImport("__Internal")]
        // public static extern void SendCallback(string methodName, string callbackId, string type, string res = null);
    }
}