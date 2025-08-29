

using System;
using System.Collections;
using System.Collections.Generic;
using UnityEngine.Networking;

namespace Wb
{
    internal class ToolAndroid : ToolBase
    {

        public override void init()
        {
        }

        public override void ShockPhone() { AndroidBridge.Instance.CallFun("shockPhone"); }
        public override void ShockPhoneTime(long millseconds) { AndroidBridge.Instance.CallFun("shockPhoneTime", millseconds);  }
        public override void ApplicationExit() { AndroidBridge.Instance.CallFun("applicationExit"); }
        public override void SetKeyEnable() { AndroidBridge.Instance.CallFun("setKeyEnable"); }
        public override void ShowToast(string str) { AndroidBridge.Instance.CallFun("showToast", str); }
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
            Wb.CoreManager.Instance.Log("HttpRequest", "HttpRequest url = " + url + "     requestParams = " + requestParams);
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
                    Wb.CoreManager.Instance.Log("HttpRequest", "HttpRequest NetworkError response: " + webRequest.error + ", isHttpError: " + webRequest.isHttpError);
                    if(onError != null)
                    {
                        onError(webRequest.error);
                    }
                    onError = null;
                }
                else
                {
                    Wb.CoreManager.Instance.Log("HttpRequest", "HttpRequest responseCode:"+ webRequest.responseCode + "   response: " + webRequest.downloadHandler.text);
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
}
