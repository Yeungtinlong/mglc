
#if UNITY_WEBGL
using System;
using System.Collections;
using System.Collections.Generic;

namespace Wb
{
    internal class ToolWeb : ToolBase
    {
        public override void ApplicationExit()
        {
        }

        public override bool Equals(object obj)
        {
            return true;
        }

        public override string GenSign(string appKey, Dictionary<string, string> dic)
        {
            return "";
        }

        public override int GetHashCode()
        {
            return -1;
        }

        public override string HexUnicodeToStr(string strDecode)
        {
            return "";
        }

        public override void init()
        {
        }

        public override string Md5(string str)
        {
            return "";
        }

        public override IEnumerator Request(string url, string requestParams, Action<string> onSuccess, Action<string> onError)
        {
            return null;
        }

        public override void SetKeyEnable()
        {
            
        }

        public override void ShockPhone()
        {

        }

        public override void ShockPhoneTime(long millseconds)
        {
    
        }

        public override void ShowToast(string str)
        {

        }

        public override string ToString()
        {
            return "";
        }
    }
}
#endif