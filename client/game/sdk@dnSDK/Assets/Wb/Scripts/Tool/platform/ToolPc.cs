#if DY_MINI_GAME 
#elif UNITY_EDITOR
using System;
using System.Collections;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using UnityEngine;
using UnityEngine.Networking;

namespace Wb
{
    using LitJson;
    internal class ToolPc : ToolBase
    {
        public override void init()
        {
        }

        private void PrintText(string msg, bool isError = false)
        {
            if (isError)
            {
                Debug.Log("DNSDK: " + msg);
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
            try
            {
                JsonData jsonData = JsonMapper.ToObject(json);
                return jsonData;
            }
            catch (Exception e)
            {
                PrintText(e.Message, true);
                return null;
            }
        }

        /// <summary>
        /// http请求
        /// </summary>
        /// <param name="url">协议地址</param>
        /// <param name="requestParams">参数</param>
        /// <param name="onSuccess">成功回调</param>
        /// <param name="onError">失败回调</param>
        /// <returns>IEnumerator</returns>
        public override IEnumerator Request(string url, string requestParams, Action<string> onSuccess, Action<string> onError)
        {
            PrintText("HttpRequest url = " + url + "     requestParams = " + requestParams);
            using (UnityWebRequest webRequest = new UnityWebRequest(url, UnityWebRequest.kHttpVerbPOST))
            {
                UploadHandler uploader = new UploadHandlerRaw(System.Text.Encoding.Default.GetBytes(requestParams));
                webRequest.uploadHandler = uploader;
                if (url.Contains("postLittleGameData"))
                {
                    webRequest.uploadHandler.contentType = "application/octet-stream";  //设置HTTP协议的请求头，默认的请求头HTTP服务器无法识别  
                }
                else
                {
                    webRequest.uploadHandler.contentType = "application/x-www-form-urlencoded";  //设置HTTP协议的请求头，默认的请求头HTTP服务器无法识别
                }

                //这里需要创建新的对象用于存储请求并响应后返回的消息体，否则报空引用的错误
                DownloadHandler downloadHandler = new DownloadHandlerBuffer();
                webRequest.downloadHandler = downloadHandler;
                // Request and wait for the desired page.
#if UNITY_2017
                yield return webRequest.Send();
#else
                yield return webRequest.SendWebRequest();
#endif

                // PrintText("HttpRequest responseCode: " + webRequest.responseCode);
                if (webRequest.isNetworkError || webRequest.isHttpError)
                {
                    PrintText("HttpRequest NetworkError response: " + webRequest.error + ", isHttpError: " + webRequest.isHttpError, true);
                    if(onError != null)
                    {
                        onError(webRequest.error);
                    }
                    onError = null;
                }
                else
                {
                    PrintText("HttpRequest responseCode:"+ webRequest.responseCode + "   response: " + webRequest.downloadHandler.text);
                    if (webRequest.responseCode == 200)
                    {
                        var jsonData = GetJsonDataFromString(webRequest.downloadHandler.text);
                        if (jsonData == null)
                        {
                            // PrintText("HttpRequest failed: " + webRequest.downloadHandler.text, true);
                            if (onError != null)
                            {
                                onError(webRequest.downloadHandler.text);
                            }
                            onError = null;
                        }
                        else
                        {
                            // PrintText("HttpRequest suc: " + webRequest.downloadHandler.text);
                            if (onSuccess != null)
                            {
                                onSuccess(webRequest.downloadHandler.text);
                            }
                            onSuccess = null;
                        }
                        
                    } else {
                        // PrintText("HttpRequest failed: " + webRequest.downloadHandler.text, true);
                        if (onError != null)
                        {
                            onError(webRequest.downloadHandler.text);
                        }
                        onError = null;
                    }
                }
            }
        }

        public override string Md5(string str)
        {
            return "";
        }

        /// <summary>
        /// json数据中文显示乱码问题
        /// </summary>
        /// <param name="strDecode"></param>
        /// <returns></returns>
        public override string HexUnicodeToStr(string strDecode)
        {
            return strDecode;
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
    }
}
#endif