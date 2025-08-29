
using System;
using UnityEditor;
using UnityEngine;
using System.Collections.Generic;

namespace Wb
{
    internal class SocialAndroid : SocialBase
    {

        public override void init()
        {
        }
        public override void Login(int type) {
            AndroidBridge.Instance.CallFun("login", type);

        }

        public override void GetUserInfo(int type) {
            AndroidBridge.Instance.CallFun("getUserInfo", type);

        }

        public override void Share(Dictionary<string, string> attributes) {
            AndroidBridge.Instance.CallFun("share", DicToMap(attributes));

        }

        private AndroidJavaObject DicToMap(Dictionary<string, string> dictionary)
        {
            if (Application.platform != RuntimePlatform.Android) return null;
            if (dictionary == null) return null;
            #if UNITY_2018_4_OR_NEWER
                AndroidJavaObject map = new AndroidJavaObject("java.util.HashMap");
                foreach (KeyValuePair<string, string> pair in dictionary)
                {
                    map.Call<string>("put", pair.Key, pair.Value);
                }
                return map;
            #else
                AndroidJavaObject javaMap = new AndroidJavaObject("java.util.HashMap");
                IntPtr putMethod = AndroidJNIHelper.GetMethodID(javaMap.GetRawClass(), "put", "(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;");
                object[] args = new object[2];
                foreach (KeyValuePair<string, string> kvp in dictionary)
                {
                    using (AndroidJavaObject k = new AndroidJavaObject("java.lang.String", kvp.Key))
                    {
                        using (AndroidJavaObject v = new AndroidJavaObject("java.lang.String", kvp.Value))
                        {
                            args[0] = k;
                            args[1] = v;
                            AndroidJNI.CallObjectMethod(javaMap.GetRawObject(), putMethod, AndroidJNIHelper.CreateJNIArgArray(args));
                        }
                    }
                }
                return javaMap;
            #endif
        }

        public override void OpenWxCustomer(string companyId, string costumerUrl) 
        { 
            AndroidBridge.Instance.CallFun("openWxCustomer", companyId, costumerUrl);
        }
    }
}
