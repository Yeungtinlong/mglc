using System;
using System.Collections.Generic;
using UnityEngine;

namespace Wb
{
    internal class PayAndroid : PayBase
    {

        public override void init()
        {
        }

        public override void OrderPay(int payId)
        {
            AndroidBridge.Instance.CallFun("orderPay", payId);
        }
        public override void OrderPay(int payId, int price)
        {
            AndroidBridge.Instance.CallFun("orderPay", payId, price);
        }
        public override void OrderPay(int payId, string userData)
        {
            AndroidBridge.Instance.CallFun("orderPay", payId, userData);
        }
        public override void OrderPay(int payId, int price, string userData)
        {
            AndroidBridge.Instance.CallFun("orderPay", payId, price, userData);
        }
        public override void OrderPay(int payId, int price, int type, string userData)
        {
            AndroidBridge.Instance.CallFun("orderPay", payId, price, type, userData);
        }
        public override void OrderPay(int payId, int price, string giftId, string giftType, int giftNum, string levelId, string tokenType, string userdata, string payPush)
        {
            AndroidBridge.Instance.CallFun("orderPay", payId, price, giftId, giftType, giftNum, levelId, tokenType, userdata, payPush);
        }
        public override void OrderPay(Dictionary<string, string> dic, int isUseConfig)
        {
            AndroidBridge.Instance.CallFun("orderPay", isUseConfig, DicToMap(dic));
        }
        public override void OrderPay(string json)
        {
            AndroidBridge.Instance.CallFun("orderPay", json);
        }
        public override void OrderPay(string payId, int price)
        {
            AndroidBridge.Instance.CallFun("orderPay", payId, price);
        }
        public override void OrderPay(string payId, string userData)
        {
            AndroidBridge.Instance.CallFun("orderPay", payId, userData);
        }
        public override void OrderPay(string payId, int price, string userData)
        {
            AndroidBridge.Instance.CallFun("orderPay", payId, price, userData);
        }
        public override void OrderPay(string payId, int price, int type, string userData)
        {
            AndroidBridge.Instance.CallFun("orderPay", payId, price, type, userData);
        }
        public override void OrderPay(string payId, int price, string giftId, string giftType, int giftNum, string levelId, string tokenType, string userdata, string payPush)
        {
            AndroidBridge.Instance.CallFun("orderPay", payId, price, giftId, giftType, giftNum, levelId, tokenType, userdata, payPush);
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
        public override int GetGiftCtrlFlagUse(int giftId)
        {
            return AndroidBridge.Instance.CallFun<int>("getGiftCtrlFlagUse", giftId);
        }
        public override bool IsSupportExit()
        {
            return AndroidBridge.Instance.CallFun<bool>("isSupportExit");
        }
        public override void OpenExitGame()
        {
            AndroidBridge.Instance.CallFun("openExitGame");
        }
        public override bool IsMoreGameBtn()
        {
            return AndroidBridge.Instance.CallFun<bool>("isMoreGameBtn");
        }

        public override void OpenMoreGame()
        {
            AndroidBridge.Instance.CallFun("openMoreGame");
        }
        public override bool IsPayReady()
        {
            return AndroidBridge.Instance.CallFun<bool>("isPayReady");
        }
        public override string GetDefaultFeeInfo()
        {
            return AndroidBridge.Instance.CallFun<string>("getDefaultFeeInfo");
        }

        public override int GetDefaultPayType()
        {
            return AndroidBridge.Instance.CallFun<int>("getDefaultPayType");
        }

        public override bool IsBillingPointExist(string bp)
        {
            return AndroidBridge.Instance.CallFun<bool>("isBillingPointExist", bp);
        }

        public override int GetButtonType(int id)
        {
            return AndroidBridge.Instance.CallFun<int>("getButtonType", id);
        }

        public override int GetMarketType()
        {
            return AndroidBridge.Instance.CallFun<int>("getMarketType");
        }

        public override void OrderPayWithType(int payId, int price, int payType, string userData)
        {
            AndroidBridge.Instance.CallFun("orderPayWithType", payId, price, payType, userData);
        }
        public override void OrderPayWithType(string payId, int price, int payType, string userData)
        {
            AndroidBridge.Instance.CallFun("orderPayWithType", payId, price, payType, userData);
        }
        public override void OpenMarket(string packageName)
        {
            AndroidBridge.Instance.CallFun("openMarket", packageName);
        }
        public override void OpenAppraise()
        {
            AndroidBridge.Instance.CallFun("openAppraise");
        }
        public override int[] GetLostPayList()
        {
            return AndroidBridge.Instance.CallActivityFun<int[]>("GetPayList");
        }
        public override void ClearPayList(int payId)
        {
            AndroidBridge.Instance.CallActivityFun("ClearPayList", payId);
        }
        public override string[] GetLostTradeIdList()
        {
            return AndroidBridge.Instance.CallActivityFun<string[]>("GetLostTradeIdList");
        }
        public override void ClearTradeIdList(string tradeId)
        {
            AndroidBridge.Instance.CallActivityFun("ClearTradeIdList", tradeId);
        }
        public override void ShowPayFailDialog()
        {
            AndroidBridge.Instance.CallActivityFun("showPayFailDialog");
        }
        public override void SetPayWxFirst()
        {
            AndroidBridge.Instance.CallActivityFun("setPayWxFirst");
        }
        public override void SetPayZfbFirst()
        {
            AndroidBridge.Instance.CallActivityFun("setPayZfbFirst");
        }
        public override string[] GetLostTradeInfoList()
        {
            return AndroidBridge.Instance.CallActivityFun<string[]>("GetLostTradeInfoList");
        }
        public override void ClearTradeInfoList(string tradeId)
        {
            AndroidBridge.Instance.CallActivityFun("ClearTradeInfoList", tradeId);
        }

        public override void QueryOrder(string orderId)
        {
            AndroidBridge.Instance.CallFun("checkOrderId", orderId);
        }

        public override void SetConsumeOrderSwitch(bool isConsumer)
        {
            AndroidBridge.Instance.CallFun("setConsumeOrderSwitch", isConsumer);
        }

        public override bool GetConsumeOrderSwitch()
        {
            return AndroidBridge.Instance.CallFun<bool>("getConsumeOrderSwitch");
        }

        public override string GetUnshippedOrderList() 
        { 
            return AndroidBridge.Instance.CallFun<string>("getUnshippedOrderList"); 
        }

        public override string ConsumePayOrder(string orderId) 
        { 
            return AndroidBridge.Instance.CallFun<string>("consumePayOrder", orderId); 
        }

        public override string GetFeeInfoByType(int payType)
        {
            return AndroidBridge.Instance.CallFun<string>("getFeeInfoByType", payType); 
        }

        public override string GetFeeItemByTypeAndId(int payType, int payId)
        {
            return AndroidBridge.Instance.CallFun<string>("getFeeItemByTypeAndId", payType, payId); 
        }

        public override string GetDefaultFeeItem(int payId)
        {
            return AndroidBridge.Instance.CallFun<string>("getDefaultFeeItem", payId); 
        }
        
        public override string GetFeeItemByTypeAndId(int payType, string payId)
        {
            return AndroidBridge.Instance.CallFun<string>("getFeeItemByTypeAndId", payType, payId); 
        }

        public override string GetDefaultFeeItem(string payId)
        {
            return AndroidBridge.Instance.CallFun<string>("getDefaultFeeItem", payId); 
        }

        public override void ReplenishmentPayOrder() 
        {
            AndroidBridge.Instance.CallFun("replenishmentPayOrder");
        }

        public override void GetUnshippedOrderListInThread()
        {
            AndroidBridge.Instance.CallFun("getUnshippedOrderListInThread");
        }
        
        public override void QueryOrderInGame(string orderId)
        {
            var queryOrderUrl = CoreManager.Instance.GetHostUrl("p", "/pay/order/v3/query");
            var dic = new Dictionary<string, string>
            {
                ["appid"] = CoreManager.Instance.GetAppid(),
                ["transactionId"] = orderId ?? "",
                ["nonceStr"] = ToolManager.Instance.GetRandomString(25),
                ["timestamp"] = "" + new DateTimeOffset(DateTime.UtcNow).ToUnixTimeSeconds()
            };
            var md5Str = ToolManager.Instance.GenSign(CoreManager.Instance.GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Wb.CoreManager.Instance.Log("PAY", "QueryOrderInGame json: " + json);
            ToolManager.Instance.HttpRequest(queryOrderUrl, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Wb.CoreManager.Instance.Log("PAY", "QueryOrderInGame response: " + response);
                    //服务器有返回就移除定时器
                    Wb.LitJson.JsonData jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200")
                    {
                        PayManager.Instance.OrderCheckCallBack("1#query#" + response);
                    }
                    else
                    {
                        PayManager.Instance.OrderCheckCallBack("0#query#" + response);
                    }
                },
                errMsg =>
                {
                    //网络原因失败
                    Wb.CoreManager.Instance.Log("PAY", "QueryOrderInGame errMsg: " + errMsg);
                    PayManager.Instance.OrderCheckCallBack("-1#query#errMsg");
                }
            );
        }
    }
}
