
using System;
using System.Collections;
using System.Collections.Generic;
using UnityEngine.Networking;

namespace Wb
{
#if UNITY_IOS
    internal class ToolIos : ToolBase
    {

        public override void init()
        {
        }

        public override void ShockPhone() { IosBridge.ShockPhone(); }
        public override void ShockPhoneTime(long millseconds) { IosBridge.ShockPhoneTime(millseconds); }
        public override void ApplicationExit() { IosBridge.ApplicationExit(); }
        public override void SetKeyEnable() { IosBridge.SetKeyEnable(); }
        public override void ShowToast(string str) { IosBridge.ShowToast(str); }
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
            Extend.Log.Debug("HttpRequest", "HttpRequest url = " + url + "     requestParams = " + requestParams);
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
                    Extend.Log.Debug("HttpRequest", "HttpRequest NetworkError response: " + webRequest.error + ", isHttpError: " + webRequest.isHttpError, true);
                    if(onError != null)
                    {
                        onError(webRequest.error);
                    }
                    onError = null;
                }
                else
                {
                    Extend.Log.Debug("HttpRequest", "HttpRequest responseCode:"+ webRequest.responseCode + "   response: " + webRequest.downloadHandler.text);
                    if (webRequest.responseCode == 200)
                    {
                        if (webRequest.downloadHandler.text.Length == 0)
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
    }
#endif
}
