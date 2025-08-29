#if DY_MINI_GAME
using System;
using System.Text;
using UnityEngine;
using StarkSDKSpace;
using System.Collections;
using UnityEngine.Networking;
using System.Collections.Generic;
using StarkSDKSpace.UNBridgeLib.LitJson;
using System.Linq;

namespace Wb
{
    internal class ToolDy : ToolBase
    {
        public override void init()
        {
        }

        private void PrintText(string msg, bool isError = false)
        {
            if (isError)
            {
                Debug.LogError("DNSDK: " + msg);
            }
            else
            {
                Debug.Log("DNSDK: " + msg);
            }
        }

        /// <summary>
        /// json字符串转JsonData
        /// </summary>
        /// <param name="json">json格式字符串</param>
        /// <returns></returns>
        private JsonData GetJsonDataFromString(string json)
        {
            return null;
        }

        /// <summary>
        /// http请求
        /// </summary>
        /// <param name="url">协议地址</param>
        /// <param name="value">参数</param>
        /// <param name="onSuccess">成功回调</param>
        /// <param name="onError">失败回调</param>
        /// <returns>IEnumerator</returns>
        public override IEnumerator Request(string url, string value, Action<string> onSuccess, Action<string> onError)
        {
            return null;
        }

        private void StarkSdkRequest(string url, string value, Action<string> success, Action<string> fail)
        {
        }

        public override string Md5(string str)
        {
            return "";
        }

        public override string GenSign(string appKey, Dictionary<string, string> dic) 
        {
            return ""; 
        }
    }
}
#endif
