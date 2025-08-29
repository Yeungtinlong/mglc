#if DY_MINI_GAME
using System;
using UnityEngine;
using StarkSDKSpace;
using System.Collections.Generic;
using StarkSDKSpace.UNBridgeLib.LitJson;

namespace Wb
{
    public class TjDy : TjBase
    {
        private readonly string tjUrl = "https://x.vimedia.cn/v1/postLittleGameData";
        private EventUtil mEventUtil = null;

        private void PrintText(string msg, bool isError = false)
        {
            if (isError)
            {
                Debug.LogError("DNSDK: " + msg);
            }
            else
            {
                Debug.Log("DNSDK: " + msg);
            }
        }

        public override void init()
        {
            PrintText("深度事件上报对象初始化~");
            //创建深度事件上报对象
            mEventUtil = new EventUtil();
            //初始化深度事件配置
            mEventUtil.Init();
        }

        public override void LoginPost()
        {
            var type = "custom";
            var eventID = "login";
            var data = new JsonData
            {
                ["scene"] = "",
                ["label"] = ""
            };
            if (StarkSDK.s_ContainerEnv != null)
            {
                var launchOption = StarkSDK.s_ContainerEnv.GetLaunchOptionsSync();
                if (launchOption != null)
                {
                    if (Data.mQuery.Count > 1)
                    { 
                        foreach (KeyValuePair<string, string> kv in Data.mQuery)
                        {
                            if (kv.Value != null && !launchOption.Query.ContainsKey(kv.Key))
                            {
                                launchOption.Query.Add(kv.Key, kv.Value);
                            }
                        }
                    }
                    data["scene"] = launchOption.Scene;
                    if (launchOption.Query != null && launchOption.Query.ContainsKey("channel"))
                    {
                        // 从launchOption.Query参数中获取channel值
                        data["label"] = launchOption.Query["channel"]; 
                    }
                }
            }
            ReportData(type, eventID, data.ToJson());
        }

