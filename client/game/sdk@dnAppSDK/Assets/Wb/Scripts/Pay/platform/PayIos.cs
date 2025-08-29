#if UNITY_IOS
using System;
using UnityEngine;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Xml;


namespace Wb
{
    internal class PayIos : PayBase
    {
        public override int GetDefaultPayType()
        {
            return IosBridge.GetDefaultPayType();
        }

        public override int GetButtonType(int id)
        {
            return IosBridge.GetButtonType(id);
        }

        public override int GetGiftCtrlFlagUse(int giftId)
        {
            return IosBridge.GetGiftCtrlFlagUse(giftId);
        }

        public override int GetMarketType()
        {
            return IosBridge.GetMarketType();
        }

        public override void init()
        {
        }

        public override bool IsBillingPointExist(string bp)
        {
            return IosBridge.IsBillingPointExist(bp);
        }

        public override void OpenAppraise()
        {
            IosBridge.OpenAppraise();
        }

        public override void OpenMarket(string packageName)
        {
            IosBridge.OpenMarket(packageName);
        }

        public override void OrderPay(int payId)
        {
            IosBridge.OrderPay(payId);
        }
        public override void OrderPay(int payId, string userData)
        {
            IosBridge.OrderPay2(payId, userData);
        }
        public override void OrderPay(int payId, int price, string userData)
        {
            IosBridge.OrderPay3(payId, price, userData);
        }

        public override void OrderPay(int payId, int price, string giftId, string giftType, int giftNum, string levelId, string tokenType, string userdata, string payPush) 
        {
            IosBridge.OrderPay4(payId, price, giftId, giftType, giftNum, levelId, tokenType, userdata, payPush);
        }

        public override void OrderPay(int payId, int price, string giftId, string giftType, int giftNum, string levelId, string tokenType, string userdata, string payPush, string productId) 
        {
            IosBridge.OrderPay5(payId, price, giftId, giftType, giftNum, levelId, tokenType, userdata, payPush, productId);
        }

        public override void OrderPay(string json)
        {
            IosBridge.OrderPayJson(json);
        }
        public override void OrderPay(string payId, string userData)
        {
            IosBridge.OrderPay2(payId, userData);
        }
        public override void OrderPay(string payId, int price, string userData)
        {
            IosBridge.OrderPay3(payId, price, userData);
        }

        public override void OrderPay(string payId, int price, string giftId, string giftType, int giftNum, string levelId, string tokenType, string userdata, string payPush) 
        {
            IosBridge.OrderPay4(payId, price, giftId, giftType, giftNum, levelId, tokenType, userdata, payPush);
        }

        public override void OrderPay(string payId, int price, string giftId, string giftType, int giftNum, string levelId, string tokenType, string userdata, string payPush, string productId) 
        {
            IosBridge.OrderPay5(payId, price, giftId, giftType, giftNum, levelId, tokenType, userdata, payPush, productId);
        }
        public override void OrderPayWithType(int payId, int price, int payType, string userData)
        {
            IosBridge.OrderPayWithType(payId, price, payType, userData);
        }
        public override void OrderPayWithType(string payId, int price, int payType, string userData)
        {
            IosBridge.OrderPayWithType(payId, price, payType, userData);
        }
        public override string[] GetLostTradeIdList() 
        {
            string info = IosBridge.GetLostTradeIdList();
            if (!string.IsNullOrWhiteSpace(info))
            {
                string[] tradeList = info.Split(new char[] { ',' });
                return tradeList;
            }
            return null;
        }

        public override void ClearTradeIdList(string tradeId) 
        { 
            IosBridge.ClearTradeIdList(tradeId);
        }

        public override string[] GetLostTradeInfoList()
        {
            string info = IosBridge.GetLostTradeInfoList();
            if (!string.IsNullOrWhiteSpace(info))
            {
                string[] tradeList = info.Split(new char[] { ',' });
                return tradeList;
            }
            return null;
        }

