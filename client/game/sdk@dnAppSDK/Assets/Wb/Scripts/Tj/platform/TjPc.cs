#if UNITY_EDITOR
using System;
using UnityEngine;
using System.Collections.Generic;
using System.Collections;

namespace Wb
{
    internal class TjPc : TjBase
    {
        public override void init()
        {
        }

        private void PrintText(string msg, bool isError = false)
        {
            Wb.CoreManager.Instance.Log("TjPc", msg);
        }

        private void ReportData(string type, string eventID, string data = "")
        {
            var eventData = new Wb.LitJson.JsonData();
            eventData["type"] = type;
            eventData["eventid"] = eventID;
            eventData["openid"] = "openid_1234";
            eventData["appid"] = "13665";
            eventData["pid"] = "13665001";
            eventData["channel"] = "test";
            eventData["unionid"] = "unionid_123";
            eventData["version"] = "1.0.1";
            eventData["platform"] = "editor";
            eventData["provider"] = "dn";
            eventData["openCode"] = "openCode_1234";
            eventData["usercode"] = "usercode_1234";
            TimeSpan ts = DateTime.UtcNow - new DateTime(1970, 1, 1, 0, 0, 0, 0);
            long timestamp = Convert.ToInt64(ts.TotalMilliseconds);
            eventData["ts_ms"] = timestamp;
            eventData["dnsdkVersion"] = "v1.0.0";
            eventData["query"] = "{}";
            eventData["pid"] = "pid_001";

            try
            {
                Wb.LitJson.JsonData tmp = Wb.LitJson.JsonMapper.ToObject(data);
                if (tmp.Keys.Count > 0)
                {
                    eventData["data"] = tmp;
                }
            }
            catch (Exception)
            {
                eventData["data"] = data;
            }

            if (type.Equals("tracking"))
            {
                var isActive = PlayerPrefs.GetString("ptActive", "");
                if (isActive.Length > 0 && eventID.Equals("active"))
                {
                    return;
                }

                var isRegister = PlayerPrefs.GetString("ptRegister", "");
                if (isRegister.Length > 0 && eventID.Equals("active_register"))
                {
                    return;
                }

                if (eventID.Equals("active_register"))
                {
                    PlayerPrefs.SetString("ptRegister", "true");
                }

                if (eventID.Equals("active"))
                {
                    PlayerPrefs.SetString("ptActive", "true");
                }

                //获取保存query数据，tracking事件上报
                var dnsdkQuery = PlayerPrefs.GetString("dnsdkQuery", "");
                if (dnsdkQuery.Length > 3)
                {
                    eventData["query"] = dnsdkQuery;
                }

                //根据本地配置获取渠道，tracking事件上报
                var channel = PlayerPrefs.GetString("dnsdkChannel", "");
                if (channel.Length > 0)
                {
                    eventData["channel"] = channel;
                }
            }
            else
            {
                eventData["channel"] = "test";
            }

            // login事件添加设备信息
            if (eventID.Equals("login"))
            {
                var jsonData = new Wb.LitJson.JsonData();
                jsonData["os"] = "windows";
                jsonData["osui"] = "windows 10";
                eventData["deviceInfo"] = jsonData;

                if (Application.internetReachability == NetworkReachability.NotReachable)
                {
                    eventData["wifi"] = "none";
                }

                if (Application.internetReachability == NetworkReachability.ReachableViaCarrierDataNetwork)
                {
                    eventData["wifi"] = "mobile";
                }

                if (Application.internetReachability == NetworkReachability.ReachableViaLocalAreaNetwork)
                {
                    eventData["wifi"] = "wifi";
                }
            }

            ToolManager.Instance.HttpRequest("https://x.vimedia.cn/v1/postLittleGameData", eventData.ToJson(),
                response => { PrintText("reportData success: " + response); },
                errMsg => { PrintText("reportData fail: " + errMsg, true); }
            );
        }

        public override void TJCustomEvent(string eventId)
        {
            ReportData("custom", eventId);
        }

        public override void TJCustomEvent(string eventId, string json)
        {
            ReportData("custom", eventId, json);
        }

        public override void TJCustomEvent(string eventId, Dictionary<string, string> attributes)
        {
            var json = ToolManager.Instance.DictionaryToJson(attributes);
            ReportData("custom", eventId, json);
        }