        private void ReportData(string type, string eventID, string data = "") 
        {
            var systemInfo = StarkSDK.API.GetSystemInfo();
            var eventData = new JsonData
            {
                ["type"] = type,
                ["eventid"] = eventID,
                ["openid"] = Data.openid,
                ["appid"] = Data.appid,
                ["pid"] = Data.appid,
                ["channel"] = "",
                ["unionid"] = Data.unionid,
                ["version"] = "",
                ["platform"] = systemInfo.platform,
                ["provider"] = Data.provider,
                ["openCode"] = Data.opencode,
                ["usercode"] = Data.usercode,
                ["ts_ms"] = new DateTimeOffset(DateTime.UtcNow).ToUnixTimeSeconds(),
                ["dnsdkVersion"] = Data.dnsdkVersion,
                ["query"] = "{}"
            };
            
            try
            {
                JsonData tmp = JsonMapper.ToObject(data);
                if (tmp.Keys.Count > 0)
                {
                    eventData["data"] = tmp;
                }
            }
            catch (Exception)
            {
                PrintText("上报数据data不是标准的json字符串格式");
                eventData["data"] = data;
            }


            if (CanIUse.GamePublishVersion)
            {
                eventData["version"] = StarkSDK.API.GamePublishVersion;
            }

            // 从launchOption.Query参数中获取数据
            var query = new Dictionary <string, string>();
            if (StarkSDK.s_ContainerEnv != null)
            {
                var launchOption = StarkSDK.s_ContainerEnv.GetLaunchOptionsSync();
                if (Data.mQuery.Count > 1)
                {
                    foreach (KeyValuePair<string, string> kv in Data.mQuery)
                    {
                        if (kv.Value != null && !launchOption.Query.ContainsKey(kv.Key))
                        {
                            launchOption.Query.Add(kv.Key, kv.Value);
                        }
                    }
                }
                if (launchOption != null && launchOption.Query != null && launchOption.Query.Count > 0)
                {
                    query = launchOption.Query;
                    if (launchOption.Query.ContainsKey("pid"))
                    {
                        // 从launchOption.Query参数中获取pid值
                        eventData["pid"] = launchOption.Query["pid"]; 
                    }
                }
            }

            if (type.Equals("tracking"))
            {
                var isActive = PlayerPrefs.GetString("ptActive", "");
                if (isActive.Length > 0 && eventID.Equals("active")) {
                    return;
                }

                var isRegister = PlayerPrefs.GetString("ptRegister", "");
                if (isRegister.Length > 0 && eventID.Equals("active_register")) {
                    return;
                }

                if (eventID.Equals("active_register")) {
                    PlayerPrefs.SetString("ptRegister", "true");
                }

                if (eventID.Equals("active"))
                {
                    PlayerPrefs.SetString("ptActive", "true");
                    if (query != null && query.Count > 0)
                    {
                        if (query.ContainsKey("clue_token"))
                        {
                            PlayerPrefs.SetString("dnsdkChannel", "tt");
                            PlayerPrefs.SetString("ptClueToken", query["clue_token"]);
                        }
                        if (query.ContainsKey("ad_id"))
                        {
                            PlayerPrefs.SetString("ptAdId", query["ad_id"]);
                        }
                        if (query.ContainsKey("creative_id"))
                        {
                            PlayerPrefs.SetString("ptCreativeId", query["creative_id"]);
                        }
                        //wx
                        if (query.ContainsKey("gdt_vid"))
                        {
                            PlayerPrefs.SetString("dnsdkChannel", "gdt");
                            PlayerPrefs.SetString("ptGdtVid", query["gdt_vid"]);
                        }
                        if (query.ContainsKey("weixinadinfo"))
                        {
                            PlayerPrefs.SetString("ptWeiXinAdInfo", query["weixinadinfo"]);
                            //将数据中.指前的数据作为ad_id使用
                            var ad_idL = query["weixinadinfo"].Split(new char[] { '.' });
                            if (ad_idL != null && ad_idL.Length > 0)
                            {
                                PlayerPrefs.SetString("ptAdId", ad_idL[0]);
                            }
                            PlayerPrefs.SetString("dnsdkChannel", "gdt");
                        }
                        if (query.ContainsKey("ad"))
                        {
                            PlayerPrefs.SetString("ptAd", query["ad"]);
                        }
                        if (query.ContainsKey("createid"))
                        {
                            PlayerPrefs.SetString("ptCreateId", query["createid"]);
                        }
                        //快手
                        if (query.ContainsKey("callback"))
                        {
                            PlayerPrefs.SetString("dnsdkChannel", "ks");
                            PlayerPrefs.SetString("callback", query["callback"]);
                        }
                        if (query.ContainsKey("ksCampaignId"))
                        {
                            PlayerPrefs.SetString("ksCampaignId", query["ksCampaignId"]);
                        }
                        if (query.ContainsKey("ksUnitId"))
                        {
                            PlayerPrefs.SetString("ksUnitId", query["ksUnitId"]);
                        }
                        if (query.ContainsKey("ksCreativeId"))
                        {
                            PlayerPrefs.SetString("ksCreativeId", query["ksCreativeId"]);
                        }
                        if (query.ContainsKey("ksChannel"))
                        {
                            PlayerPrefs.SetString("ksChannel", query["ksChannel"]);
                        }
                        //B站
                        if (query.ContainsKey("trackid"))
                        {
                            PlayerPrefs.SetString("dnsdkChannel", "bili");
                            PlayerPrefs.SetString("trackId", query["trackid"]);
                        }
                        if (query.ContainsKey("accountid"))
                        {
                            PlayerPrefs.SetString("accountid", query["accountid"]);
                        }
                        if (query.ContainsKey("campaignid"))
                        {
                            PlayerPrefs.SetString("campaignid", query["campaignid"]);
                        }
                        if (query.ContainsKey("creativeid"))
                        {
                            PlayerPrefs.SetString("creativeid", query["creativeid"]);
                        }
                        PrintText("保存query数据，tracking事件上报");
                        //保存query数据，tracking事件上报
                        var json = DictionaryToJson(query);
                        PlayerPrefs.SetString("dnsdkQuery", json);
                        eventData["query"] = JsonMapper.ToObject(json);
                    
                        //如果有channel值，则使用该值以该值为准
                        if (query.ContainsKey("channel"))
                        {
                            PlayerPrefs.SetString("dnsdkChannel", query["channel"]);
                            // 从launchOption.Query参数中获取pid值
                            eventData["channel"] = query["channel"]; 
                        }
                    }
                }

                //tt
                var clue_token = PlayerPrefs.GetString("ptClueToken", "");
                if (!string.IsNullOrWhiteSpace(clue_token))
                {
                    eventData["clue_token"] = clue_token;
                    eventData["channel"] = "tt";
                }
                var ad_id = PlayerPrefs.GetString("ptAdId", "");
                if (!string.IsNullOrWhiteSpace(ad_id))
                {
                    eventData["ad_id"] = ad_id;
                }
                var creative_id = PlayerPrefs.GetString("ptCreativeId", "");
                if (!string.IsNullOrWhiteSpace(creative_id))
                {
                    eventData["creative_id"] = creative_id;
                }
                //wx
                var gdt_vid = PlayerPrefs.GetString("ptGdtVid", "");
                if (gdt_vid !=null && gdt_vid.Length > 0)
                {
                    eventData["gdt_vid"] = gdt_vid;
                    eventData["channel"] = "gdt";
                }
                var weixinadinfo = PlayerPrefs.GetString("ptWeiXinAdInfo", "");
                if (weixinadinfo != null && weixinadinfo.Length > 0)
                {
                    eventData["weixinadinfo"] = weixinadinfo;
                    eventData["channel"] = "gdt";
                }
                var ad = PlayerPrefs.GetString("ptAd", "");
                if (ad != null && ad.Length > 0)
                {
                    eventData["ad"] = ad;
                }
                var createid = PlayerPrefs.GetString("ptCreateId", "");
                if (createid != null && createid.Length > 0)
                {
                    eventData["createid"] = createid;
                }
                //快手
                var callback = PlayerPrefs.GetString("callback", "");
                if (callback != null && callback.Length > 0)
                {
                    eventData["callback"] = callback;
                    eventData["channel"] = "ks";
                }
                var ksCampaignId = PlayerPrefs.GetString("ksCampaignId", "");
                if (ksCampaignId != null && ksCampaignId.Length > 0)
                {
                    eventData["ksCampaignId"] = ksCampaignId;
                }
                var ksUnitId = PlayerPrefs.GetString("ksUnitId", "");
                if (ksUnitId != null && ksUnitId.Length > 0)
                {
                    eventData["ksUnitId"] = ksUnitId;
                }
                var ksCreativeId = PlayerPrefs.GetString("ksCreativeId", "");
                if (ksCreativeId != null && ksCreativeId.Length > 0)
                {
                    eventData["ksCreativeId"] = ksCreativeId;
                }
                var ksChannel = PlayerPrefs.GetString("ksChannel", "");
                if (ksChannel != null && ksChannel.Length > 0)
                {
                    eventData["ksChannel"] = ksChannel;
                }
                //B站
                var trackId = PlayerPrefs.GetString("trackId", "");
                if (trackId != null && trackId.Length > 0)
                {
                    eventData["trackid"] = trackId;
                    eventData["channel"] = "bili";
                }
                var accountId = PlayerPrefs.GetString("accountid", "");
                if (accountId != null && accountId.Length > 0)
                {
                    eventData["accountid"] = accountId;
                }
                var campaignid = PlayerPrefs.GetString("campaignid", "");
                if (campaignid != null && campaignid.Length > 0)
                {
                    eventData["campaignid"] = campaignid;
                }
                var creativeid = PlayerPrefs.GetString("creativeid", "");
                if (creativeid != null && creativeid.Length > 0)
                {
                    eventData["creativeid"] = creativeid;
                }

                //保存query数据，tracking事件上报
                var dnsdkQuery = PlayerPrefs.GetString("dnsdkQuery", "");
                if (dnsdkQuery != null && dnsdkQuery.Length > 0)
                {
                    eventData["query"] = JsonMapper.ToObject(dnsdkQuery);
                }

                //根据本地配置获取渠道
                var channel = PlayerPrefs.GetString("dnsdkChannel", "");
                if (channel != null && channel.Length > 0)
                {
                    eventData["channel"] = channel;
                }
            } else {
                //tt
                if (query != null && query.ContainsKey("clue_token"))
                {
                    PlayerPrefs.SetString("customChannel", "tt");
                    eventData["channel"] = "tt";
                }
                //wx
                if (query != null && query.ContainsKey("gdt_vid"))
                {
                    PlayerPrefs.SetString("customChannel", "gdt");
                    eventData["channel"] = "gdt";
                }
                if (query != null && query.ContainsKey("weixinadinfo"))
                {
                    PlayerPrefs.SetString("customChannel", "gdt");
                    eventData["channel"] = "gdt";
                }
                //快手
                if (query != null && query.ContainsKey("callback"))
                {
                    PlayerPrefs.SetString("customChannel", "ks");
                    eventData["channel"] = "ks";
                }
                //B站
                if (query != null && query.ContainsKey("trackid"))
                {
                    PlayerPrefs.SetString("customChannel", "bili");
                    eventData["channel"] = "bili";
                }
                //路径有channel，以路径为准
                if (query != null && query.ContainsKey("channel") && query["channel"].Length > 0)
                {
                    eventData["channel"] = query["channel"];
                    PlayerPrefs.SetString("customChannel", query["channel"]);
                }

                if (query != null && query.Count > 0)
                {
                    PrintText("保存query数据，tracking事件上报 query != null");
                    eventData["query"] = JsonMapper.ToObject(DictionaryToJson(query));
                }
            }

            // login事件添加设备信息
            if (eventID.Equals("login")) 
            {
                JsonData jsonData = JsonMapper.ToObject(JsonUtility.ToJson(systemInfo));
                jsonData["os"] = systemInfo.platform ?? "";
                jsonData["osui"] = systemInfo.system ?? "";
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

            ToolManager.Instance.HttpRequest(tjUrl, eventData.ToJson(),
               response =>
               {
                   PrintText("reportData success: " + response);
               },
               errMsg =>
               {
                   PrintText("reportData fail: " + errMsg);
               }
            );
        }

        private string DictionaryToJson(Dictionary<string, string> dict)
        {
            var js = "{";
            foreach (var item in dict)
            {
                js += "\"" + item.Key + "\":\"" + item.Value + "\",";
            }
            js = js.Substring(0, (js.Length - 1)) + "}";
            return JsonMapper.ToObject(js).ToJson();
        }

        public override void TJCustomEvent(string eventId)
        {
            ReportData("custom", eventId);
        }

        public override void TJCustomEvent(string eventId, string json)
        {
            ReportData("custom", eventId, json);
            //深度事件上报
            if (mEventUtil != null)
            {
                mEventUtil.TrackEvent(eventId, json);
            }
        }

        public override void TJCustomEvent(string eventId, Dictionary<string, string> attributes)
        {
            var json = DictionaryToJson(attributes);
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

        public override void TjPayPurchase(string orderId, int payId, int price, string giftId, string giftType, string levelId, string tokenType, string userData, string payPush)
        {
            var payInfo = new JsonData
            {
                ["pay_id"] = payId,
                ["order_id"] = orderId,
                ["gift_id"] = giftId,
                ["gift_type"] = giftType,
                ["gift_price"] = price,
                ["level_id"] = levelId,
                ["token_type"] = tokenType,
                ["user_data"] = userData,
                ["charge_money"] = price,
                ["pay_push"] = payPush,
                ["order_timestamp"] = TimeUtils.GetCurrentTimeMs()
            };

            if(orderId.Length > 0)
            {
                JsonData local = null;
                string json = PlayerPrefs.GetString("TjPay", "");
                if (json.Length == 0 || json.Equals("{}"))
                {
                    local = new JsonData
                    {
                        [orderId] = payInfo
                    };
                }
                else
                {
                    local = JsonMapper.ToObject(json);
                    local[orderId] = payInfo;
                }
                PlayerPrefs.SetString("TjPay", local.ToJson());
            }

            payInfo.Remove("pay_id");
            payInfo.Remove("user_data");
            payInfo.Remove("charge_money");
            payInfo.Remove("order_timestamp");
            ReportData("custom", "pay_purchase", payInfo.ToJson());
        }

        public override void TjPayCharge(string orderId, int payStatus, int isReplenish)
        {
            string json = PlayerPrefs.GetString("TjPay", "");
            if (json.Length == 0) return;
            JsonData local = JsonMapper.ToObject(json);
            if(local.ContainsKey(orderId))
            {
                local[orderId]["payment_status"] = payStatus;
                local[orderId]["is_replenish"] = isReplenish;
                //删除多余上报参数
                var tmp = local[orderId];
                if (tmp.ContainsKey("pay_id")) tmp.Remove("pay_id");
                if (tmp.ContainsKey("user_data")) tmp.Remove("user_data");
                if (tmp.ContainsKey("pay_push")) tmp.Remove("pay_push");
                ReportData("custom", "pay_charge", tmp.ToJson());
                //转化事件支付上报
                if (payStatus == 1) ActivePay(orderId, local[orderId]["gift_price"].ToJson(), isReplenish);
                //失败或取消，本地删除订单
                if (payStatus != 1) local.Remove(orderId);
                PlayerPrefs.SetString("TjPay", local.ToJson());
            } else {
                PrintText("TjPayCharge 本地不存在该笔订单 orderId = " + orderId);
            }
        }

        public override void ChargeResult(string orderId)
        {
            string json = PlayerPrefs.GetString("TjPay", "");
            if (json.Length == 0) return;
            JsonData local = JsonMapper.ToObject(json);
            if (local.ContainsKey(orderId))
            {
                //删除多余上报参数
                if (local[orderId].ContainsKey("pay_id")) local[orderId].Remove("pay_id");
                if (local[orderId].ContainsKey("user_data")) local[orderId].Remove("user_data");
                if (local[orderId].ContainsKey("charge_money")) local[orderId].Remove("charge_money");
                if (local[orderId].ContainsKey("payment_status")) local[orderId].Remove("payment_status");
                if (local[orderId].ContainsKey("pay_push")) local[orderId].Remove("pay_push");
                ReportData("custom", "pay_on_account", local[orderId].ToJson());
                local.Remove(orderId);
            } else {
                PrintText("ChargeResult 本地不存在该笔订单 orderId = " + orderId);
                return;
            }

            //遍历本地保存的数据，删除超过2天的数据
            foreach (string key in local.Keys)
            {
                JsonData ele = local[key];
                long timestamp = TimeUtils.GetCurrentTimeMs();
                if ((timestamp - long.Parse(ele["order_timestamp"].ToString())) > 2 * 24 * 60 * 60 * 1000)
                {
                    local.Remove(key);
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


        private void ActivePay(string orderId, string payAmount, int isReplenish)
        {
            JsonData eventData = new JsonData
            {
                ["pay_amount"] = payAmount, //金额单位为分,
                ["is_replenish"] = isReplenish, //是否补单（1补单，0非补单）,
                ["order_id"] = orderId //订单号
            };
            TjManager.Instance.TjSendTrackingEvent("active_pay", eventData.ToJson());
        }
    }
}
#endif