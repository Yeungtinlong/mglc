#if DY_MINI_GAME
using System;
using UnityEngine;
using StarkSDKSpace;
using System.Collections.Generic;
using System.Reflection;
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
            //初始化时不触发onShow，提前保存时间
            Wb.Extend.WbPlayerPrefs.SetString("stay_time", TimeUtils.GetCurrentTimeMs().ToString());
            Wb.Extend.WbPlayerPrefs.Save();
        }

        public override void LoginPost()
        {
            var type = "custom";
            var eventID = "login";
            var data = new Wb.LitJson.JsonData
            {
                ["scene"] = "",
                ["label"] = ""
            };
            if (StarkSDK.s_ContainerEnv != null)
            {
                var launchOption = StarkSDK.s_ContainerEnv.GetLaunchOptionsSync();
                if (launchOption != null)
                {
                    if (Wb.Data.mQuery != null && Data.mQuery.Count > 0)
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
        
        private string CreateLsn()
        {
            string dt = DateTime.Now.ToString();
            StarkSystemInfo res = CoreManager.Instance.GetSystemInfo();
            string strMd = "" + TimeUtils.GetCurrentTimeMs() + UnityEngine.Random.Range(0, 100) + UnityEngine.Random.Range(0, 100) + UnityEngine.Random.Range(0, 100);
            if (res != null)
            {
                string appendStr = "";
                Type t = res.GetType();
                PropertyInfo[] PropertyList = t.GetProperties();
                foreach (PropertyInfo item in PropertyList)
                {
                    string name = item.Name;
                    object value = item.GetValue(res, null);
                    appendStr += value;
                }
                Log.Debug(Tag, appendStr);
                strMd = appendStr + strMd;
            }
            string lsn = ToolManager.Instance.Md5(strMd);
            Log.Debug(Tag, "createLsn : " + lsn.ToLower());
            return lsn.ToLower();
        }

        private void ReportData(string type, string eventID, string data = "")
        {
            if (string.IsNullOrEmpty(Data.appid))
            {
                 Log.Error("Error", "=============== 事件上报需调用sdk初始化后上报，调用时机过早会导致数据异常 ===============");
            }
            if (!string.IsNullOrEmpty(data))
            {
                Log.Debug(Tag, "======= 上报 ======= eventType:" + type + ", eventID:" + eventID + ", eventData:" + data);
            }
            else
            {
                Log.Debug(Tag, "======= 上报 ======= eventType:" + type + ", eventID:" + eventID);
            }
            // 处理代币数据
            SaveTokenInfo(eventID, data);
            // 处理关卡数据
            SaveLevelInfo(type, eventID, data);

            if (eventID.StartsWith("timeTypeFinish_") || eventID.StartsWith("levelTypeFinish_"))
            {
                return;
            }
            
            var sData = new Wb.LitJson.JsonData();
            if (ToolManager.Instance.IsJson(data))
            {
                var tmp = Wb.LitJson.JsonMapper.ToObject(data);
                if (tmp.Keys.Count > 0)
                {
                    sData = tmp;
                }
            }
            else
            {
                Log.Debug(Tag, "上报数据data不是标准的json字符串格式");
                sData["info"] = data;
            }
            sData["extraData"] = Wb.LitJson.JsonMapper.ToObject(Wb.Extend.WbPlayerPrefs.GetString("tjExtraData", "{}"));
            
            var systemInfo = CoreManager.Instance.GetSystemInfo();
            var openid = Wb.Extend.WbPlayerPrefs.GetString("dnsdkOpenid", "");
            if (openid != null && openid.Length == 0)
            {
                if (Data.openid != null && Data.openid.Length == 0)
                {
                    openid = Wb.Extend.WbPlayerPrefs.GetString("dnsdk_lsn", "");
                    if (openid.Length == 0)
                    {
                        openid = CreateLsn();
                        Wb.Extend.WbPlayerPrefs.SetString("dnsdk_lsn", openid);
                    }
                }
                else
                {
                    openid = Data.openid;
                }
            }
            sData["lsn"] = Wb.Extend.WbPlayerPrefs.GetString("dnsdk_lsn", "");
            var eventData = new Wb.LitJson.JsonData
            {
                ["type"] = type,
                ["eventid"] = eventID,
                ["openid"] = openid,
                ["appid"] = Data.appid,
                ["pid"] = Data.appid,
                ["channel"] = Wb.Extend.WbPlayerPrefs.GetString("dnsdkChannel"),
                ["data"] = sData.ToJson(),
                ["unionid"] = Data.unionid,
                ["version"] = CoreManager.Instance.GetVerName(),
                ["platform"] = systemInfo.platform,
                ["provider"] = Data.provider,
                ["openCode"] = Data.opencode,
                ["usercode"] = Data.usercode,
                ["loginid"] = Wb.Extend.WbPlayerPrefs.GetString("loginId"),
                ["ts_ms"] = Wb.ToolManager.Instance.GetCurrentTimeMs(),
                ["dnsdkVersion"] = Data.dnsdkVersion,
                ["ip"] = Wb.Extend.WbPlayerPrefs.GetString("local_Ip")
            };
            
            // 从launchOption.Query参数中获取数据
            var query = new Dictionary <string, string>();
            if (StarkSDK.s_ContainerEnv != null)
            {
                var launchOption = StarkSDK.s_ContainerEnv.GetLaunchOptionsSync();
                if (Data.mQuery != null && Data.mQuery.Count > 0)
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
                if (string.IsNullOrEmpty(Data.openid))
                {
                    Log.Error("Error", "=============== sdk还未初始化完成，调用时机过早会导致数据异常 ===============");
                } 

                var isActive = Wb.Extend.WbPlayerPrefs.GetString("ptActive", "");
                //launch为条件上报时
                if (!EventUtil.Instance.IsLaunchFirst())
                {
                    if (eventID.Equals("active_register") || eventID.Equals("next_day_open"))
                    {
                        // 有条件激活时active_register和next_day_open不做上报
                        Log.Debug(Tag, "有条件激活时active_register和next_day_open不做上报!!!");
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
                        if (eventID != "active") return;
                        Log.Debug(Tag, "保存触发active事件时的query数据，满足launch上报条件时进行上报");
                        //保存触发active事件时的query数据，满足launch上报条件时进行上报
                        var activeQuery = Wb.Extend.WbPlayerPrefs.GetString("active_query", "");
                        if (activeQuery.Length < 10 && query != null && query.Count > 0) {
                            Wb.Extend.WbPlayerPrefs.SetString("active_query", ToolManager.Instance.DicToString(query));
                            Wb.Extend.WbPlayerPrefs.Save();
                        }
                        MiniDY.Common.isActiveTrigger = true;
                        return;
                    }
                }
                
                if (isActive.Length > 0 && eventID.Equals("active")) {
                    Log.Debug(Tag, eventID + " 事件已上报，直接返回~");
                    return;
                }

                var isRegister = Wb.Extend.WbPlayerPrefs.GetString("ptRegister", "");
                if (isRegister.Length > 0 && eventID.Equals("active_register")) {
                    Log.Debug(Tag, eventID + " 事件已上报，直接返回~");
                    return;
                }
                
                var isOpen = Wb.Extend.WbPlayerPrefs.GetString("next_day_open", "");
                if (isOpen.Length > 0 && "next_day_open" == eventID && isActive.Length > 0) {
                    Log.Debug(Tag, eventID + " 事件已上报");
                    return;
                }

                switch (eventID)
                {
                    case "active_register":
                        Wb.Extend.WbPlayerPrefs.SetString("ptRegister", "true");
                        Wb.Extend.WbPlayerPrefs.Save();
                        break;
                    case "next_day_open" when isActive.Length > 0:
                        Wb.Extend.WbPlayerPrefs.SetString("next_day_open", "true");
                        Wb.Extend.WbPlayerPrefs.Save();
                        break;
                    case "launch":
                    {
                        var isReported = Wb.Extend.WbPlayerPrefs.GetString("launchIsReported", "false");
                        //有条件并且已上报直接返回不上报
                        if (isReported == "true" && EventUtil.Instance.IsLaunchFirst() == false) return;
                        Wb.Extend.WbPlayerPrefs.SetString("launchIsReported", "true");
                        var day = EventUtil.Instance.GetDateStr();
                        Wb.Extend.WbPlayerPrefs.SetString("launchIsReported_Day", day);
                        Wb.Extend.WbPlayerPrefs.Save();
                        break;
                    }
                    case "active":
                    {
                        //保存触发active事件时的query数据，满足launch上报条件时进行上报
                        var activeQuery = Wb.Extend.WbPlayerPrefs.GetString("active_query");
                        if (activeQuery.Length < 10 && query != null && query.Count > 0) {
                            Wb.Extend.WbPlayerPrefs.SetString("active_query", ToolManager.Instance.DicToString(query));
                            Wb.Extend.WbPlayerPrefs.Save();
                        }
                    
                        if (EventUtil.Instance.IsLaunchFirst() == false && EventUtil.Instance.IsActiveFirst() == false) {
                            //未满足launch上报条件，不上报active事件
                            return;
                        }
                        Wb.Extend.WbPlayerPrefs.SetString("ptActive", "true");
                        Wb.Extend.WbPlayerPrefs.SetString("active_time", EventUtil.Instance.GetDateStr());
                        Wb.Extend.WbPlayerPrefs.Save();

                        if (activeQuery.Length > 0)
                        {
                            query = ToolManager.Instance.StringToDic(activeQuery);
                        }
                    
                        if (query != null && query.Count > 0)
                        {
                            if (query.ContainsKey("clue_token"))
                            {
                                Wb.Extend.WbPlayerPrefs.SetString("dnsdkChannel", "tt");
                                Wb.Extend.WbPlayerPrefs.SetString("ptClueToken", query["clue_token"]);
                                Wb.Extend.WbPlayerPrefs.Save();
                            }
                            if (query.ContainsKey("ad_id"))
                            {
                                Wb.Extend.WbPlayerPrefs.SetString("ptAdId", query["ad_id"]);
                                Wb.Extend.WbPlayerPrefs.Save();
                            }
                            if (query.ContainsKey("creative_id"))
                            {
                                Wb.Extend.WbPlayerPrefs.SetString("ptCreativeId", query["creative_id"]);
                                Wb.Extend.WbPlayerPrefs.Save();
                            }
                            //wx
                            if (query.ContainsKey("gdt_vid"))
                            {
                                Wb.Extend.WbPlayerPrefs.SetString("dnsdkChannel", "gdt");
                                Wb.Extend.WbPlayerPrefs.SetString("ptGdtVid", query["gdt_vid"]);
                                Wb.Extend.WbPlayerPrefs.Save();
                            }
                            if (query.ContainsKey("weixinadinfo"))
                            {
                                Wb.Extend.WbPlayerPrefs.SetString("ptWeiXinAdInfo", query["weixinadinfo"]);
                                //将数据中.指前的数据作为ad_id使用
                                var ad_idL = query["weixinadinfo"].Split(new char[] { '.' });
                                if (ad_idL.Length > 0)
                                {
                                    Wb.Extend.WbPlayerPrefs.SetString("ptAdId", ad_idL[0]);
                                    Wb.Extend.WbPlayerPrefs.Save();
                                }
                                Wb.Extend.WbPlayerPrefs.SetString("dnsdkChannel", "gdt");
                                Wb.Extend.WbPlayerPrefs.Save();
                            }
                            if (query.ContainsKey("ad"))
                            {
                                Wb.Extend.WbPlayerPrefs.SetString("ptAd", query["ad"]);
                                Wb.Extend.WbPlayerPrefs.Save();
                            }
                            if (query.ContainsKey("createid"))
                            {
                                Wb.Extend.WbPlayerPrefs.SetString("ptCreateId", query["createid"]);
                                Wb.Extend.WbPlayerPrefs.Save();
                            }
                            //快手
                            if (query.ContainsKey("callback"))
                            {
                                Wb.Extend.WbPlayerPrefs.SetString("dnsdkChannel", "ks");
                                Wb.Extend.WbPlayerPrefs.SetString("callback", query["callback"]);
                                Wb.Extend.WbPlayerPrefs.Save();
                            }
                            if (query.ContainsKey("ksCampaignId"))
                            {
                                Wb.Extend.WbPlayerPrefs.SetString("ksCampaignId", query["ksCampaignId"]);
                                Wb.Extend.WbPlayerPrefs.Save();
                            }
                            if (query.ContainsKey("ksUnitId"))
                            {
                                Wb.Extend.WbPlayerPrefs.SetString("ksUnitId", query["ksUnitId"]);
                                Wb.Extend.WbPlayerPrefs.Save();
                            }
                            if (query.ContainsKey("ksCreativeId"))
                            {
                                Wb.Extend.WbPlayerPrefs.SetString("ksCreativeId", query["ksCreativeId"]);
                                Wb.Extend.WbPlayerPrefs.Save();
                            }
                            if (query.ContainsKey("ksChannel"))
                            {
                                Wb.Extend.WbPlayerPrefs.SetString("ksChannel", query["ksChannel"]);
                                Wb.Extend.WbPlayerPrefs.Save();
                            }
                            //B站
                            if (query.ContainsKey("trackid"))
                            {
                                Wb.Extend.WbPlayerPrefs.SetString("dnsdkChannel", "bili");
                                Wb.Extend.WbPlayerPrefs.SetString("trackId", query["trackid"]);
                                Wb.Extend.WbPlayerPrefs.Save();
                            }
                            if (query.ContainsKey("accountid"))
                            {
                                Wb.Extend.WbPlayerPrefs.SetString("accountid", query["accountid"]);
                                Wb.Extend.WbPlayerPrefs.Save();
                            }
                            if (query.ContainsKey("campaignid"))
                            {
                                Wb.Extend.WbPlayerPrefs.SetString("campaignid", query["campaignid"]);
                                Wb.Extend.WbPlayerPrefs.Save();
                            }
                            if (query.ContainsKey("creativeid"))
                            {
                                Wb.Extend.WbPlayerPrefs.SetString("creativeid", query["creativeid"]);
                                Wb.Extend.WbPlayerPrefs.Save();
                            }
                            // Log.Debug(Tag, "保存query数据，tracking事件上报");
                            // 保存query数据，tracking事件上报
                            var json = ToolManager.Instance.DictionaryToJson(query);
                            Wb.Extend.WbPlayerPrefs.SetString("dnsdkQuery", ToolManager.Instance.DicToString(query));
                            Wb.Extend.WbPlayerPrefs.Save();
                            eventData["query"] = Wb.LitJson.JsonMapper.ToObject(json);
                    
                            // 如果有channel值，则使用该值以该值为准
                            if (query.ContainsKey("channel"))
                            {
                                Wb.Extend.WbPlayerPrefs.SetString("dnsdkChannel", query["channel"]);
                                Wb.Extend.WbPlayerPrefs.Save();
                                // 从launchOption.Query参数中获取pid值
                                eventData["channel"] = query["channel"]; 
                            }
                        }
                        break;
                    }
                }

                //tt
                var clue_token = Wb.Extend.WbPlayerPrefs.GetString("ptClueToken", "");
                if (!string.IsNullOrWhiteSpace(clue_token))
                {
                    eventData["clue_token"] = clue_token;
                    eventData["channel"] = "tt";
                }
                var ad_id = Wb.Extend.WbPlayerPrefs.GetString("ptAdId", "");
                if (!string.IsNullOrWhiteSpace(ad_id))
                {
                    eventData["ad_id"] = ad_id;
                }
                var creative_id = Wb.Extend.WbPlayerPrefs.GetString("ptCreativeId", "");
                if (!string.IsNullOrWhiteSpace(creative_id))
                {
                    eventData["creative_id"] = creative_id;
                }
                //wx
                var gdt_vid = Wb.Extend.WbPlayerPrefs.GetString("ptGdtVid", "");
                if (!string.IsNullOrEmpty(gdt_vid))
                {
                    eventData["gdt_vid"] = gdt_vid;
                    eventData["channel"] = "gdt";
                }
                var weixinadinfo = Wb.Extend.WbPlayerPrefs.GetString("ptWeiXinAdInfo", "");
                if (!string.IsNullOrEmpty(weixinadinfo))
                {
                    eventData["weixinadinfo"] = weixinadinfo;
                    eventData["channel"] = "gdt";
                }
                var ad = Wb.Extend.WbPlayerPrefs.GetString("ptAd", "");
                if (!string.IsNullOrEmpty(ad))
                {
                    eventData["ad"] = ad;
                }
                var createid = Wb.Extend.WbPlayerPrefs.GetString("ptCreateId", "");
                if (!string.IsNullOrEmpty(createid))
                {
                    eventData["createid"] = createid;
                }
                //快手
                var callback = Wb.Extend.WbPlayerPrefs.GetString("callback", "");
                if (!string.IsNullOrEmpty(callback))
                {
                    eventData["callback"] = callback;
                    eventData["channel"] = "ks";
                }
                var ksCampaignId = Wb.Extend.WbPlayerPrefs.GetString("ksCampaignId", "");
                if (!string.IsNullOrEmpty(ksCampaignId))
                {
                    eventData["ksCampaignId"] = ksCampaignId;
                }
                var ksUnitId = Wb.Extend.WbPlayerPrefs.GetString("ksUnitId", "");
                if (!string.IsNullOrEmpty(ksUnitId))
                {
                    eventData["ksUnitId"] = ksUnitId;
                }
                var ksCreativeId = Wb.Extend.WbPlayerPrefs.GetString("ksCreativeId", "");
                if (!string.IsNullOrEmpty(ksCreativeId))
                {
                    eventData["ksCreativeId"] = ksCreativeId;
                }
                var ksChannel = Wb.Extend.WbPlayerPrefs.GetString("ksChannel", "");
                if (!string.IsNullOrEmpty(ksChannel))
                {
                    eventData["ksChannel"] = ksChannel;
                }
                //B站
                var trackId = Wb.Extend.WbPlayerPrefs.GetString("trackId", "");
                if (!string.IsNullOrEmpty(trackId))
                {
                    eventData["trackid"] = trackId;
                    eventData["channel"] = "bili";
                }
                var accountId = Wb.Extend.WbPlayerPrefs.GetString("accountid", "");
                if (!string.IsNullOrEmpty(accountId))
                {
                    eventData["accountid"] = accountId;
                }
                var campaignid = Wb.Extend.WbPlayerPrefs.GetString("campaignid", "");
                if (!string.IsNullOrEmpty(campaignid))
                {
                    eventData["campaignid"] = campaignid;
                }
                var creativeid = Wb.Extend.WbPlayerPrefs.GetString("creativeid", "");
                if (!string.IsNullOrEmpty(creativeid))
                {
                    eventData["creativeid"] = creativeid;
                }

                //保存query数据，tracking事件上报
                var dnsdkQuery = Wb.Extend.WbPlayerPrefs.GetString("dnsdkQuery", "");
                if (!string.IsNullOrEmpty(dnsdkQuery))
                {
                    var tmp = ToolManager.Instance.StringToDic(dnsdkQuery);
                    eventData["query"] = Wb.LitJson.JsonMapper.ToObject(ToolManager.Instance.DictionaryToJson(tmp));
                }

                //根据本地配置获取渠道
                var channel = Wb.Extend.WbPlayerPrefs.GetString("dnsdkChannel", "");
                if (!string.IsNullOrEmpty(channel))
                {
                    eventData["channel"] = channel;
                }
            } 
            else 
            {
                //tt
                if (query != null && query.ContainsKey("clue_token"))
                {
                    Wb.Extend.WbPlayerPrefs.SetString("customChannel", "tt");
                    Wb.Extend.WbPlayerPrefs.Save();
                    eventData["channel"] = "tt";
                }
                //wx
                if (query != null && query.ContainsKey("gdt_vid"))
                {
                    Wb.Extend.WbPlayerPrefs.SetString("customChannel", "gdt");
                    Wb.Extend.WbPlayerPrefs.Save();
                    eventData["channel"] = "gdt";
                }
                if (query != null && query.ContainsKey("weixinadinfo"))
                {
                    Wb.Extend.WbPlayerPrefs.SetString("customChannel", "gdt");
                    Wb.Extend.WbPlayerPrefs.Save();
                    eventData["channel"] = "gdt";
                }
                //快手
                if (query != null && query.ContainsKey("callback"))
                {
                    Wb.Extend.WbPlayerPrefs.SetString("customChannel", "ks");
                    Wb.Extend.WbPlayerPrefs.Save();
                    eventData["channel"] = "ks";
                }
                //B站
                if (query != null && query.ContainsKey("trackid"))
                {
                    Wb.Extend.WbPlayerPrefs.SetString("customChannel", "bili");
                    Wb.Extend.WbPlayerPrefs.Save();
                    eventData["channel"] = "bili";
                }
                //路径有channel，以路径为准
                if (query != null && query.ContainsKey("channel") && query["channel"].Length > 0)
                {
                    eventData["channel"] = query["channel"];
                    Wb.Extend.WbPlayerPrefs.SetString("customChannel", query["channel"]);
                    Wb.Extend.WbPlayerPrefs.Save();
                }

                if (query != null && query.Count > 0)
                {
                    // Log.Debug(Tag, "保存query数据，tracking事件上报 query != null");
                    eventData["query"] = Wb.LitJson.JsonMapper.ToObject(ToolManager.Instance.DictionaryToJson(query));
                }
            }

            switch (eventID)
            {
                // login事件添加设备信息
                case "login":
                {
                    var jsonData = Wb.LitJson.JsonMapper.ToObject(JsonUtility.ToJson(systemInfo));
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
                    Log.Debug(Tag, "active_pay不再由sdk上报，查询后端active_pay_server事件");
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
        }
        
        public override void TJCustomEvent(string eventId)
        {
            ReportData("custom", eventId);
            //深度事件上报
            EventUtil.Instance.Event(eventId, "");
        }

        public override void TJCustomEvent(string eventId, string json)
        {
            if (eventId != null && eventId.StartsWith("ad_"))
            {
                ReportData("custom", eventId, json);
                if (EventUtil.Instance.IsBuyNoUserNoTrack())
                {
                    Log.Debug(Tag,"买量用户非用户级ecpm无深度配置，缓存所有广告事件");
                    EventUtil.Instance.SaveAdEvent(eventId, json);
                }
                else if (EventUtil.Instance.IsBuyNoUserTrack())
                {
                    Log.Debug(Tag,"买量用户非用户级ecpm有深度配置，缓存广告事件，上报event广告类型的深度事件");
                    //深度事件上报
                    EventUtil.Instance.Event(eventId, json);
                }
                else if (EventUtil.Instance.IsBuyUserNoTrack())
                {
                    Log.Debug(Tag,"买量用户用户级ecpm无深度配置正常上报广告事件不处理深度事件");
                    EventUtil.Instance.SaveAdEvent(eventId, json);
                }
                else
                {
                    //深度事件上报
                    EventUtil.Instance.Event(eventId, json);
                }
            }
            else
            {
                ReportData("custom", eventId, json);
                //深度事件上报
                EventUtil.Instance.Event(eventId, json);
            }
        }

        public override void TJCustomEvent(string eventId, string json, bool isRun)
        {
            // if (EventUtil.Instance.IsBuyNoUserEcpmAndAdEvent(eventId))
            // {
            //     Log.Debug(Tag,"买量用户非用户级ecpm且是广告事件延迟上报广告事件 eventId: " + eventId);
            // }
            // else
            // {
            //     if (!isRun)
            //     {
            //         ReportData("custom", eventId, json);
            //     }
            // }
            //
            // //获取到用户级ecpm，但获取深度事件失败上报广告事件，不计算深度事件
            // if (isRun)
            // {
            //     //深度事件上报
            //     EventUtil.Instance.Event(eventId, json, isRun);
            // }
            ReportData("custom", eventId, json);
        }

        public override void TJCustomEvent(string eventId, Dictionary<string, string> attributes)
        {
            var json = ToolManager.Instance.DictionaryToJson(attributes);
            TJCustomEvent(eventId, json);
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
            var payInfo = new Wb.LitJson.JsonData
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
                Wb.LitJson.JsonData local = null;
                string json = Wb.Extend.WbPlayerPrefs.GetString("TjPay", "");
                if (json.Length == 0 || json.Equals("{}"))
                {
                    local = new Wb.LitJson.JsonData
                    {
                        [orderId] = payInfo
                    };
                }
                else
                {
                    local = Wb.LitJson.JsonMapper.ToObject(json);
                    local[orderId] = payInfo;
                }
                Wb.Extend.WbPlayerPrefs.SetString("TjPay", local.ToJson());
                Wb.Extend.WbPlayerPrefs.Save();
            }

            payInfo.Remove("pay_id");
            payInfo.Remove("user_data");
            payInfo.Remove("charge_money");
            payInfo.Remove("order_timestamp");
            ReportData("custom", "pay_purchase", payInfo.ToJson());
        }

        public override void TjPayCharge(string orderId, int payStatus, int isReplenish)
        {
            var isReported = PayManager.Instance.ContainsOrder(orderId);
            var json = Wb.Extend.WbPlayerPrefs.GetString("TjPay", "");
            Wb.LitJson.JsonData local = null;
            if (json.Length > 0 && ToolManager.Instance.IsJson(json))
            {
                local = Wb.LitJson.JsonMapper.ToObject(json);
            }
            if(local != null && local.ContainsKey(orderId))
            {
                local[orderId]["payment_status"] = payStatus;
                local[orderId]["is_replenish"] = isReplenish;
                if (local[orderId].ContainsKey("is_reported"))
                {
                    Log.Debug(Tag, "pay_charge 重复上报 is_reported = true");
                }
                else
                {
                    local[orderId]["is_reported"] = "true";
                    //删除多余上报参数
                    var tmp = local[orderId];
                    if (tmp.ContainsKey("pay_id")) tmp.Remove("pay_id");
                    if (tmp.ContainsKey("user_data")) tmp.Remove("user_data");
                    if (tmp.ContainsKey("pay_push")) tmp.Remove("pay_push");
                    if (tmp.ContainsKey("is_reported")) tmp.Remove("is_reported");
                    if (!isReported)
                    {
                        ReportData("custom", "pay_charge", tmp.ToJson());
                    }
                    //转化事件支付上报
                    if (payStatus == 1) ActivePay(orderId, local[orderId]["gift_price"].ToJson(), isReplenish);
                    //失败或取消，本地删除订单
                    if (payStatus != 1) local.Remove(orderId);
                    Wb.Extend.WbPlayerPrefs.SetString("TjPay", local.ToJson());
                    Wb.Extend.WbPlayerPrefs.Save();
                }
            } else {
                Log.Debug(Tag, "TjPayCharge 本地不存在该笔订单使用请求的订单信息上报 orderId = " + orderId);
                var data = new Wb.LitJson.JsonData
                {
                    ["order_id"] = orderId,
                    ["is_replenish"] = "1" // 是否补单（1补单，0非补单）
                };
                PayManager.Instance.CheckOrder(orderId, (ret, param) =>
                {
                    if (ret == 1)
                    {
                        var resultParam = (string.IsNullOrEmpty(param) || param.Trim().Length == 0)
                            ? new QueryOrderInfo()
                            : JsonUtility.FromJson<QueryOrderInfo>(param);
                        var r = long.TryParse(resultParam.expireTime, out var expireTime);
                        if (r)
                        {
                            data["order_timestamp"] = TimeUtils.GetCurrentTimeMs() - expireTime;
                        }
                        data["payment_status"] = resultParam.tradeState == "SUCCESS";
                        data["gift_id"] = resultParam.payId;
                        data["gift_price"] = resultParam.payPrice;
                        data["gift_desc"] = resultParam.payDesc;
                    }
                    if (!isReported)
                    {
                        ReportData("custom", "pay_charge", data.ToJson());
                    }
                });
            }
        }

        /// <summary>
        /// 充值到账上报 pay_on_account
        /// </summary>
        /// <param name="orderId">订单id</param>
        public override void ChargeResult(string orderId)
        {
            // 提前缓存订单是否已发奖状态
            var isReported = PayManager.Instance.ContainsOrder(orderId);
            //请求消耗订单
            PayManager.Instance.TtConsumeOrder(orderId, orderId);
            var json = Wb.Extend.WbPlayerPrefs.GetString("TjPay", "");
            Wb.LitJson.JsonData local = null;
            if (json.Length > 0 && ToolManager.Instance.IsJson(json))
            {
               local = Wb.LitJson.JsonMapper.ToObject(json);
            }
            if (local != null && local.ContainsKey(orderId))
            {
                if (local[orderId].ContainsKey("is_requested"))
                {
                    Log.Debug(Tag, "pay_on_account 重复上报 is_requested = true");
                }
                else
                {
                    //删除多余上报参数
                    if (local[orderId].ContainsKey("pay_id")) local[orderId].Remove("pay_id");
                    if (local[orderId].ContainsKey("user_data")) local[orderId].Remove("user_data");
                    if (local[orderId].ContainsKey("charge_money")) local[orderId].Remove("charge_money");
                    if (local[orderId].ContainsKey("payment_status")) local[orderId].Remove("payment_status");
                    if (local[orderId].ContainsKey("pay_push")) local[orderId].Remove("pay_push");
                    local[orderId]["is_requested"] = "true";
                    if (!isReported)
                    {
                        ReportData("custom", "pay_on_account", local[orderId].ToJson());
                    }
                }
                local.Remove(orderId);
            } else {
                Log.Debug(Tag, "TjPayOnAccount 本地不存在该笔订单使用请求的订单信息上报 orderId = " + orderId);
                var data = new Wb.LitJson.JsonData
                {
                    ["order_id"] = orderId,
                    ["is_replenish"] = "1" // 是否补单（1补单，0非补单）
                };
                PayManager.Instance.CheckOrder(orderId, (ret, param) =>
                {
                    if (ret == 1)
                    {
                        var resultParam = (string.IsNullOrEmpty(param) || param.Trim().Length == 0) 
                            ? new QueryOrderInfo() 
                            : JsonUtility.FromJson<QueryOrderInfo>(param);
                        var r = long.TryParse(resultParam.expireTime, out var expireTime);
                        if (r)
                        {
                            data["order_timestamp"] = TimeUtils.GetCurrentTimeMs() - expireTime;
                        }
                        data["gift_id"] = resultParam.payId;
                        data["gift_price"] = resultParam.payPrice;
                        data["gift_desc"] = resultParam.payDesc;
                    }

                    if (!isReported)
                    {
                        ReportData("custom", "pay_on_account", data.ToJson());
                    }
                });
            }

            //遍历本地保存的数据，删除超过2天的数据
            if (local != null)
            {
                foreach (string key in local.Keys)
                {
                    Wb.LitJson.JsonData ele = local[key];
                    long timestamp = TimeUtils.GetCurrentTimeMs();
                    if ((timestamp - long.Parse(ele["order_timestamp"].ToString())) > 2 * 24 * 60 * 60 * 1000)
                    {
                        local.Remove(key);
                    }
                }
                Wb.Extend.WbPlayerPrefs.SetString("TjPay", local.ToJson());
            }
            Wb.Extend.WbPlayerPrefs.Save();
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
            var eventData = new Wb.LitJson.JsonData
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
            Wb.Extend.WbPlayerPrefs.SetString("stay_time", TimeUtils.GetCurrentTimeMs().ToString());
            Log.Debug(Tag,  "stay_time 监听生命周期 OnShow local_time:" + TimeUtils.GetCurrentTimeMs());
            Wb.Extend.WbPlayerPrefs.Save();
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
                var data = Wb.LitJson.JsonMapper.ToObject(param);
                EventUtil.Instance.CheckLevelReport(eventID, data);
            }
        }

        /// <summary>
        /// stay_time 事件上报
        /// </summary>
        private void ReportStayTime()
        {
            var localTime = long.Parse(Wb.Extend.WbPlayerPrefs.GetString("stay_time", "0"));
            var subTime = TimeUtils.GetCurrentTimeMs() - localTime;
            Log.Debug(Tag, "stay_time 监听生命周期 onHide local_time:" + localTime + ", current_time:" + TimeUtils.GetCurrentTimeMs() + ", sub_time:" + subTime);
            var data = new Wb.LitJson.JsonData
            {
                ["time"] = subTime.ToString(),
                ["level_id"] = Wb.Extend.WbPlayerPrefs.GetString("level_id", "0"),
                ["token_coin"] = Wb.Extend.WbPlayerPrefs.GetString("token_coin", "0"),
                ["token_diamond"] = Wb.Extend.WbPlayerPrefs.GetString("token_diamond", "0"),
                ["token_power"] = Wb.Extend.WbPlayerPrefs.GetString("token_power", "0"),
                ["activities"] = Wb.Extend.WbPlayerPrefs.GetString("activities", "{}"),
                ["artifact"] = Wb.Extend.WbPlayerPrefs.GetString("artifact", "{}")
            };
            TJCustomEvent("stay_time", data.ToJson());
        }

        public override void SetTjParameter(string json)
        {
            var jsonData = Wb.LitJson.JsonMapper.ToObject(json);
            if (jsonData.ContainsKey("level_id"))
            {
                Wb.Extend.WbPlayerPrefs.SetString("level_id", jsonData["level_id"].ToString());
            }
            if (jsonData.ContainsKey("activities"))
            {
                var activities = Wb.Extend.WbPlayerPrefs.GetString("activities", "{}");
                var localData = Wb.LitJson.JsonMapper.ToObject(activities);
                localData = ToolManager.Instance.MergeJsonData(localData, jsonData);
                Wb.Extend.WbPlayerPrefs.SetString("activities", localData.ToJson());
            }
            Wb.Extend.WbPlayerPrefs.Save();
        }

        public override void SetTjArtifact(string json)
        {
            var jsonData = Wb.LitJson.JsonMapper.ToObject(json);
            var artifact = Wb.Extend.WbPlayerPrefs.GetString("artifact", "{}");
            var localData = Wb.LitJson.JsonMapper.ToObject(artifact);
            localData = ToolManager.Instance.MergeJsonData(localData, jsonData);
            Wb.Extend.WbPlayerPrefs.SetString("artifact", localData.ToJson());
            Wb.Extend.WbPlayerPrefs.Save();
        }

        public override void SetCommonParameter(string json)
        {
            var jsonData = Wb.LitJson.JsonMapper.ToObject(json);
            var commonParameter = Wb.Extend.WbPlayerPrefs.GetString("tjExtraData", "{}");
            var localData = Wb.LitJson.JsonMapper.ToObject(commonParameter);
            localData = ToolManager.Instance.MergeJsonData(localData, jsonData);
            Wb.Extend.WbPlayerPrefs.SetString("tjExtraData", localData.ToJson());
            Wb.Extend.WbPlayerPrefs.Save();
        }
        
        // level事件统计信息
        private void SaveTokenInfo(string eventID, string json) 
        {
            if (!eventID.Equals("pay_token_change")) return;
            var jsonData = Wb.LitJson.JsonMapper.ToObject(json);
            if (jsonData.ContainsKey("token_type") && jsonData.ContainsKey("after_token")) {
                if (jsonData["token_type"].Equals("1")) {
                    Wb.Extend.WbPlayerPrefs.SetString("token_coin", jsonData["after_token"].ToString());
                }
                if (jsonData["token_type"].Equals("2")) {
                    Wb.Extend.WbPlayerPrefs.SetString("token_diamond", jsonData["after_token"].ToString());
                }
                if (jsonData["token_type"].Equals("3")) {
                    Wb.Extend.WbPlayerPrefs.SetString("token_power", jsonData["after_token"].ToString());
                }
            }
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
    }
}
#endif