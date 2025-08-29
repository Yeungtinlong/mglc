
using System;
using System.Collections;

namespace Wb
{
    public abstract class ToolBase
    {
        public virtual void init() { }
        public virtual void ShockPhone() { }
        public virtual void ShockPhoneTime(long millseconds) { }
        public virtual void ApplicationExit() { }
        public virtual void SetKeyEnable() { }
        public virtual void ShowToast(string str) { }
        public virtual IEnumerator Request(string url, string requestParams, Action<string> onSuccess, Action<string> onError) { return null; }
        public virtual IEnumerator StreamRequest(string url, string value, string tag, Action<string> onSuccess = null, Action<string> onError = null)  { return null; }
    }
}