        public override void ClearTradeInfoList(string tradeId)
        {
            IosBridge.ClearTradeInfoList(tradeId);
        }

        /// <summary>
        /// 根据支付类型获取计费点信息
        /// </summary>
        /// <param name="payType">支付类型</param>
        /// <returns></returns>
        public override string GetFeeInfoByType(int payType)
        {
            var xml = Wb.CoreManager.Instance.getAssetsFileData("feedata_wx.xml");
            return xml.Length > 0 ? xml : "";
        }

        /// <summary>
        /// 根据计费点id获取计费信息
        /// </summary>
        /// <param name="payType">支付类型</param>
        /// <param name="payId">计费点</param>
        /// <returns></returns>
        public override string GetFeeItemByTypeAndId(int payType, int payId)
        {
            var xml = GetFeeInfoByType(payType);
            if (xml.Length <= 0) return "";
            var xmlDoc = new XmlDocument();
            var settings = new XmlReaderSettings
            {
                IgnoreComments = true
            };
            using (var reader = XmlReader.Create(new StringReader(xml), settings))
            {
                xmlDoc.Load(reader);
                var node = xmlDoc.SelectSingleNode("data")?.ChildNodes;
                //遍历节点
                if (node == null) return "";
                foreach (XmlElement config in node)
                {
                    if (config.InnerXml.Length <= 0 || !config.InnerXml.Contains("<ID>" + payId + "</ID>")) continue;
                    var json = config.Cast<XmlElement>().Aggregate("{", (current, item) => current + ("\"" + item.Name + "\":\"" + item.InnerText + "\","));
                    json = json.Substring(0, json.Length - 1) + "}";
                    return json.Length > 5 ? json : "";
                }
            }
            return "";
        }

        /// <summary>
        /// 根据计费点id获取默认支付类型的计费点信息
        /// </summary>
        /// <param name="payId">计费点</param>
        /// <returns></returns>
        public override string GetDefaultFeeItem(int payId)
        {
            var xml = GetDefaultFeeInfo();
            if (xml.Length <= 0) return "";
            var xmlDoc = new XmlDocument();
            var settings = new XmlReaderSettings
            {
                IgnoreComments = true
            };
            using (var reader = XmlReader.Create(new StringReader(xml), settings))
            {
                xmlDoc.Load(reader);
                var node = xmlDoc.SelectSingleNode("data")?.ChildNodes;
                //遍历节点
                if (node == null) return "";
                foreach (XmlElement config in node)
                {
                    if (config.InnerXml.Length <= 0 || !config.InnerXml.Contains("<ID>" + payId + "</ID>")) continue;
                    var json = config.Cast<XmlElement>().Aggregate("{", (current, item) => current + ("\"" + item.Name + "\":\"" + item.InnerText + "\","));
                    json = json.Substring(0, json.Length - 1) + "}";
                    return json.Length > 5 ? json : "";
                }
            }
            return "";
        }

        /// <summary>
        /// 根据计费点id获取计费信息
        /// </summary>
        /// <param name="payType">支付类型</param>
        /// <param name="payId">计费点</param>
        /// <returns></returns>
        public override string GetFeeItemByTypeAndId(int payType, string payId)
        {
            var xml = GetFeeInfoByType(payType);
            if (xml.Length <= 0) return "";
            var xmlDoc = new XmlDocument();
            var settings = new XmlReaderSettings
            {
                IgnoreComments = true
            };
            using (var reader = XmlReader.Create(new StringReader(xml), settings))
            {
                xmlDoc.Load(reader);
                var node = xmlDoc.SelectSingleNode("data")?.ChildNodes;
                //遍历节点
                if (node == null) return "";
                foreach (XmlElement config in node)
                {
                    if (config.InnerXml.Length <= 0 || !config.InnerXml.Contains("<ID>" + payId + "</ID>")) continue;
                    var json = config.Cast<XmlElement>().Aggregate("{", (current, item) => current + ("\"" + item.Name + "\":\"" + item.InnerText + "\","));
                    json = json.Substring(0, json.Length - 1) + "}";
                    return json.Length > 5 ? json : "";
                }
            }
            return "";
        }

