using System;
using UnityEngine;
using System.Collections;
using System.Collections.Generic;

namespace Wb
{
    // [Extend.MonoSingletonPath("[Framework]/ToolManager")]
    public class ToolManager : Extend.MonoSingleton<ToolManager, ToolBase>, Extend.SingletonInterface<ToolManager>
    {

        public void init()
        {
            if (mInterface == null)
            {
#if UNITY_EDITOR
                mInterface = new ToolPc();
#elif UNITY_ANDROID
                mInterface = new ToolAndroid();
#elif UNITY_IOS
                mInterface = new ToolIos();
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
            return WbDll.Utils.Md5(str);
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
            return WbDll.Utils.GenSign(appKey, dic);
        }
        
        public string DictionaryToJson(Dictionary<string, string> dict)
        {
            return Wb.LitJson.JsonMapper.ToJson(dict);
        }
        
        public string Base64Encode(string plainText)
        {
            return WbDll.Utils.Base64Encode(plainText);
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
            return WbDll.Utils.DicToString(dic);
        }
        
        /// <summary>
        /// 将格式为key|value\key|value的string数据转换为Dictionary
        /// </summary>
        /// <param name="str"></param>
        /// <returns></returns>
        public Dictionary<string, string> StringToDic(string str)
        {
            return WbDll.Utils.StringToDic(str);
        }

        ///<summary>
        ///生成随机字符串 
        ///</summary>
        ///<param name="length">目标字符串的长度</param>
        ///<returns>指定长度的随机字符串</returns>
        public string GetRandomString(int length)
        {
            return WbDll.Utils.GetRandomString(length);
        }
        
        public byte[] AesEncrypt(byte[] data, byte[] key, byte[] iv)
        {
            return WbDll.Utils.AesEncrypt(data, key, iv);
        }

        public byte[] AesDecrypt(byte[] data, byte[] key, byte[] iv)
        {
            return WbDll.Utils.AesDecrypt(data, key, iv);
        }
        
        public byte[] StreamRequestByte(string value, string tag)
        {
            return WbDll.Utils.StreamRequestByte(value, tag);
        }
        
        public string StreamResponseString(string tag, byte[] data)
        {
            return WbDll.Utils.StreamResponeString(tag, data);
        }
    }
}


