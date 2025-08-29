using System;
using System.Collections;
using System.Collections.Generic;
using UnityEngine;

#if DY_MINI_GAME
using StarkSDKSpace;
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
#if DY_MINI_GAME
                mInterface = new ToolDy();
#elif KS_MINI_GAME
                mInterface = new ToolKs();
#elif UNITY_EDITOR
                mInterface = new ToolPc();
#elif UNITY_WEBGL
                mInterface = new ToolWeb();
#else
                mInterface = new ToolPc();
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
#if DY_MINI_GAME || UNITY_EDITOR || KS_MINI_GAME
            return DyWbDll.Utils.Md5(str);
#else
            return WbDll.Utils.Md5(str);
#endif
        }

        /// <summary>
        /// json数据中文显示乱码问题
        /// </summary>
        /// <param name="json"></param>
        /// <returns></returns>
        public string HexUnicodeToStr(string json)
        {
#if DY_MINI_GAME || UNITY_EDITOR || KS_MINI_GAME
            return DyWbDll.Utils.HexUnicodeToStr(json);
#else
            return WbDll.Utils.HexUnicodeToStr(json);
#endif
        }

        /// <summary>
        /// 生成签名
        /// </summary>
        /// <param name="appKey"></param>
        /// <param name="dic"></param>
        /// <returns></returns>
        public string GenSign(string appKey, Dictionary<string, string> dic)
        {
#if DY_MINI_GAME || UNITY_EDITOR || KS_MINI_GAME
            return DyWbDll.Utils.GenSign(appKey, dic);
#else
            return WbDll.Utils.GenSign(appKey, dic);
#endif
        }
        
        public string DictionaryToJson(Dictionary<string, string> dict)
        {
            if (dict.Count == 0)
            {
                return "{}";
            }
            var js = LitJson.JsonMapper.ToJson(dict);
            return js;
        }
        
        public string Base64Encode(string plainText)
        {
#if DY_MINI_GAME || UNITY_EDITOR || KS_MINI_GAME
            return DyWbDll.Utils.Base64Encode(plainText);
#else
            return WbDll.Utils.Base64Encode(plainText);
#endif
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
        
        /// <summary>获取当前时间，单位ms</summary>
        public long GetCurrentTimeMs() => DateTimeOffset.Now.ToUnixTimeMilliseconds();

        /// <summary>
        /// 将Dictionary数据转换为string，string格式为key|value\key|value
        /// </summary>
        /// <param name="dic"></param>
        /// <returns></returns>
        public string DicToString(Dictionary<string, string> dic)
        {
#if DY_MINI_GAME || UNITY_EDITOR || KS_MINI_GAME
            return DyWbDll.Utils.DicToString(dic);
#else
            return WbDll.Utils.DicToString(dic);
#endif
        }
        
        /// <summary>
        /// 将格式为key|value\key|value的string数据转换为Dictionary
        /// </summary>
        /// <param name="str"></param>
        /// <returns></returns>
        public Dictionary<string, string> StringToDic(string str)
        {
#if DY_MINI_GAME || UNITY_EDITOR || KS_MINI_GAME
            return DyWbDll.Utils.StringToDic(str);
#else
            return WbDll.Utils.StringToDic(str);
#endif
        }
        
#if DY_MINI_GAME
        public string GetDnsdkQuery()
        {
            var str = Wb.Extend.WbPlayerPrefs.GetString("dnsdkQuery");
            if (str.Length <= 0) return "{}";
            var dic = StringToDic(str);
            str = DictionaryToJson(dic);
            return str;
        }
#endif
        
        /// <summary>
        /// 合并两个jsondata数据
        /// </summary>
        /// <param name="data1">jsondata1</param>
        /// <param name="data2">jsondata2</param>
        /// <returns>jsondata</returns>
        public Wb.LitJson.JsonData MergeJsonData(Wb.LitJson.JsonData data1, Wb.LitJson.JsonData data2)
        {
            var data = new Wb.LitJson.JsonData();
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
        
        ///<summary>
        ///生成随机字符串 
        ///</summary>
        ///<param name="length">目标字符串的长度</param>
        ///<returns>指定长度的随机字符串</returns>
        public string GetRandomString(int length)
        {
#if DY_MINI_GAME || UNITY_EDITOR || KS_MINI_GAME
            return DyWbDll.Utils.GetRandomString(length);
#else            
            return WbDll.Utils.GetRandomString(length);
#endif
        }
        
        public byte[] AesEncrypt(byte[] data, byte[] key, byte[] iv)
        {
#if DY_MINI_GAME || UNITY_EDITOR || KS_MINI_GAME
            return DyWbDll.Utils.AesEncrypt(data, key, iv);
#else
            return WbDll.Utils.AesEncrypt(data, key, iv);
#endif
        }

        public byte[] AesDecrypt(byte[] data, byte[] key, byte[] iv)
        {
#if DY_MINI_GAME || UNITY_EDITOR || KS_MINI_GAME
            return DyWbDll.Utils.AesDecrypt(data, key, iv);
#else   
            return WbDll.Utils.AesDecrypt(data, key, iv);
#endif
        }
        
        public byte[] StreamRequestByte(string value, string tag)
        {
#if DY_MINI_GAME || UNITY_EDITOR || KS_MINI_GAME
            return DyWbDll.Utils.StreamRequestByte(value, tag);
#else   
            return WbDll.Utils.StreamRequestByte(value, tag);
#endif
        }
        
        public string StreamResponseString(string tag, byte[] data)
        {
#if DY_MINI_GAME || UNITY_EDITOR || KS_MINI_GAME
            return DyWbDll.Utils.StreamResponeString(tag, data);
#else
            return WbDll.Utils.StreamResponeString(tag, data);
#endif
        }
    }
}


