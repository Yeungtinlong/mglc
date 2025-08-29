#if DY_MINI_GAME
using System;
using UnityEngine;
using StarkSDKSpace;
using System.Collections.Generic;
using StarkSDKSpace.UNBridgeLib.LitJson;
using Wb.Extend;

namespace Wb
{
    public class TjDy : TjBase
    {
        private const string Tag = "TJ";
        private static bool _isInit;

        public override void init()
        {
            if (_isInit) return;
            _isInit = true;
            Log.Debug(Tag, "深度事件上报对象初始化~");
            //创建深度事件上报对象
            //初始化深度事件配置
            EventUtil.Instance.Init();
            //初始化时不触发onShow，提前保存时间
            StarkSDK.API.PlayerPrefs.SetString("stay_time", TimeUtils.GetCurrentTimeMs().ToString());
            StarkSDK.API.PlayerPrefs.Save();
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
            if (!string.IsNullOrEmpty(data))
            {
                Log.Error(Tag, "事件上报 eventType: " + type + ", eventID: " + eventID + ", eventData: " + data);
            }
            else
            {
                Log.Error(Tag, "事件上报 eventType: " + type + ", eventID: " + eventID);
            }
            // 处理代币数据
            SaveTokenInfo(eventID, data);
            // 处理关卡数据
            SaveLevelInfo(type, eventID, data);

            if (eventID.StartsWith("timeTypeFinish_") || eventID.StartsWith("levelTypeFinish_"))
            {
                return;
            }
            
            var sData = new JsonData();
            if (ToolManager.Instance.IsJson(data))
            {
                var tmp = JsonMapper.ToObject(data);
                if (tmp.Keys.Count > 0)
                {
                    sData = tmp;
                }
            }
            else
            {
                Log.Error(Tag, "上报数据data不是标准的json字符串格式");
                sData["info"] = data;
            }
            sData["extraData"] = JsonMapper.ToObject(StarkSDK.API.PlayerPrefs.GetString("tjExtraData", "{}"));
            
            var systemInfo = CoreManager.Instance.GetSystemInfo();
            var eventData = new JsonData
            {
                ["type"] = type,
                ["eventid"] = eventID,
                ["openid"] = Data.openid,
                ["appid"] = Data.appid,
                ["pid"] = Data.appid,
                ["channel"] = StarkSDK.API.PlayerPrefs.GetString("dnsdkChannel"),
                ["data"] = sData.ToJson(),
                ["unionid"] = Data.unionid,
                ["version"] = CanIUse.GamePublishVersion ? StarkSDK.API.GamePublishVersion : "",
                ["platform"] = systemInfo.platform,
                ["provider"] = Data.provider,
                ["openCode"] = Data.opencode,
                ["usercode"] = Data.usercode,
                ["loginid"] = StarkSDK.API.PlayerPrefs.GetString("loginId"),
                ["ts_ms"] = TimeUtils.GetCurrentTimeMs(),
                ["dnsdkVersion"] = Data.dnsdkVersion,
                ["ip"] = StarkSDK.API.PlayerPrefs.GetString("local_Ip")
            };
            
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
                var isActive = StarkSDK.API.PlayerPrefs.GetString("ptActive", "");
                //launch为条件上报时
                if (!EventUtil.Instance.IsLaunchFirst())
                {
                    if (eventID.Equals("active_register") || eventID.Equals("next_day_open"))
                    {
                        // 有条件激活时active_register和next_day_open不做上报
                        Log.Error(Tag, "有条件激活时active_register和next_day_open不做上报!!!");
                        return;
                    }
                    
                    if (eventID.Equals("active_pay")) {
                        EventUtil.Instance.SetActiveFirst(true);
                        // 付费深度事件上报时，如果未激活，需要先上报active
                        TjSendTrackingEvent("active", "");
                        return;
                    }
                    
                    //未达成激活时，即便达成关键行为的条件也不上报
                    if (isActive.Length == 0 && EventUtil.Instance.IsActiveFirst() == false) {
                        if (eventID == "active") {
                            //保存触发active事件时的query数据，满足launch上报条件时进行上报
                            var activeQuery = StarkSDK.API.PlayerPrefs.GetString("active_query", "");
                            if (activeQuery.Length == 0 && query != null && query.Count > 0) {
                                StarkSDK.API.PlayerPrefs.SetString("active_query", ToolManager.Instance.DicToString(query));
                                StarkSDK.API.PlayerPrefs.Save();
                            }
                        }
                        Log.Error(Tag, "launch为条件上报, 须先达成launch条件触发active激活才可以上报其他tracking事件");
                        return;
                    }
                }
                
                if (isActive.Length > 0 && eventID.Equals("active")) {
                    Log.Error(Tag, eventID + " 事件已上报，直接返回~");
                    return;
                }

                var isRegister = StarkSDK.API.PlayerPrefs.GetString("ptRegister", "");
                if (isRegister.Length > 0 && eventID.Equals("active_register")) {
                    Log.Error(Tag, eventID + " 事件已上报，直接返回~");
                    return;
                }
                
                var isOpen = StarkSDK.API.PlayerPrefs.GetString("next_day_open", "");
                if (isOpen.Length > 0 && "next_day_open" == eventID && isActive.Length > 0) {
                    Log.Error(Tag, eventID + " 事件已上报");
                    return;
                }

                switch (eventID)
                {
                    case "active_register":
                        StarkSDK.API.PlayerPrefs.SetString("ptRegister", "true");
                        StarkSDK.API.PlayerPrefs.Save();
                        break;
                    case "next_day_open" when isActive.Length > 0:
                        StarkSDK.API.PlayerPrefs.SetString("next_day_open", "true");
                        StarkSDK.API.PlayerPrefs.Save();
                        break;
                    case "launch":
                    {
                        var isReported = StarkSDK.API.PlayerPrefs.GetString("launchIsReported", "false");
                        //有条件并且已上报直接返回不上报
                        if (isReported == "true" && EventUtil.Instance.IsLaunchFirst() == false) return;
                        StarkSDK.API.PlayerPrefs.SetString("launchIsReported", "true");
                        var day = EventUtil.Instance.GetDateStr();
                        StarkSDK.API.PlayerPrefs.SetString("launchIsReported_Day", day);
                        StarkSDK.API.PlayerPrefs.Save();
                        break;
                    }
                    case "active":
                    {
                        //保存触发active事件时的query数据，满足launch上报条件时进行上报
                        var activeQuery = StarkSDK.API.PlayerPrefs.GetString("active_query");
                        if (activeQuery.Length == 0 && query != null && query.Count > 0) {
                            StarkSDK.API.PlayerPrefs.SetString("active_query", ToolManager.Instance.DicToString(query));
                            StarkSDK.API.PlayerPrefs.Save();
                        }
                    
                        if (EventUtil.Instance.IsLaunchFirst() == false && EventUtil.Instance.IsActiveFirst() == false) {
                            //未满足launch上报条件，不上报active事件
                            return;
                        }
                        StarkSDK.API.PlayerPrefs.SetString("ptActive", "true");
                        StarkSDK.API.PlayerPrefs.SetString("active_time", EventUtil.Instance.GetDateStr());
                        StarkSDK.API.PlayerPrefs.Save();

                        if (activeQuery.Length > 0)
                        {
                            query = ToolManager.Instance.StringToDic(activeQuery);
                        }
                    
                        if (query != null && query.Count > 0)
                        {
                            if (query.ContainsKey("clue_token"))
                            {
                                StarkSDK.API.PlayerPrefs.SetString("dnsdkChannel", "tt");
                                StarkSDK.API.PlayerPrefs.SetString("ptClueToken", query["clue_token"]);
                                StarkSDK.API.PlayerPrefs.Save();
                            }
                            if (query.ContainsKey("ad_id"))
                            {
                                StarkSDK.API.PlayerPrefs.SetString("ptAdId", query["ad_id"]);
                                StarkSDK.API.PlayerPrefs.Save();
                            }
                            if (query.ContainsKey("creative_id"))
                            {
                                StarkSDK.API.PlayerPrefs.SetString("ptCreativeId", query["creative_id"]);
                                StarkSDK.API.PlayerPrefs.Save();
                            }
                            //wx
                            if (query.ContainsKey("gdt_vid"))
                            {
                                StarkSDK.API.PlayerPrefs.SetString("dnsdkChannel", "gdt");
                                StarkSDK.API.PlayerPrefs.SetString("ptGdtVid", query["gdt_vid"]);
                                StarkSDK.API.PlayerPrefs.Save();
                            }
                            if (query.ContainsKey("weixinadinfo"))
                            {
                                StarkSDK.API.PlayerPrefs.SetString("ptWeiXinAdInfo", query["weixinadinfo"]);
                                //将数据中.指前的数据作为ad_id使用
                                var ad_idL = query["weixinadinfo"].Split(new char[] { '.' });
                                if (ad_idL.Length > 0)
                                {
                                    StarkSDK.API.PlayerPrefs.SetString("ptAdId", ad_idL[0]);
                                    StarkSDK.API.PlayerPrefs.Save();
                                }
                                StarkSDK.API.PlayerPrefs.SetString("dnsdkChannel", "gdt");
                                StarkSDK.API.PlayerPrefs.Save();
                            }
                            if (query.ContainsKey("ad"))
                            {
                                StarkSDK.API.PlayerPrefs.SetString("ptAd", query["ad"]);
                                StarkSDK.API.PlayerPrefs.Save();
                            }
                            if (query.ContainsKey("createid"))
                            {
                                StarkSDK.API.PlayerPrefs.SetString("ptCreateId", query["createid"]);
                                StarkSDK.API.PlayerPrefs.Save();
                            }
                            //快手
                            if (query.ContainsKey("callback"))
                            {
                                StarkSDK.API.PlayerPrefs.SetString("dnsdkChannel", "ks");
                                StarkSDK.API.PlayerPrefs.SetString("callback", query["callback"]);
                                StarkSDK.API.PlayerPrefs.Save();
                            }
                            if (query.ContainsKey("ksCampaignId"))
                            {
                                StarkSDK.API.PlayerPrefs.SetString("ksCampaignId", query["ksCampaignId"]);
                                StarkSDK.API.PlayerPrefs.Save();
                            }
                            if (query.ContainsKey("ksUnitId"))
                            {
                                StarkSDK.API.PlayerPrefs.SetString("ksUnitId", query["ksUnitId"]);
                                StarkSDK.API.PlayerPrefs.Save();
                            }
                            if (query.ContainsKey("ksCreativeId"))
                            {
                                StarkSDK.API.PlayerPrefs.SetString("ksCreativeId", query["ksCreativeId"]);
                                StarkSDK.API.PlayerPrefs.Save();
                            }
                            if (query.ContainsKey("ksChannel"))
                            {
                                StarkSDK.API.PlayerPrefs.SetString("ksChannel", query["ksChannel"]);
                                StarkSDK.API.PlayerPrefs.Save();
                            }
                            //B站
                            if (query.ContainsKey("trackid"))
                            {
                                StarkSDK.API.PlayerPrefs.SetString("dnsdkChannel", "bili");
                                StarkSDK.API.PlayerPrefs.SetString("trackId", query["trackid"]);
                                StarkSDK.API.PlayerPrefs.Save();
                            }
                            if (query.ContainsKey("accountid"))
                            {
                                StarkSDK.API.PlayerPrefs.SetString("accountid", query["accountid"]);
                                StarkSDK.API.PlayerPrefs.Save();
                            }
                            if (query.ContainsKey("campaignid"))
                            {
                                StarkSDK.API.PlayerPrefs.SetString("campaignid", query["campaignid"]);
                                StarkSDK.API.PlayerPrefs.Save();
                            }
                            if (query.ContainsKey("creativeid"))
                            {
                                StarkSDK.API.PlayerPrefs.SetString("creativeid", query["creativeid"]);
                                StarkSDK.API.PlayerPrefs.Save();
                            }
                            // Log.Debug(Tag, "保存query数据，tracking事件上报");
                            // 保存query数据，tracking事件上报
                            var json = DictionaryToJson(query);
                            StarkSDK.API.PlayerPrefs.SetString("dnsdkQuery", ToolManager.Instance.DicToString(query));
                            StarkSDK.API.PlayerPrefs.Save();
                            eventData["query"] = JsonMapper.ToObject(json);
                    
                            // 如果有channel值，则使用该值以该值为准
                            if (query.ContainsKey("channel"))
                            {
                                StarkSDK.API.PlayerPrefs.SetString("dnsdkChannel", query["channel"]);
                                StarkSDK.API.PlayerPrefs.Save();
                                // 从launchOption.Query参数中获取pid值
                                eventData["channel"] = query["channel"]; 
                            }
                        }

                        break;
                    }
                }

                //tt
                var clue_token = StarkSDK.API.PlayerPrefs.GetString("ptClueToken", "");
                if (!string.IsNullOrWhiteSpace(clue_token))
                {
                    eventData["clue_token"] = clue_token;
                    eventData["channel"] = "tt";
                }
                var ad_id = StarkSDK.API.PlayerPrefs.GetString("ptAdId", "");
                if (!string.IsNullOrWhiteSpace(ad_id))
                {
                    eventData["ad_id"] = ad_id;
                }
                var creative_id = StarkSDK.API.PlayerPrefs.GetString("ptCreativeId", "");
                if (!string.IsNullOrWhiteSpace(creative_id))
                {
                    eventData["creative_id"] = creative_id;
                }
                //wx
                var gdt_vid = StarkSDK.API.PlayerPrefs.GetString("ptGdtVid", "");
                if (!string.IsNullOrEmpty(gdt_vid))
                {
                    eventData["gdt_vid"] = gdt_vid;
                    eventData["channel"] = "gdt";
                }
                var weixinadinfo = StarkSDK.API.PlayerPrefs.GetString("ptWeiXinAdInfo", "");
                if (!string.IsNullOrEmpty(weixinadinfo))
                {
                    eventData["weixinadinfo"] = weixinadinfo;
                    eventData["channel"] = "gdt";
                }
                var ad = StarkSDK.API.PlayerPrefs.GetString("ptAd", "");
                if (!string.IsNullOrEmpty(ad))
                {
                    eventData["ad"] = ad;
                }
                var createid = StarkSDK.API.PlayerPrefs.GetString("ptCreateId", "");
                if (!string.IsNullOrEmpty(createid))
                {
                    eventData["createid"] = createid;
                }
                //快手
                var callback = StarkSDK.API.PlayerPrefs.GetString("callback", "");
                if (!string.IsNullOrEmpty(callback))
                {
                    eventData["callback"] = callback;
                    eventData["channel"] = "ks";
                }
                var ksCampaignId = StarkSDK.API.PlayerPrefs.GetString("ksCampaignId", "");
                if (!string.IsNullOrEmpty(ksCampaignId))
                {
                    eventData["ksCampaignId"] = ksCampaignId;
                }
                var ksUnitId = StarkSDK.API.PlayerPrefs.GetString("ksUnitId", "");
                if (!string.IsNullOrEmpty(ksUnitId))
                {
                    eventData["ksUnitId"] = ksUnitId;
                }
                var ksCreativeId = StarkSDK.API.PlayerPrefs.GetString("ksCreativeId", "");
                if (!string.IsNullOrEmpty(ksCreativeId))
                {
                    eventData["ksCreativeId"] = ksCreativeId;
                }
                var ksChannel = StarkSDK.API.PlayerPrefs.GetString("ksChannel", "");
                if (!string.IsNullOrEmpty(ksChannel))
                {
                    eventData["ksChannel"] = ksChannel;
                }
                //B站
                var trackId = StarkSDK.API.PlayerPrefs.GetString("trackId", "");
                if (!string.IsNullOrEmpty(trackId))
                {
                    eventData["trackid"] = trackId;
                    eventData["channel"] = "bili";
                }
                var accountId = StarkSDK.API.PlayerPrefs.GetString("accountid", "");
                if (!string.IsNullOrEmpty(accountId))
                {
                    eventData["accountid"] = accountId;
                }
                var campaignid = StarkSDK.API.PlayerPrefs.GetString("campaignid", "");
                if (!string.IsNullOrEmpty(campaignid))
                {
                    eventData["campaignid"] = campaignid;
                }
                var creativeid = StarkSDK.API.PlayerPrefs.GetString("creativeid", "");
                if (!string.IsNullOrEmpty(creativeid))
                {
                    eventData["creativeid"] = creativeid;
                }

                //保存query数据，tracking事件上报
                var dnsdkQuery = StarkSDK.API.PlayerPrefs.GetString("dnsdkQuery", "");
                if (!string.IsNullOrEmpty(dnsdkQuery))
                {
                    var tmp = ToolManager.Instance.StringToDic(dnsdkQuery);
                    eventData["query"] = JsonMapper.ToObject(DictionaryToJson(tmp));
                }

                //根据本地配置获取渠道
                var channel = StarkSDK.API.PlayerPrefs.GetString("dnsdkChannel", "");
                if (!string.IsNullOrEmpty(channel))
                {
                    eventData["channel"] = channel;
                }
            } else {
                //tt
                if (query != null && query.ContainsKey("clue_token"))
                {
                    StarkSDK.API.PlayerPrefs.SetString("customChannel", "tt");
                    StarkSDK.API.PlayerPrefs.Save();
                    eventData["channel"] = "tt";
                }
                //wx
                if (query != null && query.ContainsKey("gdt_vid"))
                {
                    StarkSDK.API.PlayerPrefs.SetString("customChannel", "gdt");
                    StarkSDK.API.PlayerPrefs.Save();
                    eventData["channel"] = "gdt";
                }
                if (query != null && query.ContainsKey("weixinadinfo"))
                {
                    StarkSDK.API.PlayerPrefs.SetString("customChannel", "gdt");
                    StarkSDK.API.PlayerPrefs.Save();
                    eventData["channel"] = "gdt";
                }
                //快手
                if (query != null && query.ContainsKey("callback"))
                {
                    StarkSDK.API.PlayerPrefs.SetString("customChannel", "ks");
                    StarkSDK.API.PlayerPrefs.Save();
                    eventData["channel"] = "ks";
                }
                //B站
                if (query != null && query.ContainsKey("trackid"))
                {
                    StarkSDK.API.PlayerPrefs.SetString("customChannel", "bili");
                    StarkSDK.API.PlayerPrefs.Save();
                    eventData["channel"] = "bili";
                }
                //路径有channel，以路径为准
                if (query != null && query.ContainsKey("channel") && query["channel"].Length > 0)
                {
                    eventData["channel"] = query["channel"];
                    StarkSDK.API.PlayerPrefs.SetString("customChannel", query["channel"]);
                    StarkSDK.API.PlayerPrefs.Save();
                }

                if (query != null && query.Count > 0)
                {
                    // Log.Debug(Tag, "保存query数据，tracking事件上报 query != null");
                    eventData["query"] = JsonMapper.ToObject(DictionaryToJson(query));
                }
            }