        public override void TjSendShowEvent(string eventId, string val)
        {
            ReportData("pushShow", eventId, val);
        }

        public override void TjSendClickEvent(string eventId, string val)
        {
            ReportData("pushClick", eventId, val);
        }

        public override void TjSendVideoShowEvent(string val)
        {
            ReportData("adTrack", "showVideo", val);
        }

        public override void TjSendLevelEvent(string eventId, string val)
        {
            ReportData("level", eventId, val);
        }

        public override void TjSendAccountEvent(string eventId, string val)
        {
            ReportData("account", eventId, val);
        }

        public override void TjSendShareEvent(string eventId, string val)
        {
            ReportData("share", eventId, val);
        }

        public override void TjSendTrackingEvent(string eventId, string val)
        {
            ReportData("tracking", eventId, val);
        }

        public override void TjPayPurchase(string orderId, int payId, int price, string giftId, string giftType,
            string levelId, string tokenType, string userData, string payPush)
        {
            var payInfo = new Wb.LitJson.JsonData();
            payInfo["pay_id"] = payId;
            payInfo["order_id"] = orderId;
            payInfo["gift_id"] = giftId;
            payInfo["gift_type"] = giftType;
            payInfo["gift_price"] = price;
            payInfo["level_id"] = levelId;
            payInfo["token_type"] = tokenType;
            payInfo["user_data"] = userData;
            payInfo["charge_money"] = price;
            payInfo["pay_push"] = payPush;
            TimeSpan ts = DateTime.UtcNow - new DateTime(1970, 1, 1, 0, 0, 0, 0);
            long timestamp = Convert.ToInt64(ts.TotalMilliseconds);
            payInfo["order_timestamp"] = timestamp;
            Wb.LitJson.JsonData local = null;
            var json = PlayerPrefs.GetString("TjPay", "");
            // PrintText("TjPayPurchase str = " + json);
            if (json.Length == 0 || json.Equals("{}"))
            {
                local = new Wb.LitJson.JsonData();
                local[orderId] = payInfo;
            }
            else
            {
                local = Wb.LitJson.JsonMapper.ToObject(json);
                local[orderId] = payInfo;
            }

            PlayerPrefs.SetString("TjPay", local.ToJson());
            //payInfo.Remove("pay_id");
            //payInfo.Remove("user_data");
            //payInfo.Remove("charge_money");
            //payInfo.Remove("order_timestamp");
            ((IDictionary)payInfo).Remove("pay_id");
            ((IDictionary)payInfo).Remove("user_data");
            ((IDictionary)payInfo).Remove("charge_money");
            ((IDictionary)payInfo).Remove("order_timestamp");

            ReportData("custom", "pay_purchase", payInfo.ToJson());
        }

        public override void TjPayCharge(string orderId, int payStatus, int isReplenish)
        {
            string json = PlayerPrefs.GetString("TjPay", "");
            // PrintText("TjPayCharge json = " + json);
            if (json.Length == 0) return;
            Wb.LitJson.JsonData local = Wb.LitJson.JsonMapper.ToObject(json);
            if (local.Keys.Contains(orderId))
            {
                local[orderId]["payment_status"] = payStatus;
                local[orderId]["is_replenish"] = isReplenish;
                //删除多余上报参数
                var tmp = local[orderId];
                if (tmp.Keys.Contains("pay_id")) ((IDictionary)tmp).Remove("pay_id"); //tmp.Remove("pay_id");
                if (tmp.Keys.Contains("user_data")) ((IDictionary)tmp).Remove("user_data"); //tmp.Remove("user_data");
                if (tmp.Keys.Contains("pay_push")) ((IDictionary)tmp).Remove("pay_push"); //tmp.Remove("pay_push");
                ReportData("custom", "pay_charge", tmp.ToJson());
                //失败或取消，本地删除订单
                if (payStatus != 1) ((IDictionary)local).Remove(orderId); //local.Remove(orderId);
                PlayerPrefs.SetString("TjPay", local.ToJson());
            }
            else
            {
                PrintText("TjPayCharge 本地不存在该笔订单 orderId = " + orderId);
            }
        }

