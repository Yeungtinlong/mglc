#if UNITY_EDITOR
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Xml;
using UnityEngine;

namespace Wb
{
    internal class PayPc : PayBase
    {
        private List<string> tradeIdArray = new List<string>();

        public override void init()
        {
        }

        public override void OrderPay(int payId)
        {
            ResponseDialog.ShowResponseDialog(payId.ToString(), (ret, info) =>
            {
                if (ret)
                {
                    PayManager.Instance.PayCheckCallBack(payId + "#Paysuccess#userdata#tradeid_" + payId);
                }
                else
                {
                    PayManager.Instance.PayCheckCallBack(payId + "#Payfail#userdata#tradeid_" + payId);
                }
            });
        }

        public override void OrderPay(int payId, int price)
        {
            ResponseDialog.ShowResponseDialog(payId.ToString(), (ret, info) =>
            {
                if (ret)
                {
                    PayManager.Instance.PayCheckCallBack(payId + "#Paysuccess#userdata#tradeid_" + payId);
                }
                else
                {
                    PayManager.Instance.PayCheckCallBack(payId + "#Payfail#userdata#tradeid_" + payId);
                }
            });
        }

        public override void OrderPay(int payId, string userData)
        {
            ResponseDialog.ShowResponseDialog(payId.ToString(), (ret, info) =>
            {
                if (ret)
                {
                    PayManager.Instance.PayCheckCallBack(payId + "#Paysuccess#" + userData + "#tradeid_" + payId);
                }
                else
                {
                    PayManager.Instance.PayCheckCallBack(payId + "#Payfail#" + userData + "#tradeid_" + payId);
                }
            });
        }

        public override void OrderPay(int payId, int price, string userData)
        {
            ResponseDialog.ShowResponseDialog(payId.ToString(), (ret, info) =>
            {
                if (ret)
                {
                    PayManager.Instance.PayCheckCallBack(payId + "#Paysuccess#" + userData + "#tradeid_" + payId);
                }
                else
                {
                    PayManager.Instance.PayCheckCallBack(payId + "#Payfail#" + userData + "#tradeid_" + payId);
                }
            });
        }

        public override void OrderPay(int payId, int price, int type, string userData)
        {
            ResponseDialog.ShowResponseDialog(payId.ToString(), (ret, info) =>
            {
                if (ret)
                {
                    PayManager.Instance.PayCheckCallBack(payId + "#Paysuccess#" + userData + "#tradeid_" + payId);
                }
                else
                {
                    PayManager.Instance.PayCheckCallBack(payId + "#Payfail#" + userData + "#tradeid_" + payId);
                }
            });
        }

        public override void OrderPay(int payId, int price, string giftId, string giftType, int giftNum, string levelId, string tokenType, string userData, string payPush)
        {
            ResponseDialog.ShowResponseDialog(payId.ToString(), (ret, info) =>
            {
                if (ret)
                {
                    TjManager.Instance.TjPayCharge("tradeid_" + payId, 1, 0);
                    PayManager.Instance.PayCheckCallBack(payId + "#Paysuccess#" + userData + "#tradeid_" + payId);
                }
                else
                {
                    TjManager.Instance.TjPayCharge("tradeid_" + payId, 2, 0);
                    PayManager.Instance.PayCheckCallBack(payId + "#Payfail#" + userData + "#tradeid_" + payId);
                }
            });
            tradeIdArray.Add("tradeid_" + payId + "#" + payId + "#" + userData);
            TjManager.Instance.TjPayPurchase("tradeid_" + payId, payId, price, giftId, giftType, levelId, tokenType, userData, payPush);
        }

        public override void OrderPay(Dictionary<string, string> dic, int isUseConfig)
        {
            int payId = int.Parse(dic["id"]);
            string userData = dic["userdata"];
            int price = int.Parse(dic["price"]);
            string giftId = dic["giftId"];
            string giftType = dic["giftType"];
            string levelId = dic["levelId"];
            string tokenType = dic["tokenType"];
            string payPush = dic["payPush"];
            ResponseDialog.ShowResponseDialog(payId.ToString(), (ret, info) =>
            {
                if (ret)
                {
                    TjManager.Instance.TjPayCharge("tradeid_" + payId, 1, 0);
                    PayManager.Instance.PayCheckCallBack(payId + "#Paysuccess#" + userData + "#tradeid_" + payId);
                }
                else
                {
                    TjManager.Instance.TjPayCharge("tradeid_" + payId, 2, 0);
                    PayManager.Instance.PayCheckCallBack(payId + "#Payfail#" + userData + "#tradeid_" + payId);
                }
            });
            tradeIdArray.Add("tradeid_" + payId + "#" + payId + "#" + userData);
            TjManager.Instance.TjPayPurchase("tradeid_" + payId, payId, price, giftId, giftType, levelId, tokenType, userData, payPush);
        }
        
        public override void OrderPay(string payId, int price)
        {
            ResponseDialog.ShowResponseDialog(payId.ToString(), (ret, info) =>
            {
                if (ret)
                {
                    PayManager.Instance.PayCheckCallBack(payId + "#Paysuccess#userdata#tradeid_" + payId);
                }
                else
                {
                    PayManager.Instance.PayCheckCallBack(payId + "#Payfail#userdata#tradeid_" + payId);
                }
            });
        }