            switch (eventID)
            {
                // login事件添加设备信息
                case "login":
                {
                    var jsonData = JsonMapper.ToObject(JsonUtility.ToJson(systemInfo));
                    jsonData["os"] = systemInfo.platform ?? "";
                    jsonData["osui"] = systemInfo.system ?? "";
                    eventData["deviceInfo"] = jsonData;
                    switch (Application.internetReachability)
                    {
                        case NetworkReachability.NotReachable:
                            eventData["wifi"] = "none";
                            break;
                        case NetworkReachability.ReachableViaCarrierDataNetwork:
                            eventData["wifi"] = "mobile";
                            break;
                        case NetworkReachability.ReachableViaLocalAreaNetwork:
                            eventData["wifi"] = "wifi";
                            break;
                    }

                    break;
                }
                case "active_pay":
                    Log.Error(Tag, "active_pay不再由sdk上报，查询后端active_pay_server事件");
                    return;
            }

            ToolManager.Instance.HttpRequest(MiniDY.Url.Tj, eventData.ToJson(),
               response =>
               {
                   Log.Debug(Tag, "上报成功 success: " + response);
               },
               errMsg =>
               {
                   Log.Debug(Tag, "上报失败 fail: " + errMsg);
               }
            );
            
            ToolManager.Instance.HttpRequest(MiniDY.Url.Tj2, eventData.ToJson(),
                response =>
                {
                    Log.Debug(Tag, "新地址上报成功 success: " + response);
                },
                errMsg =>
                {
                    Log.Debug(Tag, "新地址上报失败 fail: " + errMsg);
                }
            );
        }

