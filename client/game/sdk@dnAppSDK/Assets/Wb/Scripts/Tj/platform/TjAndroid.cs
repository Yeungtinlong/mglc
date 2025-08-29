using UnityEngine;
using System.Collections.Generic;
using Wb.Extend;

namespace Wb
{
    internal class TjAndroid : TjBase
    {
        public override void init()
        {
        }

        public override void TJCustomEvent(string eventId)
        {
            AndroidBridge.Instance.CallFun("TJCustomEvent", eventId);
        }

        public override void TJCustomEvent(string eventId, string label)
        {
            AndroidBridge.Instance.CallFun("TJCustomEvent", eventId, label);
        }

        public override void TJCustomEvent(string eventId, Dictionary<string, object> attributes)
        {
            AndroidBridge.Instance.CallFun("TJCustomEvent", eventId, DicToMapObject(attributes));
        }

        public override void TJEventValue(string eventId, Dictionary<string, object> attributes, int duration)
        {
            AndroidBridge.Instance.CallFun("TJEventValue", eventId, DicToMapObject(attributes), duration);
        }

        public override void TJCustomEvent(string eventId, Dictionary<string, string> attributes)
        {
            AndroidBridge.Instance.CallFun("TJCustomEvent", eventId, DicToMap(attributes));
        }

        public override void TJEventValue(string eventId, Dictionary<string, string> attributes, int duration)
        {
            AndroidBridge.Instance.CallFun("TJEventValue", eventId, DicToMap(attributes), duration);
        }

        private AndroidJavaObject DicToMapObject(Dictionary<string, object> dictionary)
        {
            if (Application.platform != RuntimePlatform.Android) return null;
            if (dictionary == null) return null;
#if UNITY_2018_4_OR_NEWER
            AndroidJavaObject map = new AndroidJavaObject("java.util.HashMap");
            foreach (KeyValuePair<string, object> pair in dictionary)
            {
                map.Call<string>("put", pair.Key, pair.Value);
            }

            return map;
#else
            AndroidJavaObject javaMap = new AndroidJavaObject("java.util.HashMap");
            IntPtr putMethod =
 AndroidJNIHelper.GetMethodID(javaMap.GetRawClass(), "put", "(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;");
            object[] args = new object[2];
            foreach (KeyValuePair<string, object> kvp in dictionary)
            {
                using (AndroidJavaObject k = new AndroidJavaObject("java.lang.String", kvp.Key))
                {
                    using (AndroidJavaObject v = new AndroidJavaObject("java.lang.Object", kvp.Value))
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
            IntPtr putMethod =
 AndroidJNIHelper.GetMethodID(javaMap.GetRawClass(), "put", "(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;");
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

        public override void StartLevel(string level)
        {
            AndroidBridge.Instance.CallFun("startLevel", level);
        }

        public override void FinishLevel(string level, string score)
        {
            AndroidBridge.Instance.CallFun("finishLevel", level, score);
        }

        public override void FailLevel(string level, string score)
        {
            AndroidBridge.Instance.CallFun("failLevel", level, score);
        }

        public override void TJPay(double money, double coin, int source)
        {
            AndroidBridge.Instance.CallFun("TJPay", money, coin, source);
        }

        public override void TJPayAndBuy(double money, string item, int number, double price, int source)
        {
            AndroidBridge.Instance.CallFun("TJPayAndBuy", money, item, number, price, source);
        }

        public override void onPageStart(string sid)
        {
            AndroidBridge.Instance.CallFun("onPageStart", sid);
        }

        public override void onPageEnd(string sid)
        {
            AndroidBridge.Instance.CallFun("onPageEnd", sid);
        }

        public override void ChargeResult(string tradeId)
        {
            AndroidBridge.Instance.CallFun("TJChargeResult", tradeId);
        }

        public override void SetTjParameter(string json)
        {
            AndroidBridge.Instance.CallFun("setTjParameter", json);
        }

        public override void SetTjArtifact(string json)
        {
            AndroidBridge.Instance.CallFun("setTrackArtifact", json);
        }

        public override void TjPayCharge(string orderId, int payStatus, int isReplenish)
        {
            AndroidBridge.Instance.CallFun("TJPayCharge", orderId, payStatus, isReplenish);
        }

        public override void TjPayCharge(string json)
        {
            AndroidBridge.Instance.CallFun("TJPayCharge", json);
        }

        public override void SetCommonParameter(string json)
        {
            AndroidBridge.Instance.CallFun("setCommonParameter", json);
        }

        public override void SetALiYunUpData(string data)
        {
            AndroidBridge.Instance.CallFun("setALiYunUpData", data);
        }
    }
}