        public override void OrderPay(string payId, string userData)
        {
            ResponseDialog.ShowResponseDialog(payId.ToString(), (ret, info) =>
            {
                if (ret)
                {
                    PayManager.Instance.PayCheckCallBack(payId + "#Paysuccess#" + userData + "#tradeid_" + payId);
                }
                else
                {
                    PayManager.Instance.PayCheckCallBack(payId + "#Payfail#" + userData + "#tradeid_" + payId);
                }
            });
        }

        public override void OrderPay(string payId, int price, string userData)
        {
            ResponseDialog.ShowResponseDialog(payId.ToString(), (ret, info) =>
            {
                if (ret)
                {
                    PayManager.Instance.PayCheckCallBack(payId + "#Paysuccess#" + userData + "#tradeid_" + payId);
                }
                else
                {
                    PayManager.Instance.PayCheckCallBack(payId + "#Payfail#" + userData + "#tradeid_" + payId);
                }
            });
        }

        public override void OrderPay(string payId, int price, int type, string userData)
        {
            ResponseDialog.ShowResponseDialog(payId.ToString(), (ret, info) =>
            {
                if (ret)
                {
                    PayManager.Instance.PayCheckCallBack(payId + "#Paysuccess#" + userData + "#tradeid_" + payId);
                }
                else
                {
                    PayManager.Instance.PayCheckCallBack(payId + "#Payfail#" + userData + "#tradeid_" + payId);
                }
            });
        }

        public override void OrderPay(string payId, int price, string giftId, string giftType, int giftNum, string levelId, string tokenType, string userData, string payPush)
        {
            ResponseDialog.ShowResponseDialog(payId.ToString(), (ret, info) =>
            {
                if (ret)
                {
                    TjManager.Instance.TjPayCharge("tradeid_" + payId, 1, 0);
                    PayManager.Instance.PayCheckCallBack(payId + "#Paysuccess#" + userData + "#tradeid_" + payId);
                }
                else
                {
                    TjManager.Instance.TjPayCharge("tradeid_" + payId, 2, 0);
                    PayManager.Instance.PayCheckCallBack(payId + "#Payfail#" + userData + "#tradeid_" + payId);
                }
            });
            tradeIdArray.Add("tradeid_" + payId + "#" + payId + "#" + userData);
        }

        public override int GetGiftCtrlFlagUse(int giftId)
        {
            return 1;
        }

        public override bool IsSupportExit()
        {
            return true;
        }

        public override void OpenExitGame()
        {
            Wb.CoreManager.Instance.Log("PayPc", "模拟数据-设置成功");
        }

        public override bool IsMoreGameBtn()
        {
            return true;
        }

        public override void OpenMoreGame()
        {
            Wb.CoreManager.Instance.Log("PayPc", "模拟数据-设置成功");
        }

        public override bool IsPayReady()
        {
            return false;
        }

        public override int GetDefaultPayType()
        {
            return 11;
        }

        public override bool IsBillingPointExist(string bp)
        {
            return false;
        }

        public override int GetButtonType(int id)
        {
            return 1;
        }

        public override int GetMarketType()
        {
            return 1;
        }

        public override void OrderPayWithType(int payId, int price, int payType, string userData)
        {
            ResponseDialog.ShowResponseDialog(payId.ToString(), (ret, info) =>
            {
                if (ret)
                {
                    PayManager.Instance.PayCheckCallBack(payId + "#Paysuccess#" + userData + "#tradeid_" + payId);
                }
                else
                {
                    PayManager.Instance.PayCheckCallBack(payId + "#Payfail#" + userData + "#tradeid_" + payId);
                }
            });
        }

        public override void OpenMarket(string packageName)
        {
            Wb.CoreManager.Instance.Log("PayPc", "模拟数据-设置成功");
        }

        public override void OpenAppraise()
        {
            Wb.CoreManager.Instance.Log("PayPc", "模拟数据-设置成功");
        }

        public override void ShowPayFailDialog()
        {
            Wb.CoreManager.Instance.Log("PayPc", "模拟数据-设置成功");
        }
        public override void SetPayWxFirst()
        {
            Wb.CoreManager.Instance.Log("PayPc", "模拟数据-设置成功");
        }

        public override void SetPayZfbFirst()
        {
            Wb.CoreManager.Instance.Log("PayPc", "模拟数据-设置成功");
        }

        public override string[] GetLostTradeInfoList()
        {
            return tradeIdArray.ToArray();
        }

        public override void ClearTradeInfoList(string tradeId)
        {
            for (var i = 0; i < tradeIdArray.Count; i++)
            {
                if (tradeIdArray[i].IndexOf(tradeId, StringComparison.Ordinal) != -1)
                {
                    tradeIdArray.RemoveAt(i);
                }
            }
        }

        public override void QueryOrder(string orderId)
        {
            ResponseDialog.ShowResponseDialog("", (ret, info) =>
            {
                if (ret)
                {
                    PayManager.Instance.PayCheckCallBack("1#Paysuccess#模拟数据#" + orderId);
                }
                else
                {
                    PayManager.Instance.PayCheckCallBack("1#Payfail#模拟数据#" + orderId);
                }
            });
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
        /// 获取默认支付类型计费点信息
        /// </summary>
        /// <returns></returns>
        public override string GetDefaultFeeInfo()
        {
            var xml = Wb.CoreManager.Instance.getAssetsFileData("feedata_wx.xml");
            return xml.Length > 0 ? xml : "";
        }
    }
}

#endif
