#if DY_MINI_GAME
using System;
using System.Text;
using UnityEngine;
using StarkSDKSpace;
using System.Collections;
using UnityEngine.Networking;
using System.Collections.Generic;
using System.IO;
using System.IO.Compression;
using System.Security.Cryptography;
using StarkSDKSpace.UNBridgeLib.LitJson;
using Wb.Extend;

namespace Wb
{
    internal class ToolDy : ToolBase
    {
        private const string Tag = "HttpRequset";
        public override void init()
        {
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
            yield return null;
        }

        private void StarkSdkRequest(string url, string value, Action<string> success, Action<string> fail)
        {
            var options = new StarkRequest.Options();
            if (url.Contains("postLittleGameData"))
            {
                //设置HTTP协议的请求头，默认的请求头HTTP服务器无法识别
                options.Header["content-type"] = "application/octet-stream"; 
            }
            else
            {
                //设置HTTP协议的请求头，默认的请求头HTTP服务器无法识别
                options.Header["content-type"] = "application/x-www-form-urlencoded";
            }

            options.Method = "POST";
            options.DataType = "JSON";
            options.Data = value;
            Log.Error("StarkRequest", "http请求 url = " + url);
            Log.Error("StarkRequest", "http请求 value = " + value);
            StarkSDK.API.GetStarkRequest().Request(url, options,
                (response) =>
                {
                    if (response.StatusCode == 200)
                    {
                        Log.Error("StarkRequest","StarkSdk Request StatusCode = " + response.StatusCode + ", Data = " + response.Data);
                        success(response.Data);
                    }
                    else
                    {
                        Log.Error("StarkRequest","StarkSdk Request StatusCode = " + response.StatusCode + ", Data = " + response.Data);
                        fail(response.ErrMsg);
                    }
                },
                (response) =>
                {
                    Log.Error("StarkRequest","StarkSdk Request fail StatusCode = " + response.StatusCode + ", Data = " + response.Data + " ErrMsg = " + response.ErrMsg);
                    fail(response.ErrMsg);
                }
            );
        }

        public override string Md5(string str)
        {
            return "";
        }

        public override string GenSign(string appKey, Dictionary<string, string> dic) 
        {
            return "";
        }
        
        public override string DictionaryToJson(Dictionary<string, string> dict)
        {
            if (dict.Count == 0)
            {
                return "{}";
            }
            var js = "{";
            foreach (var item in dict)
            {
                js += "\"" + item.Key + "\":\"" + item.Value + "\",";
            }
            js = js.Substring(0, (js.Length - 1)) + "}";
            return js;
        }

        public override IEnumerator StreamRequest(string url, string value, string tag, Action<string> onSuccess = null, Action<string> onError = null)
        {
            Log.Error(Tag, "UnityWeb StreamRequest url = " + url);
            Log.Error(Tag, "UnityWeb StreamRequest value = " + value);
            onError?.Invoke(value);
            onSuccess?.Invoke(value);
        }
        
        private byte[] AesEncrypt(byte[] data, byte[] key, byte[] iv)
        {
           
        }

        private byte[] AesDecrypt(byte[] data, byte[] key, byte[] iv)
        {
        }

        private string GetContentByIndexArray(string tag)
        {
            var ret = "";
            return ret;
        }
    }
}
#endif
