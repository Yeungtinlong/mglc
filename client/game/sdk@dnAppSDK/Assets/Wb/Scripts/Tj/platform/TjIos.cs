using System.Collections.Generic;
using UnityEngine;

namespace Wb
{
#if UNITY_IOS
    internal class TjIos : TjBase
    {
        public override void init()
        {
        }

        public override void TJCustomEvent(string eventId)
        {
            IosBridge.TJCustomEvent(eventId);
        }
        public override void TJCustomEvent(string eventId, string label)
        {
            IosBridge.TJCustomEvent2(eventId, label);
        }
        public override void TJCustomEvent(string eventId, Dictionary<string, string> attributes)
        {
            string temp = "";
            foreach (var v in attributes)
            {
                Wb.CoreManager.Instance.Log("Social", "Key:" + v.Key + ";Value:" + v.Value);
                string keyValue = v.Key + "," + v.Value + "#";
                temp = temp + keyValue;
            }
            string result = temp.Substring(0, temp.Length - 1);
            IosBridge.TJCustomEvent3(eventId, result);
        }

        public override void TJEventValue(string eventId, Dictionary<string, string> attributes,int duration) 
        {
            string temp = "";
            foreach (var v in attributes)
            {
                Wb.CoreManager.Instance.Log("Social", "Key:" + v.Key + ";Value:" + v.Value);
                string keyValue = v.Key + "," + v.Value + "#";
                temp = temp + keyValue;
            }
            string result = temp.Substring(0, temp.Length - 1);
            IosBridge.TJCustomEvent3(eventId, result);
        }

        public override void TJCustomEvent(string eventId, Dictionary<string, object> attributes)
        {
            string temp = "";
            foreach (var v in attributes)
            {
                Wb.CoreManager.Instance.Log("Social", "Key:" + v.Key + ";Value:" + v.Value);
                string keyValue = v.Key + "," + v.Value + "#";
                temp = temp + keyValue;
            }
            string result = temp.Substring(0, temp.Length - 1);
            IosBridge.TJCustomEvent3(eventId, result);
        }

        public override void TJEventValue(string eventId, Dictionary<string, object> attributes,int duration) 
        {
            string temp = "";
            foreach (var v in attributes)
            {
                Wb.CoreManager.Instance.Log("Social", "Key:" + v.Key + ";Value:" + v.Value);
                string keyValue = v.Key + "," + v.Value + "#";
                temp = temp + keyValue;
            }
            string result = temp.Substring(0, temp.Length - 1);
            IosBridge.TJCustomEvent3(eventId, result);
        }

        public override void StartLevel(string level)
        {
            IosBridge.StartLevel(level);
        }
        public override void FinishLevel(string level, string score)
        {
            IosBridge.FinishLevel(level, score);
        }
        public override void FailLevel(string level, string score)
        {
            IosBridge.FailLevel(level, score);
        }

        public override void TJPay(double money, double coin, int source)
        {
            IosBridge.TJPay(money, coin, source);
        }

        public override void TJPayAndBuy(double money, string item, int number, double price, int source)
        {
            IosBridge.TJPayAndBuy(money, item, number, price, source);
        }
        public override void onPageStart(string sid)
        {
            IosBridge.onPageStart(sid);
        }
        public override void onPageEnd(string sid)
        {
            IosBridge.onPageEnd(sid);
        }
        public override void ChargeResult(string tradeId) 
        { 
            IosBridge.TJChargeResult(tradeId);
        }
        public override void SetCommonParameter(string json) 
        { 
            IosBridge.SetCommonParameter(json);
        }
        public override void SetTjParameter(string json) 
        {
            IosBridge.SetTjParameter(json);
        }
        public override void SetTjArtifact(string json) 
        {
            IosBridge.SetTjArtifact(json);
        }
    }
#endif
}