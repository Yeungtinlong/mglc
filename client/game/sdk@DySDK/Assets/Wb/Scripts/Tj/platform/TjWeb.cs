using System;
using UnityEngine;
using UnityEditor;
using System.Collections.Generic;

namespace Wb
{
    public class TjWeb : TjBase
    {
#if UNITY_WEBGL
        public override void init()
        {
        }

        public override void TJCustomEvent(string eventId)
        {
            MiniGameBridge.TJCustomEvent(eventId, "{}");
        }

        public override void TJCustomEvent(string eventId, string label)
        {
            MiniGameBridge.TJCustomEvent(eventId, "{\"label\":"+ label + "}");
        }

        public override void TJCustomEvent(string eventId, Dictionary<string, string> attributes)
        {
            string js = "{";
            foreach (var item in attributes)
            {
                js += "\"" + item.Key + "\":\"" + item.Value + "\",";
            }
            js = js.Substring(0, (js.Length - 1)) + "}";
            MiniGameBridge.TJCustomEvent(eventId, js);
        }

        public override void TJEventValue(string eventId, Dictionary<string, string> attributes, int duration)
        {
            //方法未实现,抛出异常
            Debug.LogError("方法未实现,抛出异常");
        }

        public override void DnCallFunc(string funcName, string arg1, string arg2, string arg3)
        {
            MiniGameBridge.DnCallFunc(funcName, arg1, arg2, arg3);
        }

        public override void TjSendShowEvent(string eventId, string val)
        {
            MiniGameBridge.TjSendShowEvent(eventId, val);
        }

        public override void TjSendClickEvent(string eventId, string val)
        {
            MiniGameBridge.TjSendClickEvent(eventId, val);
        }

        public override void TjSendVideoShowEvent(string val)
        {
            MiniGameBridge.TjSendVideoShowEvent(val);
        }

        public override void TjSendLevelEvent(string eventId, string val)
        {
            MiniGameBridge.TjSendLevelEvent(eventId, val);
        }

        public override void TjSendAccountEvent(string eventId, string val)
        {
            MiniGameBridge.TjSendAccountEvent(eventId, val);
        }

        public override void TjSendShareEvent(string eventId, string val)
        {
            MiniGameBridge.TjSendShareEvent(eventId, val);
        }

        public override void TjSendTrackingEvent(string eventId, string val)
        {
            MiniGameBridge.TjSendTrackingEvent(eventId, val);
        }

        public override void TjPayPurchase(string orderId, int payId, int price, string giftId, string giftType, string levelId, string tokenType, string userdata, string payPush)
        {
            MiniGameBridge.TjPayPurchase(orderId, payId, price, giftId, giftType, levelId, tokenType, userdata, payPush);
        }

        public override void TjPayPurchase(string json)
        {
            MiniGameBridge.TjPayPurchaseJson(json);
        }

        public override void TjPayCharge(string orderId, int payStatus, int isReplenish)
        {
            MiniGameBridge.TjPayCharge(orderId, payStatus, isReplenish);
        }

        public override void TjPayOnAccount(string orderId)
        {
            MiniGameBridge.TjPayOnAccount(orderId);
        }

        public override void onPageEnd(string sid)
        {
            //方法未实现,抛出异常
            Debug.LogError("方法未实现,抛出异常");
        }

        public override void ChargeResult(string orderId)
        {
            MiniGameBridge.TjPayOnAccount(orderId);
        }

        public override void StartLevel(string level) 
        { 
            MiniGameBridge.TjSendLevelEvent("begin", "{\"levelid\":\"" + level + "\"}");
        }

        public override void FinishLevel(string level, string score) 
        { 
            MiniGameBridge.TjSendLevelEvent("complete", "{\"levelid\":\"" + level + "\",\"score\":\"" + score + "\"}");
        }

        public override void FailLevel(string level, string score) 
        { 
            MiniGameBridge.TjSendLevelEvent("fail", "{\"levelid\":\"" + level + "\",\"score\":\"" + score + "\"}");
        }

        public override void TJPay(double money, double coin, int source)
        {
            //方法未实现,抛出异常
            Debug.LogError("方法未实现,抛出异常");
        }

        public override void TJPayAndBuy(double money, string item, int number, double price, int source)
        {
            //方法未实现,抛出异常
            Debug.LogError("方法未实现,抛出异常");
        }

        public override void onPageStart(string sid)
        {
            //方法未实现,抛出异常
            Debug.LogError("方法未实现,抛出异常");
        }

        public override void SetTjParameter(string json) 
        {
            MiniGameBridge.SetTjParameter(json);
        }

        public override void SetTjArtifact(string json)
        {
            string str = "{\"artifact\":"+json+"}";
            MiniGameBridge.SetTjParameter(str);
        }

        public override void SetTjExtraData(string json)
        {
            string str = "{\"extraData\":"+json+"}";
            MiniGameBridge.SetTjParameter(str);
        }

        public override void LoginPost()
        {
            //方法未实现,抛出异常
            Debug.LogError("方法未实现,抛出异常");
        }
        
        public override bool Equals(object obj)
        {
            //方法未实现,抛出异常
            Debug.LogError("方法未实现,抛出异常");
            return false;
        }

        public override int GetHashCode()
        {
            //方法未实现,抛出异常
            Debug.LogError("方法未实现,抛出异常");
            return 0;
        }
        
        public override void TjAppHomeShow(string val, bool isReportRegister) 
        {
            TJCustomEvent("app_home_show", val);
            TjSendTrackingEvent("active", val);
            if (isReportRegister)
            {
                TjSendTrackingEvent("active_register", val);
            }
        }
#endif
    }
}