        public override void ChargeResult(string orderId)
        {
            string json = PlayerPrefs.GetString("TjPay", "");
            // PrintText("ChargeResult json = " + json);
            if (json.Length == 0) return;
            Wb.LitJson.JsonData local = Wb.LitJson.JsonMapper.ToObject(json);
            if (local.Keys.Contains(orderId))
            {
                //删除多余上报参数
                if (local[orderId].Keys.Contains("pay_id"))
                    ((IDictionary)local).Remove("pay_id"); //local[orderId].Remove("pay_id");
                if (local[orderId].Keys.Contains("user_data"))
                    ((IDictionary)local).Remove("user_data"); //local[orderId].Remove("user_data");
                if (local[orderId].Keys.Contains("charge_money"))
                    ((IDictionary)local).Remove("charge_money"); //local[orderId].Remove("charge_money");
                if (local[orderId].Keys.Contains("payment_status"))
                    ((IDictionary)local).Remove("payment_status"); //local[orderId].Remove("payment_status");
                if (local[orderId].Keys.Contains("pay_push"))
                    ((IDictionary)local).Remove("pay_push"); //local[orderId].Remove("pay_push");
                ReportData("custom", "pay_on_account", local[orderId].ToJson());
                //local.Remove(orderId);
                ((IDictionary)local).Remove(orderId);
            }
            else
            {
                PrintText("ChargeResult 本地不存在该笔订单 orderId = " + orderId);
                return;
            }

            //遍历本地保存的数据，删除超过2天的数据
            foreach (string key in local.Keys)
            {
                Wb.LitJson.JsonData ele = local[key];
                TimeSpan ts = DateTime.UtcNow - new DateTime(1970, 1, 1, 0, 0, 0, 0);
                long timestamp = Convert.ToInt64(ts.TotalMilliseconds);
                if ((timestamp - long.Parse(ele["order_timestamp"].ToString())) > 2 * 24 * 60 * 60 * 1000)
                {
                    // local[key].Remove();
                    ((IDictionary)local).Remove(key);
                }
            }

            PlayerPrefs.SetString("TjPay", local.ToJson());
        }

        public override void StartLevel(string level)
        {
            ReportData("level", "begin", "{\"levelid\":\"" + level + "\"}");
        }

        public override void FinishLevel(string level, string score)
        {
            ReportData("level", "complete", "{\"levelid\":\"" + level + "\",\"score\":\"" + score + "\"}");
        }

        public override void FailLevel(string level, string score)
        {
            ReportData("level", "fail", "{\"levelid\":\"" + level + "\",\"score\":\"" + score + "\"}");
        }

        public override void TJCustomEvent(string eventId, Dictionary<string, object> attributes)
        {
            PrintText("TJEventValue eventId = " + eventId);
            PrintText("TJEventValue data = " + attributes.ToString());
        }

        public override void TJEventValue(string eventId, Dictionary<string, object> attributes, int duration)
        {
            PrintText("TJEventValue eventId = " + eventId);
            PrintText("TJEventValue data = " + attributes.ToString());
        }

        public override void TJEventValue(string eventId, Dictionary<string, string> attributes, int duration)
        {
            attributes.Add("attributes", attributes.ToString());
            ReportData("TJEventValue", eventId, ToolManager.Instance.DictionaryToJson(attributes));
        }

        public override void TJPay(double money, double coin, int source)
        {
            var attr = new Dictionary<string, string>
            {
                { "money", money.ToString() },
                { "coin", coin.ToString() },
                { "source", source.ToString() }
            };

            TJCustomEvent("TJPay", attr);
        }

        public override void TJPayAndBuy(double money, string item, int number, double price, int source)
        {
            var attr = new Dictionary<string, string>
            {
                { "money", money.ToString() },
                { "item", item },
                { "source", source.ToString() },
                { "number", number.ToString() },
                { "price", price.ToString() }
            };

            TJCustomEvent("TJPayAndBuy", attr);
        }

        public override void onPageStart(string sid)
        {
            TJCustomEvent("onPageStart", sid);
        }

        public override void onPageEnd(string sid)
        {
            TJCustomEvent("onPageEnd", sid);
        }

        public override void SetTjParameter(string json)
        {
            TJCustomEvent("setTjParameter", json);
        }

        public override void SetTjArtifact(string json)
        {
            TJCustomEvent("setTrackArtifact", json);
        }
    }
}
#endif