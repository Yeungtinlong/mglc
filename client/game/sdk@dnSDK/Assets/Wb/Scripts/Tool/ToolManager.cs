using System;
using UnityEngine;
using System.Collections;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using UnityEngine.Networking;
using Wb.Extend;
using Random = System.Random;

#if DY_MINI_GAME
using StarkSDKSpace;
using StarkSDKSpace.UNBridgeLib.LitJson;
#else
#endif

namespace Wb
{
    // [Extend.MonoSingletonPath("[Framework]/ToolManager")]
    public class ToolManager : Extend.MonoSingleton<ToolManager, ToolBase>, Extend.SingletonInterface<ToolManager>
    {

        public void init()
        {
            if (mInterface == null)
            {

#if UNITY_ANDROID
    #if DY_MINI_GAME
                mInterface = new ToolDy();
    #else
                mInterface = new ToolAndroid();
    #endif
#elif UNITY_IOS
                mInterface = new ToolIos();
#elif UNITY_WEBGL
    #if DY_MINI_GAME
                mInterface = new ToolDy();
    #else
                mInterface = new ToolWeb();
    #endif
#else
    #if DY_MINI_GAME
                mInterface = new ToolDy();
    #else
                mInterface = new ToolPc();
    #endif
#endif
                mInterface.init();
            }
        }

        /// <summary>
        /// 设置手机振动
        /// </summary>
        public void ShockPhone()
        {
            mInterface.ShockPhone();
        }

        /// <summary>
        /// 设置手机振动
        /// </summary>
        /// <param name="millseconds">时长</param>
        public void ShockPhoneTime(long millseconds)
        {
            mInterface.ShockPhoneTime(millseconds);
        }

        /// <summary>
        /// 关闭进程退出
        /// </summary>
        public void ApplicationExit()
        {
            mInterface.ApplicationExit();
        }

        public void SetKeyEnable() { mInterface.SetKeyEnable(); }

        public void ShowToast(string str) { mInterface.ShowToast(str); }

        public IEnumerator Request(string url, string requestParams, Action<string> onSuccess = null, Action<string> onError = null)
        {
            return mInterface.Request(url, requestParams, onSuccess, onError);
        }

        /// <summary>
        /// http请求
        /// </summary>
        /// <param name="url"></param>
        /// <param name="requestParams"></param>
        /// <param name="onSuccess"></param>
        /// <param name="onError"></param>
        public void HttpRequest(string url, string requestParams, Action<string> onSuccess = null, Action<string> onError = null)
        {
            StartCoroutine(Request(url, requestParams, onSuccess, onError));
        }
    
        /// <summary>
        /// http请求Gzip压缩和aes加密
        /// </summary>
        /// <param name="url"></param>
        /// <param name="value"></param>
        /// <param name="tag"></param>
        /// <param name="onSuccess"></param>
        /// <param name="onError"></param>
        public void HttpStreamRequest(string url, string value, string tag, Action<string> onSuccess = null, Action<string> onError = null)
        {
            StartCoroutine(StreamRequest(url, value, tag, onSuccess, onError));
        }
        
        private IEnumerator StreamRequest(string url, string requestParams, string tag, Action<string> onSuccess = null, Action<string> onError = null)
        {
            return mInterface.StreamRequest(url, requestParams, tag, onSuccess, onError);
        }

        /// <summary>
        /// 生成md5值
        /// </summary>
        /// <param name="str"></param>
        /// <returns></returns>
        public string Md5(string str)
        {
            return "";
        }

        /// <summary>
        /// json数据中文显示乱码问题
        /// </summary>
        /// <param name="json"></param>
        /// <returns></returns>
        public string HexUnicodeToStr(string json)
        {
            return mInterface.HexUnicodeToStr(json);
        }

        /// <summary>
        /// 生成签名
        /// </summary>
        /// <param name="appKey"></param>
        /// <param name="dic"></param>
        /// <returns></returns>
        public string GenSign(string appKey, Dictionary<string, string> dic)
        {
            return ""; 
        }
        
        public string DictionaryToJson(Dictionary<string, string> dict)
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
        
        public string Base64Encode(string plainText)
        {
            var plainTextBytes = System.Text.Encoding.UTF8.GetBytes(plainText);
            return Convert.ToBase64String(plainTextBytes);
        }
        
        /// <summary>
        /// 判断字符串是否为json格式的字符串
        /// </summary>
        /// <param name="jsonString"></param>
        /// <returns></returns>
        public bool IsJson(string jsonString)
        {
            try
            {
                JsonUtility.FromJson(jsonString, typeof(object));
                return true;
            }
            catch (Exception)
            {
                return false;
            }
        }
        
        /// <summary>
        /// 将Dictionary数据转换为string，string格式为key|value\key|value
        /// </summary>
        /// <param name="dic"></param>
        /// <returns></returns>
        public string DicToString(Dictionary<string, string> dic)
        {
            var str = "";
            foreach (var item in dic)
            {
                str += item.Key + "|" + item.Value + "\\";
            }
            return str;
        }
        
        /// <summary>
        /// 将格式为key|value\key|value的string数据转换为Dictionary
        /// </summary>
        /// <param name="str"></param>
        /// <returns></returns>
        public Dictionary<string, string> StringToDic(string str)
        {
            var dic = new Dictionary<string, string>();
            var arr = str.Split('\\');
            foreach (var item in arr)
            {
                var arr2 = item.Split('|');
                if (arr2.Length == 2)
                {
                    dic.Add(arr2[0], arr2[1]);
                }
            }
            return dic;
        }
#if DY_MINI_GAME
        public string GetDnsdkQuery()
        {
            var str = StarkSDK.API.PlayerPrefs.GetString("dnsdkQuery");
            if (str.Length <= 0) return "{}";
            var dic = StringToDic(str);
            str = DictionaryToJson(dic);
            return str;
        }
        
        /// <summary>
        /// 合并两个jsondata数据
        /// </summary>
        /// <param name="data1">jsondata1</param>
        /// <param name="data2">jsondata2</param>
        /// <returns>jsondata</returns>
        public JsonData MergeJsonData(JsonData data1, JsonData data2)
        {
            var data = new JsonData();
            if (data1 == null && data2 == null)
            {
                return data;
            }
            if (data1 == null)
            {
                return data2;
            }
            if (data2 == null)
            {
                return data1;
            }
            var keys = data1.Keys;
            foreach (var key in keys)
            {
                data[key] = data1[key];
            }
            keys = data2.Keys;
            foreach (var key in keys)
            {
                data[key] = data2[key];
            }
            return data;
        }
#endif
        
        ///<summary>
        ///生成随机字符串 
        ///</summary>
        ///<param name="length">目标字符串的长度</param>
        ///<returns>指定长度的随机字符串</returns>
        public string GetRandomString(int length)
        {
            return "";
        }
    }
}


