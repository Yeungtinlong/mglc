
using System;
using System.Text;
using UnityEngine;
using System.Collections;
using UnityEngine.Events;
using UnityEngine.Networking;
using System.Collections.Generic;

namespace Wb
{
    abstract public class ToolBase
    {
        public virtual void init() { }
        public virtual void ShockPhone() { }
        public virtual void ShockPhoneTime(long millseconds) { }
        public virtual void ApplicationExit() { }
        public virtual void SetKeyEnable() { }
        public virtual void ShowToast(string str) { }
        public virtual IEnumerator Request(string url, string requestParams, Action<string> onSuccess, Action<string> onError) { return null; }
        public virtual string Md5(string str) { return ""; }
        public virtual string HexUnicodeToStr(string strDecode) { return ""; }
        public virtual string GenSign(string appKey, Dictionary<string, string> dic) { return ""; }
        public virtual string DictionaryToJson(Dictionary<string, string> dict) { return ""; }
        public virtual IEnumerator StreamRequest(string url, string value, string tag, Action<string> onSuccess = null, Action<string> onError = null)  { return null; }
    }

}