        /// <summary>
        /// 根据计费点id获取默认支付类型的计费点信息
        /// </summary>
        /// <param name="payId">计费点</param>
        /// <returns></returns>
        public override string GetDefaultFeeItem(string payId)
        {
            var xml = GetDefaultFeeInfo();
            if (xml.Length <= 0) return "";
            var xmlDoc = new XmlDocument();
            var settings = new XmlReaderSettings
            {
                IgnoreComments = true
            };
            using (var reader = XmlReader.Create(new StringReader(xml), settings))
            {
                xmlDoc.Load(reader);
                var node = xmlDoc.SelectSingleNode("data")?.ChildNodes;
                //遍历节点
                if (node == null) return "";
                foreach (XmlElement config in node)
                {
                    if (config.InnerXml.Length <= 0 || !config.InnerXml.Contains("<ID>" + payId + "</ID>")) continue;
                    var json = config.Cast<XmlElement>().Aggregate("{", (current, item) => current + ("\"" + item.Name + "\":\"" + item.InnerText + "\","));
                    json = json.Substring(0, json.Length - 1) + "}";
                    return json.Length > 5 ? json : "";
                }
            }
            return "";
        }
        
        /// <summary>
        /// 获取默认支付类型计费点信息
        /// </summary>
        /// <returns></returns>
        public override string GetDefaultFeeInfo()
        {
            var xml = Wb.CoreManager.Instance.getAssetsFileData("feedata_wx.xml");
            return xml.Length > 0 ? xml : "";
        }

        public override string GetUnshippedOrderList() 
        { 
            return IosBridge.GetUnshippedOrderList(); 
        }

        public override string ConsumePayOrder(string orderId) 
        { 
            return IosBridge.ConsumePayOrder(orderId); 
        }

        /// <summary>
        /// 设置自动消单开关
        /// false关闭sdk自动消单有游戏自己处理
        /// true或不设置默认开启sdk主动消单
        /// </summary>
        /// <param name="isConsumer">true or false</param>
        public override void SetConsumeOrderSwitch(bool isConsumer)
        {
            IosBridge.SetConsumeOrderSwitch(isConsumer);
        }

        public override void ReplenishmentPayOrder() 
        {
            IosBridge.ReplenishmentPayOrder();
        }

        public override void GetUnshippedOrderListInThread()
        {
            IosBridge.GetUnshippedOrderListInThread();
        }

 public override void QueryOrderInGame(string orderId)
        {
            Wb.CoreManager.Instance.Log("PayIos", "PayIos QueryOrderInGame orderId: " + orderId);
            var queryOrderUrl = CoreManager.Instance.GetHostUrl("p", "/pay/order/v3/query");
            var dic = new Dictionary<string, string>
            {
                ["appid"] = CoreManager.Instance.GetAppid(),
                ["transactionId"] = orderId,
                ["nonceStr"] = ToolManager.Instance.GetRandomString(25),
                ["timestamp"] = "" + new DateTimeOffset(DateTime.UtcNow).ToUnixTimeSeconds()
            };
            var md5Str = ToolManager.Instance.GenSign(CoreManager.Instance.GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Wb.CoreManager.Instance.Log("PayIos", "dnsdk: QueryOrder json: " + json);
            ToolManager.Instance.HttpRequest(queryOrderUrl, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Wb.CoreManager.Instance.Log("PayIos", "dnsdk: QueryOrder response: " + response);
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
                    Wb.CoreManager.Instance.Log("PayIos", "dnsdk: QueryOrder errMsg: " + errMsg);
                    PayManager.Instance.OrderCheckCallBack("-1#query#errMsg");
                }
            );
        }

    }
}
#endif