        private string DictionaryToJson(Dictionary<string, string> dict)
        {
            if (dict.Count == 0)
            {
                return "{}";
            }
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
            //深度事件上报
            EventUtil.Instance.Event(eventId, "");
        }

        public override void TJCustomEvent(string eventId, string json)
        {
            ReportData("custom", eventId, json);
            //深度事件上报
            EventUtil.Instance.Event(eventId, json);
        }

        public override void TJCustomEvent(string eventId, Dictionary<string, string> attributes)
        {
            var json = DictionaryToJson(attributes);
            ReportData("custom", eventId, json);
            //深度事件上报
            EventUtil.Instance.Event(eventId, json);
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
                string json = StarkSDK.API.PlayerPrefs.GetString("TjPay", "");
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
                StarkSDK.API.PlayerPrefs.SetString("TjPay", local.ToJson());
                StarkSDK.API.PlayerPrefs.Save();
            }

            payInfo.Remove("pay_id");
            payInfo.Remove("user_data");
            payInfo.Remove("charge_money");
            payInfo.Remove("order_timestamp");
            ReportData("custom", "pay_purchase", payInfo.ToJson());
        }

        public override void TjPayCharge(string orderId, int payStatus, int isReplenish)
        {
            string json = StarkSDK.API.PlayerPrefs.GetString("TjPay", "");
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
                StarkSDK.API.PlayerPrefs.SetString("TjPay", local.ToJson());
                StarkSDK.API.PlayerPrefs.Save();
            } else {
                Log.Error(Tag, "TjPayCharge 本地不存在该笔订单 orderId = " + orderId);
            }
        }

        /// <summary>
        /// 充值到账上报 pay_on_account
        /// </summary>
        /// <param name="orderId">订单id</param>
        public override void ChargeResult(string orderId)
        {
            //延时2s消耗订单
            Log.Error(Tag, "ChargeResult pay_on_account 延时2s消耗订单 orderId = " + orderId);
            var tarTag = "" + TimeUtils.GetCurrentTimeMs();
            TimerTask.AddTask(2, (rTimes) =>
                {
                    PayManager.Instance.TtConsumeOrder(orderId, tarTag);
                },
            tarTag);
            string json = StarkSDK.API.PlayerPrefs.GetString("TjPay", "");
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
                Log.Error(Tag, "ChargeResult 本地不存在该笔订单 orderId = " + orderId);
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
            StarkSDK.API.PlayerPrefs.SetString("TjPay", local.ToJson());
            StarkSDK.API.PlayerPrefs.Save();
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

        public override void OnHide()
        {
            ReportStayTime();
        }
        
        public override void OnShow()
        {
            StarkSDK.API.PlayerPrefs.SetString("stay_time", TimeUtils.GetCurrentTimeMs().ToString());
            Log.Error(Tag,  "stay_time 监听生命周期 OnShow local_time:" + TimeUtils.GetCurrentTimeMs());
            StarkSDK.API.PlayerPrefs.Save();
        }

        /// <summary>
        /// level事件统计信息
        /// </summary>
        /// <param name="type"></param>
        /// <param name="eventID"></param>
        /// <param name="param"></param>
        private void SaveLevelInfo(string type, string eventID, string param)
        {
            if (type != "level") return;
            if (ToolManager.Instance.IsJson(param))
            {
                var data = JsonMapper.ToObject(param);
                EventUtil.Instance.CheckLevelReport(eventID, data);
            }
        }

        /// <summary>
        /// stay_time 事件上报
        /// </summary>
        private void ReportStayTime()
        {
            var localTime = long.Parse(StarkSDK.API.PlayerPrefs.GetString("stay_time", "0"));
            var subTime = TimeUtils.GetCurrentTimeMs() - localTime;
            Log.Error(Tag, "stay_time 监听生命周期 onHide local_time:" + localTime + ", current_time:" + TimeUtils.GetCurrentTimeMs() + ", sub_time:" + subTime);
            var data = new JsonData
            {
                ["time"] = subTime.ToString(),
                ["level_id"] = StarkSDK.API.PlayerPrefs.GetString("level_id", "0"),
                ["token_coin"] = StarkSDK.API.PlayerPrefs.GetString("token_coin", "0"),
                ["token_diamond"] = StarkSDK.API.PlayerPrefs.GetString("token_diamond", "0"),
                ["token_power"] = StarkSDK.API.PlayerPrefs.GetString("token_power", "0"),
                ["activities"] = StarkSDK.API.PlayerPrefs.GetString("activities", "{}"),
                ["artifact"] = StarkSDK.API.PlayerPrefs.GetString("artifact", "{}")
            };
            TJCustomEvent("stay_time", data.ToJson());
        }

        public override void SetTjParameter(string json)
        {
            var jsonData = JsonMapper.ToObject(json);
            if (jsonData.ContainsKey("level_id"))
            {
                StarkSDK.API.PlayerPrefs.SetString("level_id", jsonData["level_id"].ToString());
            }
            if (jsonData.ContainsKey("activities"))
            {
                var activities = StarkSDK.API.PlayerPrefs.GetString("activities", "{}");
                var localData = JsonMapper.ToObject(activities);
                localData = ToolManager.Instance.MergeJsonData(localData, jsonData);
                StarkSDK.API.PlayerPrefs.SetString("activities", localData.ToJson());
            }
            StarkSDK.API.PlayerPrefs.Save();
        }

        public override void SetTjArtifact(string json)
        {
            var jsonData = JsonMapper.ToObject(json);
            var artifact = StarkSDK.API.PlayerPrefs.GetString("artifact", "{}");
            var localData = JsonMapper.ToObject(artifact);
            localData = ToolManager.Instance.MergeJsonData(localData, jsonData);
            StarkSDK.API.PlayerPrefs.SetString("artifact", localData.ToJson());
            StarkSDK.API.PlayerPrefs.Save();
        }

        public override void SetCommonParameter(string json)
        {
            var jsonData = JsonMapper.ToObject(json);
            var commonParameter = StarkSDK.API.PlayerPrefs.GetString("tjExtraData", "{}");
            var localData = JsonMapper.ToObject(commonParameter);
            localData = ToolManager.Instance.MergeJsonData(localData, jsonData);
            StarkSDK.API.PlayerPrefs.SetString("tjExtraData", localData.ToJson());
            StarkSDK.API.PlayerPrefs.Save();
        }
        
        // level事件统计信息
        private void SaveTokenInfo(string eventID, string json) 
        {
            if (!eventID.Equals("pay_token_change")) return;
            var jsonData = JsonMapper.ToObject(json);
            if (jsonData.ContainsKey("token_type") && jsonData.ContainsKey("after_token")) {
                if (jsonData["token_type"].Equals("1")) {
                    StarkSDK.API.PlayerPrefs.SetString("token_coin", jsonData["after_token"].ToString());
                }
                if (jsonData["token_type"].Equals("2")) {
                    StarkSDK.API.PlayerPrefs.SetString("token_diamond", jsonData["after_token"].ToString());
                }
                if (jsonData["token_type"].Equals("3")) {
                    StarkSDK.API.PlayerPrefs.SetString("token_power", jsonData["after_token"].ToString());
                }
            }
        }
    }
}
#endif