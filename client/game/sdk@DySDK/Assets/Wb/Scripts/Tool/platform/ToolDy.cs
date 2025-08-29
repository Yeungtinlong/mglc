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
        private Wb.LitJson.JsonData GetJsonDataFromString(string json)
        {
            try
            {
                Wb.LitJson.JsonData jsonData = Wb.LitJson.JsonMapper.ToObject(json);
                return jsonData;
            }
            catch (Exception e)
            {
                Log.Debug(Tag, e.Message);
                return null;
            }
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
            if(CanIUse.GetStarkRequest) 
            {
                StarkSdkRequest(url, value, onSuccess, onError);
                yield return null;
            } 
            else 
            {
                Log.Debug("UnityWebRequest", "http请求 url = " + url);
                Log.Debug("UnityWebRequest", "http请求 value = " + value);
                using (UnityWebRequest webRequest = new UnityWebRequest(url, UnityWebRequest.kHttpVerbPOST))
                {
                    UploadHandler uploader = new UploadHandlerRaw(System.Text.Encoding.Default.GetBytes(value));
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
                    yield return webRequest.SendWebRequest();

                    //PrintText("HttpRequest responseCode: " + webRequest.responseCode);
                    if (webRequest.isNetworkError || webRequest.isHttpError)
                    {
                        Log.Debug("UnityWebRequest", "UnityWeb Request response: " + webRequest.error + webRequest.isHttpError);
                        onError?.Invoke(webRequest.error);
                        onError = null;
                    }
                    else
                    {
                        // Log.Debug(Tag,"UnityWeb Request responseCode: " + webRequest.responseCode + ", response: " + webRequest.downloadHandler.text);
                        if (webRequest.responseCode == 200)
                        {
                            var jsonData = GetJsonDataFromString(webRequest.downloadHandler.text);
                            if (jsonData == null)
                            {
                                Log.Debug("UnityWebRequest","UnityWeb Request failed: " + webRequest.downloadHandler.text);
                                onError?.Invoke(webRequest.downloadHandler.text);
                                onError = null;
                            }
                            else
                            {
                                Log.Debug("UnityWebRequest","UnityWeb Request suc: " + webRequest.downloadHandler.text);
                                onSuccess?.Invoke(webRequest.downloadHandler.text);
                                onSuccess = null;
                            }
                            
                        } else {
                                Log.Debug("UnityWebRequest","UnityWeb Request failed: " + webRequest.downloadHandler.text);
                                onError?.Invoke(webRequest.downloadHandler.text);
                                onError = null;
                        }
                    }
                }
            }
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
            // Log.Debug("StarkRequest", "http请求 url = " + url);
            // Log.Debug("StarkRequest", "http请求 value = " + value);
            StarkSDK.API.GetStarkRequest().Request(url, options,
                (response) =>
                {
                    if (response.StatusCode == 200)
                    {
                        // Log.Debug("StarkRequest","StarkSdk 返回成功 StatusCode = " + response.StatusCode + ", Data = " + response.Data);
                        success?.Invoke(response.Data);
                        success = null;
                        fail = null;
                    }
                    else
                    {
                        // Log.Debug("StarkRequest","StarkSdk 返回失败 StatusCode = " + response.StatusCode + ", Data = " + response.Data);
                        fail?.Invoke(response.ErrMsg);
                        fail = null;
                        success = null;
                    }
                },
                (response) =>
                {
                    // Log.Debug("StarkRequest", "StarkSdk 请求失败 StatusCode = " + response.StatusCode + ", Data = " + response.Data + " ErrMsg = " + response.ErrMsg);
                    fail?.Invoke(response.ErrMsg);
                    fail = null;
                    success = null;
                }
            );
        }

        public override IEnumerator StreamRequest(string url, string value, string tag, Action<string> onSuccess = null, Action<string> onError = null)
        {
            Log.Debug(Tag, "UnityWeb StreamRequest url = " + url);
            var buffer = ToolManager.Instance.StreamRequestByte(value, tag);
            using (var webRequest = new UnityWebRequest(url, UnityWebRequest.kHttpVerbPOST))
            {
                var uploader = new UploadHandlerRaw(buffer);
                webRequest.uploadHandler = uploader;
                //设置HTTP协议的请求头，默认的请求头HTTP服务器无法识别  
                webRequest.uploadHandler.contentType = "application/octet-stream";
                //这里需要创建新的对象用于存储请求并响应后返回的消息体，否则报空引用的错误
                var downloadHandler = new DownloadHandlerBuffer();
                webRequest.downloadHandler = downloadHandler;
                // Request and wait for the desired page.
                yield return webRequest.SendWebRequest();
                if (webRequest.isNetworkError || webRequest.isHttpError)
                {
                    Log.Debug(Tag, "StreamRequest response: " + webRequest.error + webRequest.isHttpError);
                    onError?.Invoke(webRequest.error);
                }
                else
                {
                    // Log.Debug(Tag,"UnityWeb StreamRequest responseCode: " + webRequest.responseCode);
                    if (webRequest.responseCode == 200)
                    {
                        var compressedData = webRequest.downloadHandler.data; // 上面压缩后的数据
                        var result = ToolManager.Instance.StreamResponseString(tag, compressedData);
                        // Log.Debug(Tag, "UnityWeb StreamRequest result: " + result);
                        var json = Wb.LitJson.JsonMapper.ToObject(result);
                        if ((json.ContainsKey("code") && json["code"].ToString() == "200") || json.ContainsKey("ret"))
                        {
                            onSuccess?.Invoke(result);
                        }
                        else
                        {
                            onError?.Invoke(result);
                        }
                    }
                    else
                    {
                        Log.Debug(Tag, "UnityWeb StreamRequest failed: " + webRequest.downloadHandler.text);
                        onError?.Invoke(webRequest.downloadHandler.text);
                    }
                }
            }
        }
    }
}
#endif
