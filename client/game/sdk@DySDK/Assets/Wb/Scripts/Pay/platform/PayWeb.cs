#if UNITY_WEBGL && !DY_MINI_GAME
using System;
using System.Collections.Generic;
using LitJson;
using UnityEngine;

namespace Wb
{
    public class PayWeb : PayBase
    {
#if UNITY_WEBGL
        public override void GetTradeOrderId(string userId, string custom, string payId, string payPrice, string payDesc) 
        { 
            MiniGameBridge.GetTradeOrderId(userId, custom, payId, payPrice, payDesc);
        }
        public override void ConsumeOrder(string orderId) 
        { 
            MiniGameBridge.ConsumeOrder(orderId);
        }

        public override void QueryOrder(string orderId) 
        { 
            MiniGameBridge.QueryOrder(orderId);
        }

        public override void GetLostOrder()
        {
            MiniGameBridge.GetLostOrder();
        }

        public override void OrderPay(int payId, int price, string giftId, string giftType, int giftNum, string levelId, string tokenType, string userdata, string payPush) 
        { 
            Debug.Log("该方法没有实现，调用小游戏-内购统计支付");
        }

        /// <summary>
        /// 小游戏-内购统计支付
        /// </summary>
        public override void OrderPay(int payId, int price, string payDesc, string giftId, string giftType, string levelId, string tokenType, string userData, string payPush, string userId, string custom) 
        {
            MiniGameBridge.OrderPay(payId, price, payDesc, giftId, giftType, levelId, tokenType, userData, payPush, userId, custom);
        }
        
        /// <summary>
        /// 小游戏-内购统计支付
        /// </summary>
        /// <param name="json">支付参数</param>
        public override void OrderPay(string json)
        {
            MiniGameBridge.OrderPayJson(json);
        }   

        public override void MiniPay(int ver, string json) 
        {
            MiniGameBridge.MiniPay(ver, json);
        }

        public override string[] GetLostTradeInfoList() 
        {
            string ret = MiniGameBridge.GetLostTradeInfoList();
            if (ret.Length > 0)
            {
                ret = ret.Substring(1, ret.Length - 2);
                string[] tradeInfo = ret.Split(',');
                return tradeInfo;
            }
            return null;
        }

        public override void ClearTradeInfoList(string tradeId) 
        {
            MiniGameBridge.ClearTradeInfoList(tradeId);
        }

        public override void SetConsumeOrderSwitch(bool isConsumer)
        {
            MiniGameBridge.SetConsumeOrderSwitch(isConsumer);
        }
        
        public override bool GetConsumeOrderSwitch()
        {
           return MiniGameBridge.GetConsumeOrderSwitch() == 1;
        }
        
        public override void ReplenishmentPayOrder() 
        {
            MiniGameBridge.ReplenishmentPayOrder();
        }
        
        public override void GetUnshippedOrderListInThread()
        {
            MiniGameBridge.GetLostOrder();
        }
        
        public override void QueryOrderInGame(string orderId)
        {
            Debug.Log("PayWeb QueryOrderInGame orderId: " + orderId);
            const string queryOrderUrl = "https://p.vigame.cn/pay/order/v3/query";
            var dic = new Dictionary<string, string>
            {
                ["appid"] = Wb.AppInfo.AppId,
                ["transactionId"] = orderId,
                ["nonceStr"] = ToolManager.Instance.GetRandomString(25),
                ["timestamp"] = "" + new DateTimeOffset(DateTime.UtcNow).ToUnixTimeSeconds()
            };
            var md5Str = ToolManager.Instance.GenSign(Wb.AppInfo.AppKey, dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Debug.Log("dnsdk: QueryOrder json: " + json);
            ToolManager.Instance.HttpRequest(queryOrderUrl, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Debug.Log("dnsdk: QueryOrder response: " + response);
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
                    Debug.Log("dnsdk: QueryOrder errMsg: " + errMsg);
                    PayManager.Instance.OrderCheckCallBack("-1#query#errMsg");
                }
            );
        }
#endif
    }
}
#endif
