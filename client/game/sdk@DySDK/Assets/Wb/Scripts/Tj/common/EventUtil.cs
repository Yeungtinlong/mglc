using System;
using Wb.Extend;
using UnityEngine;
using System.Collections.Generic;
#if KS_MINI_GAME
using com.kwai.mini.game;
using com.kwai.mini.game.config;
#endif

#if DY_MINI_GAME
using StarkSDKSpace;
#endif

using Wb.LitJson;

namespace Wb
{
    public enum UserType
    {
        BuyNoUserNoTrack = 1, // 买量用户非用户级ecpm无深度配置
        BuyNoUserTrack = 2, // 买量用户非用户级ecpm有深度配置
        BuyUserNoTrack = 3, // 买量用户用户级ecpm无深度配置
        BuyUserTrack = 4 // 买量用户用户级ecpm有深度配置
    }
    
    public class EventUtil
    {
        private const string Tag = "EventUtil";
        private bool _isInit = false;
        private bool launchFirst = false;
        private bool activeFirst = false;
        private Track config = null;
        private bool is_or = false;  // 或
        private int all_limits = -1; // 限制条件次数
        private int and_limits = 0; // 强制条件次数
        private int or_limits = 0; // 可选条件次数

        [Serializable]
        public class ActionParamsItem
        {
            public string k1 = "";
            public string k2 = "";
            public string k3 = "";
            public override string ToString() => JsonUtility.ToJson(this);
        }
        
        [Serializable]
        public class RulesItem
        {
            /// <summary>
            /// 
            /// </summary>
            public string action = "";

            /// <summary>
            /// 
            /// </summary>
            public List<ActionParamsItem> action_params = null;
            public int adType = 0;
            public int ecpmValue = 0;
            public string @event = "";
            public int eventType = 0;
            public string eventid = "";
            public string id = "";
            public string logic = "";
            public int loop = 0;
            public int rate = 0;
            public int times = 0;
            public string level = "";
            public string levelType = "";
            public int timeType = 0;
            public bool isFinish = false;
            public int ecpmType = 0;
            public int checkTimes = 0;
            public string @out = "";
            public override string ToString() => JsonUtility.ToJson(this);
        }

        [Serializable]
        public class DataItem
        {
            public int rate = 0;
            public int loop = 0;
            public List<RulesItem> rules = null;
            public string @event = "";
            public int timeType = 0;
            public override string ToString() => JsonUtility.ToJson(this);
        }

        [Serializable]
        public class Track
        {
            public List<DataItem> data = null;
            public string errmsg = "";
            public int error = -1;
            public string md5 = "";
            public override string ToString() => JsonUtility.ToJson(this);
        }

        private static EventUtil instance;
        // 将构造方法私有化，防止其他类实例化该类
        private EventUtil() {}
        // 懒汉式单例模式
        public static EventUtil Instance
        {
            get
            {
                if (instance == null)
                {
                    // 使用双重锁定来保证线程安全
                    lock (typeof(EventUtil))
                    {
                        if (instance == null)
                        {
                            instance = new EventUtil();
                        }
                    }
                }
                return instance;
            }
        }
        
        // param1=视频广告次数（单位：次）
        // param2=视频广告ecpm平均值（单位：分）
        // param3=插屏广告次数（单位：次）
        // param4=插屏广告ecpm平均值（单位：分）
        // param5=arpu（单位：分）
        // param6=开屏广告ecpm平均值（单位：分）
        // param7=信息流广告次数（单位：次）
        // param8=信息流广告ecpm平均值（单位：分）
        // param9=完成功能次数（单位：次）
        // param10=时长（单位：秒）

        /// <summary>
        /// 初始化
        /// </summary>
        public void Init()
        {
            if (Wb.Extend.WbPlayerPrefs.GetString("launch_date", "").Length <= 0)
            {
                Wb.Extend.WbPlayerPrefs.SetString("launch_date", GetDateStr());
                Wb.Extend.WbPlayerPrefs.Save();
            }

            if (Wb.Extend.WbPlayerPrefs.GetString("reyun_launch_time", "").Length <= 0)
            {
                Wb.Extend.WbPlayerPrefs.SetString("reyun_launch_time", "" + Wb.ToolManager.Instance.GetCurrentTimeMs());
                Wb.Extend.WbPlayerPrefs.Save();
            }
            
            var activeQuery = Wb.Extend.WbPlayerPrefs.GetString("active_query", "");
            var query = ToolManager.Instance.StringToDic(activeQuery);
            if (query != null && query.Count == 0) 
            {
#if DY_MINI_GAME
               var option = StarkSDK.s_ContainerEnv.GetLaunchOptionsSync();
                if (option != null && option.Query != null)
                {
                    if (Wb.Data.mQuery != null && Wb.Data.mQuery.Count > 0)
                    {
                        foreach (KeyValuePair<string, string> kv in Wb.Data.mQuery)
                        {
                            if (kv.Value != null)
                            {
                                if(!option.Query.ContainsKey(kv.Key))
                                {
                                    option.Query.Add(kv.Key, kv.Value);
                                }
                            }
                        }
                    }
                    query = option.Query;
                }
#elif KS_MINI_GAME
                var option = KSConfig.kSOutLaunchOption;
                if (option != null && option.query != null)
                {
                    if (Wb.Data.mQuery != null && Wb.Data.mQuery.Count > 0)
                    {
                        foreach (KeyValuePair<string, string> kv in Wb.Data.mQuery)
                        {
                            if (kv.Value != null)
                            {
                                if(!option.query.ContainsKey(kv.Key))
                                {
                                    option.query.Add(kv.Key, kv.Value);
                                }
                            }
                        }
                    }
                    query = option.query;
                }
#endif
            }

            if(Data.provider != "tt")
            {
                Log.Debug("非字节小游戏，不请求获取 query 数据~");
                GetTrackConfig();
                return;
            } 

            var requestQuery = Wb.Extend.WbPlayerPrefs.GetString("request_query", "");
            if (requestQuery.Length > 0 && requestQuery.Contains("account"))
            {
                Log.Debug("本地已保存请求的账户数据，直接使用本地保存的账户数据获取深度事件配置 request_query：" + requestQuery);
                GetTrackConfig(requestQuery);
            }
            else
            {
                if (query != null && query.ContainsKey("account"))
                {
                    // 获取深度事件配置
                    Log.Debug("本地有投放账户数据，直接获取深度事件配置~");
                    GetTrackConfig();
                }
                else
                {
                    Log.Debug("本地没有投放账户，请求获取后再获取深度事件配置~");
                    RequestByAccount();
                }
            }
        }
        
        /// <summary>
        /// 获取深度上报事件配置
        /// </summary>
        private void GetTrackConfig(string qy = null)
        {
            var activeQuery = Wb.Extend.WbPlayerPrefs.GetString("active_query", "");
            var query = ToolManager.Instance.StringToDic(activeQuery);
            if (query != null && query.Count == 0) {
#if DY_MINI_GAME
                var option = StarkSDK.s_ContainerEnv.GetLaunchOptionsSync();
                if (option != null && option.Query != null)
                {
                    if (Wb.Data.mQuery != null && Wb.Data.mQuery.Count > 0)
                    {
                        foreach (KeyValuePair<string, string> kv in Wb.Data.mQuery)
                        {
                            if (kv.Value != null)
                            {
                                if(!option.Query.ContainsKey(kv.Key))
                                {
                                    option.Query.Add(kv.Key, kv.Value);
                                }
                            }
                        }
                    }
                    query = option.Query;
                }
#elif KS_MINI_GAME
                var option = KSConfig.kSOutLaunchOption;
                if (option != null && option.query != null)
                {
                    if (Wb.Data.mQuery != null && Wb.Data.mQuery.Count > 0)
                    {
                        foreach (KeyValuePair<string, string> kv in Wb.Data.mQuery)
                        {
                            if (kv.Value != null)
                            {
                                if(!option.query.ContainsKey(kv.Key))
                                {
                                    option.query.Add(kv.Key, kv.Value);
                                }
                            }
                        }
                    }
                    query = option.query;
                }
#endif
            }

            void CallBack(bool flag, Track data)
            {
                if (flag && data != null && data.errmsg == "success" && data.data != null && data.data.Count > 0)
                {
                    //包含下列字段时将请求到的深度事件配置保存到本地
                    if (query != null && (query.ContainsKey("clue_token") 
                                          || query.ContainsKey("gdt_vid")
                                          || query.ContainsKey("weixinadinfo")
                                          || query.ContainsKey("callback")
                                          || query.ContainsKey("trackid")
                                          || query.ContainsKey("channel") 
                                          || query.ContainsKey("account"))) 
                    {
                        Wb.Extend.WbPlayerPrefs.GetString("dnsdkTrackConfig", data.ToString());
                    }
                    ParseConfig(data);
                } 
                else if (flag && data?.data != null && data.data.Count == 0)
                {
                    Log.Debug(Tag, "获取的深度事件配置为空~");
                    ParseConfig(null);
                    // if (MiniDY.Common.isActiveTrigger)
                    // {
                    //     Log.Debug(Tag, "游戏已触发过active没上报成功，由sdk上报 ~");
                    //     TjManager.Instance.TjSendTrackingEvent("active");
                    //     TjManager.Instance.TjSendTrackingEvent("active_register");
                    // }
                }
                else 
                { 
                    Log.Debug(Tag, "未配置深度事件！");
                    var local = Wb.Extend.WbPlayerPrefs.GetString("dnsdkTrackConfig", "");
                    if (local.Length <= 0)
                    {
                        Log.Debug(Tag, "本地没有数据初始化失败！");
                        ParseConfig(null);
                        // if (MiniDY.Common.isActiveTrigger)
                        // {
                        //     Log.Debug(Tag, "游戏已触发过active没上报成功，由sdk上报 ~");
                        //     TjManager.Instance.TjSendTrackingEvent("active");
                        //     TjManager.Instance.TjSendTrackingEvent("active_register");
                        // }
                    }
                    else
                    {
                        Log.Debug(Tag, "使用本地数据初始化！");
                        config = JsonUtility.FromJson<Track>(local);
                        ParseConfig(config);
                    }
                }
            }

            var qStr = ToolManager.Instance.DictionaryToJson(query);
            if (qy != null)
            {
                Log.Debug("使用请求的query数据请求深度事件配置~ query = " + qy);
                qStr = qy;
            }
            
            var json = new Wb.LitJson.JsonData
             {
                 ["appid"] = Data.appid,
                 ["pid"] = Data.appid,
                 ["cha"] = Data.provider,
                 ["channel"] = Data.channel,
                 ["query"] = qStr
             };
             var jsonStr = json.ToJson();
             Log.Debug(Tag, "请求网络获取深度上报事件配置 json = " + jsonStr);
             ToolManager.Instance.HttpRequest(MiniDY.Url.ReYun, "value=" + ToolManager.Instance.Base64Encode(jsonStr), 
                 response =>
                 {
                     Log.Debug(Tag, "深度上报事件请求返回 response = " + response);
                     var jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                     if (jsonData.ContainsKey("errmsg") && jsonData["errmsg"].Equals("success"))
                     {
                         // Log.Debug(Tag, "请求网络获取深度上报事件配置成功");
                         config = JsonUtility.FromJson<Track>(response);
                         CallBack(true, config);
                        // if (MiniDY.Common.isActiveTrigger)
                        // {
                        //     Log.Debug(Tag, "游戏已触发过active没上报成功且深度事件配置中没有配置launch事件，由sdk上报 ~");
                        //     TjManager.Instance.TjSendTrackingEvent("active");
                        //     TjManager.Instance.TjSendTrackingEvent("active_register");
                        // }
                     }
                     else
                     {
                         // Log.Debug(Tag, "请求网络获取深度上报事件配置失败");
                         CallBack(false, null);
                     }
                 },
                 errMsg =>
                 {
                     Log.Debug(Tag, "请求网络获取深度上报事件配置失败 errMsg = " + errMsg);
                     CallBack(false, null); 
                 });
        }

        private void ParseConfig(Track data)
        {
            var launchConfig = new DataItem();
            var isHasLaunch = false;
            if (data != null)
            {
                foreach (var ele in data.data)
                {
                    if (ele.@event != null && ele.@event.Equals("launch"))
                    {
                        if (ele.rules != null && (ele.rules.Count == 0 || (ele.rules.Count == 1 && ele.rules[0].eventType == TrackDef.EVENT_TYPE_TIME && ele.rules[0].times == 0)))
                        {
                            launchConfig = ele;
                            launchFirst = true;
                        }
                        isHasLaunch = true;
                    }
                }
                // 设置深度事件初始化状态
                MiniDY.Common.trackStatus = 0;
            }
            // 继续设置深度事件初始化状态
            MiniDY.Common.trackStatus -= 1;
            

            // string value = "";
            // if (Data.mQuery.TryGetValue("trackStatus", out value))
            // {
            //     if (value.Length > 0)
            //     {
            //         MiniDY.Common.trackStatus = 2;
            //         Log.Debug(Tag, "========= 设置深度事件配置获取状态为获取不到配置 =========");
            //     }
            // }

            // 设置深度事件初始化状态
            _isInit = true;
            // 无launch配置则立即激活上报
            if (isHasLaunch == false) {
                Log.Debug(Tag, "track 无launch配置或请求配失败则立即激活上报");
                launchFirst = true;
            }
            if (Wb.Extend.WbPlayerPrefs.GetString("launchIsReported", "false") == "true") 
            {
                Log.Debug(Tag, "track 深度事件launch launchIsReported已激活！");
            } 
            else if (Wb.Extend.WbPlayerPrefs.GetInt("track_type_launch") > 0) 
            {
                Log.Debug(Tag, "track 深度事件launch track_type_launch已激活！");
                if (launchFirst == false) {
                    //launch事件是有条件激活，事件已激活上报但是active没有激活，需手动设置为激活状态
                    Log.Debug(Tag, "track 条件launch已上报, 设置actvie为已上报状态！");
                    Wb.Extend.WbPlayerPrefs.SetString("ptActive", "true");
                    Wb.Extend.WbPlayerPrefs.Save();
                }
            } 
            else 
            {
                Log.Debug(Tag, "track 深度事件launch未激活！");
            }
            
            // 过滤已上报过的事件
            FixEvents();
            
            // 判断是否启动时长定时器
            StartTimer();
            
            // 保存关卡事件
            SaveLevelEvent();
            
            if (launchFirst)
            {
                // 添加深度事件配置
                var jsonData = new Wb.LitJson.JsonData
                {
                    ["config"] = launchConfig.ToString(),
                    // ["reyun_event"] = "launch",
                    // ["event_name"] = "reyun_strategy_reach"
                };
                TjManager.Instance.TjSendTrackingEvent("launch", jsonData.ToJson());
                
                if (MiniDY.Common.isActiveTrigger)
                {
                    Log.Debug(Tag, "游戏已触发过active没上报成功，由sdk上报~");
                    TjManager.Instance.TjSendTrackingEvent("active");
                    TjManager.Instance.TjSendTrackingEvent("active_register");
                }
            }

            //次留上报
            NextDayOpen();
            
            //广告配置获取成功
            if (MiniDY.Common.adStatus < 1)
            {
                //有广告配置，处理缓存事件
                Log.Debug(Tag, "深度事件配置获取成功且有广告配置，处理缓存事件~");
                ReReportAdEvent();
            }
            else
            {
                Log.Debug(Tag, "深度事件配置获取成功但无广告配置，暂不处理缓存事件~");
            }
        }

        private void NextDayOpen()
        {
            //获取激活打点
            var isActive = Wb.Extend.WbPlayerPrefs.GetString("ptActive", "");
            //获取激活打点的日期
            var loc = Wb.Extend.WbPlayerPrefs.GetString("active_time", "");
            if (isActive.Length <= 0 || loc.Length <= 0) return;
            //获取当前日期
            var cur = EventUtil.Instance.GetDateStr();
            var date1 = DateTime.ParseExact(loc, "yyyy/MM/dd", null);
            var date2 = DateTime.ParseExact(cur, "yyyy/MM/dd", null);
            var difference = date2 - date1;
            var sub = difference.Days;
            Log.Debug(Tag, "检测是否满足上报条件 next_day_open loc = " + loc + ", cur = " + cur + ", sub = " + sub);
            if (loc.Length > 0 && cur.Length > 0 && sub == 1) {
                //满足条件进行上报
                TjManager.Instance.TjSendTrackingEvent("next_day_open");
            }
        }

        /// <summary>
        /// 对events做修正，剔除不能上报的
        /// </summary>
        private void FixEvents()
        {
            if (config != null && config.data != null && config.data.Count > 0)
            {
                var indicesToRemove = new List<DataItem>();
                for (var i = config.data.Count - 1; i > 0; i--)
                {
                    var ele = config.data[i];
                    var key = "track_type_" + ele.@event + GetItemTag();
                    var counts = Wb.Extend.WbPlayerPrefs.GetInt(key);
                    if (ele.loop == TrackDef.LOOP_FIRST_DAY_ONCE && (counts > 0 || !IsLaunchDay()))
                    {
                        Log.Debug(Tag, "TrackDef.LOOP_FIRST_DAY_ONCE 满足条件的事件添加到移除队列 event：" + ele.@event);
                        indicesToRemove.Add(ele);
                    }
                    else if (ele.loop == TrackDef.LOOP_ONCE && counts > 0)
                    {
                        Log.Debug(Tag, "TrackDef.LOOP_ONCE 满足条件的事件添加到移除队列 event：" + ele.@event);
                        indicesToRemove.Add(ele);
                    }
                    else if (ele.loop == TrackDef.LOOP_FIRST_DAY && !IsLaunchDay())
                    {
                        Log.Debug(Tag, "TrackDef.LOOP_FIRST_DAY 满足条件的事件添加到移除队列 event：" + ele.@event);
                        indicesToRemove.Add(ele);
                    }
                    else if (ele.timeType == TrackDef.TIME_TYPE_DAY_TOTAL && !IsLaunchDay())
                    {
                        Log.Debug(Tag, "TrackDef.TIME_TYPE_DAY_TOTAL 满足条件的事件添加到移除队列 event：" + ele.@event);
                        indicesToRemove.Add(ele);
                    }
                }

                for (var i = 0; i < indicesToRemove.Count; i++)
                {
                    var e1 = indicesToRemove[i];
                    for (var j = 0; j < config.data.Count; j++)
                    {
                        var e2 = config.data[j];
                        if (e1.@event == e2.@event)
                        {
                            Log.Debug(Tag, "移除满足条件的事件 event：" + e2.@event);
                            config.data.RemoveAt(j);
                            break;
                        }
                    }
                }
            }
        }

        /// <summary>
        /// 过滤广告事件
        /// </summary>
        /// <param name="eventId"></param>
        /// <param name="reportData"></param>
        /// <param name="noCheckAdEvent">是否检测ad event事件，适配缓存上报逻辑</param>
        public void Event(string eventId, string reportData, bool noCheckAdEvent = false)
        {
            // Log.Debug(Tag, "Event eventId: " + eventId);
            // Log.Debug(Tag, "Event reportData: " + reportData);

            SaveAdEvent(eventId, reportData);
            
            // //买量用户但不是用户级ecpm则缓存上报事件，获取到用户级ecpm后进行统一上报；
            // if (IsBuyNoUserEcpmAndAdEvent(eventId))
            // {
            //     Log.Debug(Tag, "Event 买量用户但不是用户级ecpm则缓存上报事件，获取到用户级ecpm后进行统一上报");
            //     SaveAdEvent(eventId, reportData);
            // }
            // // 买量用户用户级ecpm但未获取到深度事件配置缓存广告事件；
            // if ((IsBuyUserEcpm() && MiniDY.Common.trackStatus == 1))
            // {
            //     Log.Debug(Tag, "Event 买量用户用户级ecpm但未获取到深度事件配置缓存广告事件");
            //     SaveAdEvent(eventId, reportData);
            // }

            if (!(config?.data.Count > 0))
            {
                // Log.Debug(Tag, "Event 深度事件配置为空，不触发深度事件处理逻辑~");
                return;
            }
            all_limits = -1; // 限制条件次数
            and_limits = 0;  // 强制条件次数
            or_limits = 0;  // 可选条件次数
            is_or = false;   // 或
            var val = new Wb.LitJson.JsonData();
            if (ToolManager.Instance.IsJson(reportData)) {
                // 将reportData转换为json对象
                val = Wb.LitJson.JsonMapper.ToObject(reportData);
            }
            else
            {
                Log.Debug(Tag, "track 数据格式不是标准的json字符串，请检查上报的数据内容!（可忽略） val: " + val);
            }
            SaveReportInfo(eventId, config, val);
            // 保存自定义事件数据
            var tConfig = IsHasEvent(eventId, config);
            if (eventId.StartsWith("ad_") && eventId.EndsWith("_showed") || eventId.StartsWith("timeTypeFinish_") || eventId.StartsWith("levelTypeFinish_") || tConfig != null) {
                // 遍历配置，进行上报
                for (var i = 0; i < config.data.Count; i++) {
                    var curEvent = config.data[i];
                    var isReport = IsCanReport(eventId, curEvent);
                    if (!isReport) {
                        Log.Debug(Tag,"track 该配置不满足上报 eventId: " + eventId + ", isCanReport: " + isReport + ", curEventId: " + curEvent.@event + ", curEvent:" + curEvent);
                        continue;
                    }
                    Log.Debug(Tag,"track 该配置满足上报 eventId:" + eventId + ", isCanReport: " + isReport + ", curEventId: " + curEvent.@event + ", curEvent:" + curEvent);
                    if (curEvent.rules != null) {
                        // 满足所有事件才可以上报，条件数量
                        all_limits = curEvent.rules.Count;
                        // 设置强制条件的次数
                        if (all_limits == 1) {
                            and_limits = 1;
                            is_or = false;
                        } else {
                            for (var j = 0; j < all_limits; j++)
                            {
                                if (curEvent.rules[j].logic == "1") {
                                    and_limits += 1;
                                    is_or = false;
                                }
                            }
                            
                            if (and_limits != 0 && all_limits > and_limits)
                            {
                                // 必选条件中有可选条件则可选条件必须完成一个才可以
                                or_limits = 1;
                            }
                            
                            if (and_limits == 0) {
                                is_or = true;
                                and_limits = 1;
                            }
                        }
                        CheckAd(curEvent, val, noCheckAdEvent);
                        for (var j = 0; j < all_limits; j++)
                        {
                            if (!string.IsNullOrEmpty(curEvent.rules[j].action)) {
                                CheckCustomer(curEvent.rules[j].action , val, curEvent.rules[j]);
                            }
                        }
                        if (and_limits == 0 && or_limits == 0) {
                            CheckLoop(curEvent.@event, curEvent.loop, curEvent.rate, val, curEvent);
                        }
                    }
                }
            }
        }
        
        /**
         * 处理广告上报
         * @param {string} eventId
         * @param {Track} trackConfig
         * @param {JsonData} data
         */
        private void SaveReportInfo(string eventId, Track trackConfig, Wb.LitJson.JsonData data) {
            // 保存广告数据
            if (eventId.StartsWith("ad_") && eventId.EndsWith("_showed")) {
                SaveAdArpu(data);
                SaveAdEcpm(trackConfig, data);
            }
            // 保存自定义事件数据
            var tConfig = IsHasEvent(eventId, trackConfig);
            if (tConfig != null) {
                SaveCustomInfo(eventId, tConfig, data);
            }
        }
        
        /**
         * 处理广告上报
         * @param {object} val {"ecpm":13000,"sid":"weixin_video_38734_sptest","adPos":"home_mfzs","adSourceType":"video"}
         */
        private void SaveAdArpu(Wb.LitJson.JsonData val) {
            if (val == null) {
                Log.Debug(Tag, "saveAdArpu val is null");
                return;
            }
            Log.Debug(Tag, "saveAdArpu 处理广告上报 val: " + val.ToJson());
            var type = val["adSourceType"].ToString();
            Log.Debug(Tag, "adSourceType: " + type);
            var adType = -1;
            if (type.Contains("plaque")) {
                adType = TrackDef.AD_TYPE_PLAQUE;
            } else if (type.Contains("splash")) {
                adType = TrackDef.AD_TYPE_SPLASH;
            } else if (type.Contains("banner")) {
                adType = TrackDef.AD_TYPE_BANNER;
            } else if (type.Contains("video") && !type.Contains("minivideo")) {
                adType = TrackDef.AD_TYPE_VIDEO;
            } else if (type.Contains("msg") || type.Contains("yuans")) {
                adType = TrackDef.AD_TYPE_MSG;
            } else if (type.Contains("icon") || type.Contains("minivideo")) {
                adType = TrackDef.AD_TYPE_ICON;
            }
            if (adType == -1) {
                Log.Debug(Tag, "adType is error ,type is " + type);
                return;
            }
            
            // 记录某种类型广告展示的次数
            var key = "wb_ad_type_" + adType + GetItemTag();
            var counts = Wb.Extend.WbPlayerPrefs.GetInt(key);
            counts += 1;
            Wb.Extend.WbPlayerPrefs.SetInt(key, counts);
            
            if(IsBuyNoUserEcpm() || MiniDY.Common.trackStatus > 0)
            {
                Log.Debug(Tag, "SaveAdArpu 买量用户非用户级ecpm不计算ecpm相关数据~");
                return;
            }
            
            // 保存各类型广告的 ecpm总值和次数
            var ecpm = 0;
            if (val.ContainsKey("ecpm")) {
                ecpm = int.Parse(val["ecpm"].ToString());
            }
            var type_total_counts_key = "type_" + adType + "_total_counts" + GetItemTag();
            var type_total_ecpm_counts_key = "type_" + adType + "_total_ecpm_counts" + GetItemTag();
            var type_total_counts = Wb.Extend.WbPlayerPrefs.GetInt(type_total_counts_key);
            var type_total_ecpm_counts = Wb.Extend.WbPlayerPrefs.GetInt(type_total_ecpm_counts_key);
            type_total_counts++;
            type_total_ecpm_counts += ecpm;
            Wb.Extend.WbPlayerPrefs.SetInt(type_total_counts_key, type_total_counts);
            Wb.Extend.WbPlayerPrefs.SetInt(type_total_ecpm_counts_key, type_total_ecpm_counts);
                
            // 保存ecpm总值 不存储banner的ecpm值
            if (adType != TrackDef.AD_TYPE_BANNER) {
                var totalEcpm = Wb.Extend.WbPlayerPrefs.GetInt("total_arpu" + GetItemTag());
                totalEcpm += ecpm;
                Wb.Extend.WbPlayerPrefs.SetInt("total_arpu" + GetItemTag(), totalEcpm);
            }
        }
        
        /**
         * 保存广告ecpm值
         * @param {object} tConfig
         * @param {object} val
         */
        private void SaveAdEcpm(Track tConfig, Wb.LitJson.JsonData val) {
            if (val == null) {
                Log.Debug(Tag, "saveAdEcpm 上报的广告数据为 null");
                return;
            }
            
            if (IsBuyNoUserEcpm() || MiniDY.Common.trackStatus > 0)
            {
                Log.Debug(Tag, "SaveAdEcpm 买量用户非用户级ecpm时不处理ecpm相关的事件~");
                return;
            }
            
            Log.Debug(Tag, "saveAdEcpm 保存广告ecpm值 val: " + val.ToJson());

            if (tConfig == null) {
                Log.Debug(Tag, "saveAdEcpm 该广告的深度事件配置为 null");
                return;
            }
            
            var type = val["adSourceType"].ToString();
            var adType = -1;
            if (type.Contains("plaque")) {
                adType = TrackDef.AD_TYPE_PLAQUE;
            } else if (type.Contains("splash")) {
                adType = TrackDef.AD_TYPE_SPLASH;
            } else if (type.Contains("banner")) {
                adType = TrackDef.AD_TYPE_BANNER;
            } else if (type.Contains("video") && !type.Contains("minivideo")) {
                adType = TrackDef.AD_TYPE_VIDEO;
            } else if (type.Contains("msg") || type.Contains("yuans")) {
                adType = TrackDef.AD_TYPE_MSG;
            } else if (type.Contains("icon") || type.Contains("minivideo")) {
                adType = TrackDef.AD_TYPE_ICON;
            }
            if (adType == -1) {
                Log.Debug(Tag, "adType is error ,type is " + type);
                return;
            }

            foreach (var t in tConfig.data)
            {
                if (t.rules == null || t.rules.Count == 0) {
                    Log.Debug(Tag, "saveAdEcpm t.rules is null");
                    return;
                }

                foreach (var e in t.rules)
                {
                    if (e.eventType == TrackDef.EVENT_TYPE_ECPM && adType == e.adType) {
                        Log.Debug(Tag, "ecpm类型事件");
                        if (val.ContainsKey("ecpm")) {
                            var ecpm = int.Parse(val["ecpm"].ToString());
                            var totalCounts = Wb.Extend.WbPlayerPrefs.GetInt(e.@event + "_counts" + GetItemTag());
                            totalCounts++;
                            Log.Debug(Tag, "ecpm类型事件 " + e.@event + "_counts" + GetItemTag() + " totalCounts: " + totalCounts);
                            Wb.Extend.WbPlayerPrefs.SetInt(e.@event + "_counts" + GetItemTag(), totalCounts);
                            switch (e.ecpmType) {
                                case TrackDef.ECPM_TYPE_EVERY_VALUE:
                                    Log.Debug(Tag, "ecpm类型事件 任意N次ECPM达到某值 " + e.@event + "_ecpm_counts" + GetItemTag() + ", ecpm: " + ecpm + ", ecpmValue: " + e.ecpmValue);
                                    if (ecpm >= e.ecpmValue) {
                                        var any_counts = Wb.Extend.WbPlayerPrefs.GetInt(e.@event + "_ecpm_counts" + GetItemTag());
                                        Log.Debug(Tag, "ecpm类型事件 任意N次ECPM达到某值 " + e.@event + "_ecpm_counts" + GetItemTag() + ", any_counts: " + any_counts);
                                        any_counts++;
                                        Wb.Extend.WbPlayerPrefs.SetInt(e.@event + "_ecpm_counts" + GetItemTag(), any_counts);
                                    } else {
                                        Wb.Extend.WbPlayerPrefs.SetInt(e.@event + "_ecpm_counts" + GetItemTag(), -1);
                                        Wb.Extend.WbPlayerPrefs.SetInt(e.@event + GetItemTag(), 1);//设置此值后下次
                                    }
                                    break;

                                case TrackDef.ECPM_TYPE_ANY_TIMES:
                                    Log.Debug(Tag, "ecpm类型事件 任意N次ECPM达到某值 " + e.@event + "_any_counts" + GetItemTag() + ", ecpm: " + ecpm + ", ecpmValue: " + e.ecpmValue);
                                    if (ecpm >= e.ecpmValue) {
                                        var any_counts = Wb.Extend.WbPlayerPrefs.GetInt(e.@event + "_any_counts" + GetItemTag());
                                        any_counts++;
                                        Log.Debug(Tag, "ecpm类型事件 任意N次ECPM达到某值 " + e.@event + "_any_counts" + GetItemTag() + ", any_counts: " + any_counts);
                                        Wb.Extend.WbPlayerPrefs.SetInt(e.@event + "_any_counts" + GetItemTag(), any_counts);
                                    }
                                    break;

                                case TrackDef.ECPM_TYPE_AVGRAGE_VALUE:
                                    if (totalCounts <= e.times) {
                                        var totalEcpm = Wb.Extend.WbPlayerPrefs.GetInt(e.@event + "_ecpm" + GetItemTag());
                                        totalEcpm += ecpm;
                                        Wb.Extend.WbPlayerPrefs.SetInt(e.@event + "_ecpm" + GetItemTag(), totalEcpm);
                                    }
                                    break;

                                case TrackDef.ECPM_TYPE_TOTAL_VALUE: {
                                    var totalEcpm = Wb.Extend.WbPlayerPrefs.GetInt(e.@event + "_ecpm" + GetItemTag());
                                    totalEcpm += ecpm;
                                    Wb.Extend.WbPlayerPrefs.SetInt(e.@event + "_ecpm" + GetItemTag(), totalEcpm);
                                }
                                    break;

                                case TrackDef.ECPM_TYPE_COUNTS_EVERY_VALUE: {
                                    var any_counts = Wb.Extend.WbPlayerPrefs.GetInt(e.@event + "_ecpm_counts" + GetItemTag(), 0);
                                    if (ecpm >= e.ecpmValue) {
                                        any_counts++;
                                        Wb.Extend.WbPlayerPrefs.SetInt(e.@event + "_ecpm_counts" + GetItemTag(), any_counts);
                                    } else if (any_counts >= e.times) {

                                    } else {
                                        Wb.Extend.WbPlayerPrefs.SetInt(e.@event + "_ecpm_counts" + GetItemTag(), -1);
                                    }
                                }
                                    break;

                                case TrackDef.ECPM_TYPE_COUNTS_ANY_TIMES: {
                                    var any_counts = Wb.Extend.WbPlayerPrefs.GetInt(e.@event + "_any_counts" + GetItemTag());
                                    if (ecpm >= e.ecpmValue) {
                                        any_counts++;
                                        Wb.Extend.WbPlayerPrefs.SetInt(e.@event + "_any_counts" + GetItemTag(), any_counts);
                                    }
                                }
                                    break;

                                case TrackDef.ECPM_TYPE_COUNTS_AVGRAGE_VALUE: {
                                    var totalEcpm = Wb.Extend.WbPlayerPrefs.GetInt(e.@event + "_ecpm" + GetItemTag(), 0);
                                    if (totalCounts <= e.times) {
                                        totalEcpm += ecpm;
                                        Wb.Extend.WbPlayerPrefs.SetInt(e.@event + "_ecpm" + GetItemTag(), totalEcpm);
                                    }
                                }
                                    break;

                                case TrackDef.ECPM_TYPE_COUNTS_TOTAL_VALUE: {
                                    var totalEcpm = Wb.Extend.WbPlayerPrefs.GetInt(e.@event + "_ecpm" + GetItemTag());
                                    totalEcpm += ecpm;
                                    Wb.Extend.WbPlayerPrefs.SetInt(e.@event + "_ecpm" + GetItemTag(), totalEcpm);
                                }
                                    break;

                                default:
                                    break;
                            }
                        }
                    }
                }
            }
        }
        
        /**
         * 判断自定义事件是否存在
         * @param {string} eventId
         * @param {object} tConfig
         * @returns {object}
         */
        private DataItem IsHasEvent(string eventId, Track tConfig) {
            for (var index = 0; index < tConfig.data.Count; index++) {
                if (tConfig.data[index].rules != null) {
                    var rules = tConfig.data[index].rules;
                    for (var i = 0; i < rules.Count; i++) {
                        var r = rules[i];
                        if (r.action != null && r.action == eventId) {
                            return tConfig.data[index];
                        }
                    }
                }
            }
            return null;
        }

        /// <summary>
        /// 检查广告类型
        /// </summary>
        /// <param name="curConfig"></param>
        /// <param name="val">{"ecpm":13000,"sid":"weixin_video_38734_sptest","adPos":"home_mfzs","adSourceType":"video"}</param>
        /// <param name="noCheckAdEvent">是否检测ad event逻辑</param>
        private void CheckAd(DataItem curConfig, Wb.LitJson.JsonData val, bool noCheckAdEvent = false)
        {
            Log.Debug(Tag, "checkAd");
            if (curConfig?.rules == null) {
                Log.Warning(Tag, "checkAd  curConfig or curConfig.rules is null");
                return;
            }

            foreach (var e in curConfig.rules)
            {
                if (e.timeType > 0 && e.isFinish) {
                    // 时长类型的已经达成条件
                    Log.Debug(Tag, "CheckAd 时长类型的已经达成条件");
                    CheckLogic(e);
                } else if (e.levelType != null && e.isFinish) {
                    // 关卡类型的已经达成条件
                    Log.Debug(Tag, "CheckAd 关卡类型的已经达成条件");
                    CheckLogic(e);
                } else {
                    var adType = e.adType;
                    if (adType == -1) {
                        return;
                    }
                    var key = "wb_ad_type_" + adType + GetItemTag();
                    var counts = Wb.Extend.WbPlayerPrefs.GetInt(key);

                    CheckArpu(e);
                    if (!val.ContainsKey("isEvent"))
                    {
                        CheckADEvent(e, adType, counts);
                    }
                    else
                    {
                        Log.Debug(Tag, "CheckAd 正在处理缓存广告数据不触发深度事件为广告event类型逻辑CheckADEvent~");
                    }
                    CheckEcpm(e, adType);
                }
            }
        }
        
        /// <summary>
        /// Arpu上报
        /// </summary>
        /// <param name="rule"></param>
        private void CheckArpu(RulesItem rule)
        {
            if (rule == null) {
                return;
            }
            
            if(IsBuyNoUserEcpm() || MiniDY.Common.trackStatus > 0)
            {
                Log.Debug(Tag, "CheckArpu 买量用户非用户级ecpm不计算ecpm相关事件~");
                return;
            }
            else
            {
                Log.Debug(Tag, "CheckArpu");
            }
            var totalEcpm = Wb.Extend.WbPlayerPrefs.GetInt("total_arpu" + GetItemTag());
            if (rule.eventType == TrackDef.EVENT_TYPE_ARPU && totalEcpm >= rule.ecpmValue) {
                CheckLogic(rule);
            }
        }
        /// <summary>
        /// 广告event类型的事件
        /// </summary>
        /// <param name="adType">广告类型</param>
        /// <param name="counts">该类型广告展示的次数</param>
        /// <param name="rule"></param>
        private void CheckADEvent(RulesItem rule, int adType, int counts)
        {
            Log.Debug(Tag, "CheckADEvent counts: " + counts + " adType: " + adType);
            if (TrackDef.EVENT_TYPE_EVENT == rule.eventType && adType == rule.adType) {
                Log.Debug(Tag, "CheckADEvent counts: " + counts + ", adType: " + adType + ", times: " + rule.times);
                if (counts >= rule.times) {
                    CheckLogic(rule);
                }
            }
        }
        /// <summary>
        /// Ecpm上报
        /// </summary>
        /// <param name="adType"></param>
        /// <param name="rule"></param>
        private void CheckEcpm(RulesItem rule, int adType)
        {
            if(IsBuyNoUserEcpm() || MiniDY.Common.trackStatus > 0)
            {
                Log.Debug(Tag, "CheckEcpm 买量用户非用户级ecpm不计算ecpm相关事件~");
                return;
            }
            else
            {
                Log.Debug(Tag, "CheckEcpm rule.eventType: " + rule.eventType);
            }
            if (rule.eventType ==  TrackDef.EVENT_TYPE_ECPM && adType == rule.adType) {
                var totalCounts = Wb.Extend.WbPlayerPrefs.GetInt(rule.@event + "_counts" + GetItemTag(), 0);
                switch (rule.ecpmType) {
                    case  TrackDef.ECPM_TYPE_EVERY_VALUE: {
                        var any_counts = Wb.Extend.WbPlayerPrefs.GetInt(rule.@event + "_ecpm_counts" + GetItemTag(), 0);
                        Log.Debug(Tag, "ecpm类型事件 任意N次ECPM达到某值 " + rule.@event + "_ecpm_counts" + GetItemTag() + ", any_counts: " + any_counts + ", rule.times: " + rule.times);
                        if (any_counts >= rule.times) 
                        {
                            CheckLogic(rule);
                        }
                    }
                        break;

                    case  TrackDef.ECPM_TYPE_ANY_TIMES: {
                        var any_counts = Wb.Extend.WbPlayerPrefs.GetInt(rule.@event + "_any_counts" + GetItemTag(), 0);
                        Log.Debug(Tag, "CheckEcpm ecpm类型 任意N次ecpm的值 any_counts " + any_counts + ", key: " + rule.@event + "_any_counts" + GetItemTag());
                        if (any_counts >= rule.times) {
                            CheckLogic(rule);
                        }
                    }
                        break;

                    case  TrackDef.ECPM_TYPE_AVGRAGE_VALUE: {
                        var totalEcpm = Wb.Extend.WbPlayerPrefs.GetInt(rule.@event + "_ecpm" + GetItemTag(), 0);
                        if (totalEcpm * 1.0 / rule.times >= rule.ecpmValue) {
                            CheckLogic(rule);
                        }
                    }
                        break;

                    case  TrackDef.ECPM_TYPE_TOTAL_VALUE: {
                        var totalEcpm = Wb.Extend.WbPlayerPrefs.GetInt(rule.@event + "_ecpm" + GetItemTag(), 0);
                        Wb.Extend.WbPlayerPrefs.SetInt(rule.@event + "_ecpm" + GetItemTag(), totalEcpm);
                        if (totalEcpm >= rule.ecpmValue) {
                            CheckLogic(rule);
                        }
                    }
                        break;

                    case  TrackDef.ECPM_TYPE_COUNTS_EVERY_VALUE: {
                        var ecpm_counts = Wb.Extend.WbPlayerPrefs.GetInt(rule.@event + "_ecpm_counts" + GetItemTag(), 0);
                        if (ecpm_counts >= rule.times && totalCounts >= rule.checkTimes) {
                            CheckLogic(rule);
                        }
                    }
                        break;

                    case  TrackDef.ECPM_TYPE_COUNTS_ANY_TIMES: {
                        var any_counts = Wb.Extend.WbPlayerPrefs.GetInt(rule.@event + "_any_counts" + GetItemTag(), 0);
                        if (any_counts >= rule.times && totalCounts >= rule.checkTimes) {
                            CheckLogic(rule);
                        }
                    }
                        break;

                    case  TrackDef.ECPM_TYPE_COUNTS_AVGRAGE_VALUE: {
                        var totalEcpm = Wb.Extend.WbPlayerPrefs.GetInt(rule.@event + "_ecpm" + GetItemTag(), 0);
                        if (totalCounts >= rule.checkTimes && totalEcpm * 1.0 / rule.times >= rule.ecpmValue) {
                            CheckLogic(rule);
                        }
                    }
                        break;

                    case  TrackDef.ECPM_TYPE_COUNTS_TOTAL_VALUE: {
                        var totalEcpm = Wb.Extend.WbPlayerPrefs.GetInt(rule.@event + "_ecpm" + GetItemTag(), 0);
                        if (totalCounts >= rule.checkTimes && totalEcpm >= rule.ecpmValue) {
                            CheckLogic(rule);
                        }
                    }
                        break;
                    
                    default:
                        break;
                }        
            }            
        }

        /// <summary>
        /// 检测是否可重复上报并上报
        /// </summary>
        /// <param name="eventId">事件event</param>
        /// <param name="loopType">loop类型</param>
        /// <param name="rate">上报几率</param>
        /// <param name="data">上报事件内容</param>
        /// <param name="tConfig"></param>
        private void CheckLoop(string eventId, int loopType, int rate, Wb.LitJson.JsonData data, DataItem tConfig)
        {
            var key = "track_type_" + eventId + (eventId == "launch" ? "" : GetItemTag());
            var counts = Wb.Extend.WbPlayerPrefs.GetInt(key);
            Log.Debug(Tag, "checkLoop----------- eventId：" + eventId + ", key:" + key + ", counts:" + counts + ", loopType:" + loopType + ", rate:" + rate);
            var reportEnable = false;
            if (loopType == TrackDef.LOOP_FOREVER) {
                if (rate <= 0 || rate >= 100 || (UnityEngine.Random.Range(0f, 1f) * 100 <= rate)) {
                    reportEnable = true;
                }
            } else if (loopType == TrackDef.LOOP_FIRST_DAY && IsLaunchDay()) {
                if (rate <= 0 || rate >= 100 || (UnityEngine.Random.Range(0f, 1f) * 100 <= rate)) {
                    reportEnable = true;
                }
            } else if (loopType == TrackDef.LOOP_FIRST_DAY_ONCE && counts == 0 && IsLaunchDay()) {
                if (rate <= 0 || rate >= 100 || (UnityEngine.Random.Range(0f, 1f) * 100 <= rate)) {
                    reportEnable = true;
                }
                counts += 1;
                Wb.Extend.WbPlayerPrefs.SetInt(key, counts);
            } else if (loopType == TrackDef.LOOP_ONCE && counts == 0) {
                if (rate <= 0 || rate >= 100 || (UnityEngine.Random.Range(0f, 1f) * 100 <= rate)) {
                    reportEnable = true;
                }
                counts += 1;
                Wb.Extend.WbPlayerPrefs.SetInt(key, counts);
            } else if (loopType == TrackDef.LOOP_24_FIRST && Is24Hours() && counts == 0) {
                if (rate <= 0 || rate >= 100 || (UnityEngine.Random.Range(0f, 1f) * 100 <= rate)) {
                    reportEnable = true;
                }
                counts += 1;
                Wb.Extend.WbPlayerPrefs.SetInt(key, counts);
            } else if (loopType == TrackDef.LOOP_24_FOREVER && Is24Hours()) {
                if (rate <= 0 || rate >= 100 || (UnityEngine.Random.Range(0f, 1f) * 100 <= rate)) {
                    reportEnable = true;
                }
            }

            if (reportEnable) {
                Log.Debug(Tag, "checkLoop----------- reportEnable is true eventId：" + eventId);
                if (data == null ) data = new Wb.LitJson.JsonData();
                foreach (var r in tConfig.rules)
                {
                    if (data != null)
                    {
                        var key_param1 = "";
                        var key_param2 = "";
                        var ad_type = r.adType;
                        Log.Debug(Tag, "checkLoop----------- eventId：" + eventId + ", ad_type:" + ad_type);
                        switch (ad_type)
                        {
                            case TrackDef.AD_TYPE_PLAQUE:
                                key_param1 = "param3";
                                key_param2 = "param4";
                                break;
                            case TrackDef.AD_TYPE_SPLASH:
                                key_param2 = "param6";
                                break;
                            case TrackDef.AD_TYPE_VIDEO:
                                key_param1 = "param1";
                                key_param2 = "param2";
                                break;
                            case TrackDef.AD_TYPE_MSG:
                                key_param1 = "param7";
                                key_param2 = "param8";
                                break;
                            default:
                                break;
                        }

                        if (key_param1.Length > 0)
                        {
                            data[key_param1] ="" + Wb.Extend.WbPlayerPrefs.GetInt("wb_ad_type_" + ad_type + GetItemTag());
                        }

                        if (key_param2.Length > 0)
                        {
                            var type_total_counts_key = "type_" + ad_type + "_total_counts" + GetItemTag();
                            var type_total_ecpm_counts_key = "type_" + ad_type + "_total_ecpm_counts" + GetItemTag();
                            var type_total_counts = Wb.Extend.WbPlayerPrefs.GetInt(type_total_counts_key);
                            var type_total_ecpm_counts = Wb.Extend.WbPlayerPrefs.GetInt(type_total_ecpm_counts_key);
                            if (type_total_counts != 0)
                            {
                                data[key_param2] = "" + (type_total_ecpm_counts / type_total_counts);
                            }
                            else
                            {
                                data[key_param2] = "0";
                            }
                        }

                        var totalEcpm = Wb.Extend.WbPlayerPrefs.GetInt("total_arpu" + GetItemTag());
                        data["param5"] = "" + totalEcpm / 1000;
                    }
                }
                // 添加深度事件配置
                data["config"] = tConfig.ToString();
                // data["reyun_event"] = eventId;
                // data["event_name"] = "reyun_strategy_reach";
                // 上报
                Report(eventId, data);
            }
        }
        /// <summary>
        /// 上报
        /// </summary>
        /// <param name="eventId"></param>
        /// <param name="data"></param>
        private void Report(string eventId, Wb.LitJson.JsonData data)
        {
            var val = data == null ? "" : data.ToJson();
            Log.Debug(Tag, "eventId : " + eventId + "  reportValue ：" + val);
            //如果eventId为空，不上报
            if (string.IsNullOrEmpty(eventId) || eventId.Length == 0)
            {
                return;
            }
            //如果eventId为launch事件，则上报active和active_register事件
            if (eventId.Equals("launch"))
            {
                activeFirst = true;
                TjManager.Instance.TjSendTrackingEvent("active", val);
                TjManager.Instance.TjSendTrackingEvent("active_register", val);

                var count = Wb.Extend.WbPlayerPrefs.GetInt("track_type_launch");
                var launchIsReported = Wb.Extend.WbPlayerPrefs.GetString("launchIsReported", "false");
                if (!(launchIsReported.Equals("true") || count > 0)) 
                {
                    ClearLevelStatus();
                }
            }
            TjManager.Instance.TjSendTrackingEvent(eventId, val);
        }

        // 清除非launch事件Finish状态
        private void ClearLevelStatus() 
        {
            for (var i = 0; i < config.data.Count; i++) 
            {
                var ele = config.data[i];
                if (ele.rules != null && ele.rules.Count > 0) 
                {
                    for (var j = 0; j < ele.rules.Count; j++) 
                    {
                        if (ele.rules[j].levelType != null && ele.rules[j].@event != "launch") 
                        {
                            Log.Debug("清除非launch事件Finish状态");
                            ele.rules[j].isFinish = false;
                            Wb.Extend.WbPlayerPrefs.SetString($"levelFinish_{ele.rules[j].@event}_{ele.rules[j].levelType}", "false");
                        }
                    }
                }
            }
        }
        
        /// <summary>
        /// 是否是激活当天（时长类型的事件）
        /// </summary>
        /// <returns>bool</returns>
        private bool IsActiveDay(string timeType)
        {
            var firstTimerReport = Wb.Extend.WbPlayerPrefs.GetString($"firstTimerReport{timeType}", null);
            if (firstTimerReport != null) {
                firstTimerReport = GetDateStr();
                Wb.Extend.WbPlayerPrefs.SetString($"firstTimerReport{timeType}", firstTimerReport);
                Wb.Extend.WbPlayerPrefs.Save();
            }
            var cur = GetDateStr();
            return (firstTimerReport == cur);
        }
        
        /// <summary>
        /// 是否是首次上报(时长/关卡类型的事件)
        /// </summary>
        /// <param name="rule">条件</param>
        /// <param name="eventType">事件类型</param>
        /// <returns>bool</returns>
        private bool IsFirstReport(RulesItem rule, string eventType)
        {
            var isFirstReport = eventType == "time" ? Wb.Extend.WbPlayerPrefs.GetString($"isFirstReportTimer{rule.@event}{rule.timeType}", "true") : Wb.Extend.WbPlayerPrefs.GetString($"isFirstReportLevel{rule.@event}{rule.levelType}", "true");
            return isFirstReport.Equals("true");
        }
        
        /// <summary>
        /// 是否是安装当天
        /// </summary>
        /// <returns>bool</returns>>
        private bool IsLaunchDay()
        {
            var date = Wb.Extend.WbPlayerPrefs.GetString("launch_date", "");
            var cur = GetDateStr();
            return (date == cur);
        }
        
        /// <summary>
        /// 是否在24小时内
        /// </summary>
        /// <returns>bool</returns>
        private bool Is24Hours()
        {
            const int hour24 = 24 * 60 * 60 * 1000;
            var saveTime = long.Parse(Wb.Extend.WbPlayerPrefs.GetString("reyun_launch_time", "0"));
            var subTime = Wb.ToolManager.Instance.GetCurrentTimeMs() - saveTime;
            return subTime > 0 && subTime <= hour24;
        }
        
        /// <summary>
        /// 自定义深度事件上报
        /// </summary>
        /// <param name="eventId">事件id</param>
        /// <param name="tConfig">事件id对应的深度事件配置</param>
        /// <param name="data">上报事件内容</param>
        private void SaveCustomInfo(string eventId, DataItem tConfig, Wb.LitJson.JsonData data)
        {
            if (tConfig?.rules == null || string.IsNullOrEmpty(eventId))
            {
                return;
            }

            for (var i = 0; i < tConfig.rules.Count; i++)
            {
                var rule = tConfig.rules[i];
                var subLimit = 0; //记录满足条件的次数
                // 保存配置中的事件属性
                if (rule.action == eventId) {
                    subLimit = rule.action_params.Count;
                    for (var index = 0; index < rule.action_params.Count; index++) {
                        var attributes = rule.action_params[index];
                        var attr = FindObject(attributes.k1, data);
                        if (attr == null) {
                            Log.Debug(Tag, "track findObject 未查到该属性继续查找 attr= " + attributes.k1);
                            continue;
                        }
                        Log.Debug(Tag, "track 有该属性开始处理比对逻辑 atr =" + attributes.k1 + ", subLimit = " + subLimit + ", value = " + attr);
                        switch (int.Parse(attributes.k2)) {
                            case TrackDef.THAN_EQUAL:
                                if (attr == attributes.k3) {
                                    subLimit = subLimit - 1;
                                    Log.Debug(Tag, "track THAN_EQUAL atr =" + attributes.k1 + ", subLimit = " + subLimit + ", value = " + attr);
                                }
                                break;
                            case TrackDef.THAN_LARGE:
                                if (string.Compare(attr, attributes.k3, StringComparison.Ordinal) > 0) {
                                    subLimit = subLimit - 1;
                                    Log.Debug(Tag, "track THAN_LARGE subLimit = " + subLimit + ", attr = " + attr);
                                }
                                break;
                            case TrackDef.THAN_LESS:
                                if (string.Compare(attr, attributes.k3, StringComparison.Ordinal) < 0) {
                                    subLimit = subLimit - 1;
                                    Log.Debug(Tag, "track THAN_LESS subLimit = " + subLimit + ", attr = " + attr);
                                }
                                break;
                            default:
                                break;
                        }
                    }
                    // 记录满足条件的事件上报的次数
                    var key = "custom_" + tConfig.@event + "_" + eventId + "_" + rule.id + GetItemTag();
                    var counts = Wb.Extend.WbPlayerPrefs.GetInt(key);
                    Log.Debug(Tag, "track 记录满足条件的事件上报的次数 key = " + key + ", counts = " + counts + ", subLimit = " + subLimit);
                    if (subLimit == 0) {
                        counts = counts + 1;
                        Log.Debug(Tag, "track 上报的事件满足配置条件更新本地记录的次数 key = " + key + ", counts = " + counts + ", subLimit = " + subLimit);
                        Wb.Extend.WbPlayerPrefs.SetInt(key, counts);
                    }
                }
            }
        }
        
        /// <summary>
        /// 自定义深度事件上报
        /// </summary>
        private void CheckCustomer(string  eventId, Wb.LitJson.JsonData data, RulesItem rule) {
            Log.Debug(Tag,  "CheckCustomer 自定义深度事件上报");
            // Log.Debug(Tag,  "checkCustom rule:" + rule + "data:" + data);
            // 记录满足条件的事件上报的次数
            var key = "custom_" + rule.@event + "_" + eventId + "_" + rule.id + GetItemTag();
            var counts = Wb.Extend.WbPlayerPrefs.GetInt(key, 0);
            Log.Debug(Tag,"本地记录满足条件的事件key:"+ key+ ", 本地记录的达成次数 counts:"+ counts);
            if (counts >= rule.times) {
                Log.Debug(Tag,"条件达成的事件 key:"+ key+ ", 本地记录的达成次数 counts:"+ counts+ ", 配置中要求的次数 times:"+ rule.times);
                CheckLogic(rule);
            }
        }
        
        /// <summary>
        ///  条件处理
        /// </summary>
        /// <param name="rule"></param>
        private void CheckLogic(RulesItem rule) {
            Log.Debug(Tag,"CheckLogic处理前 and_limits: " + and_limits + ", or_limits: " + or_limits + ", rule: " + rule.@event);
            if (is_or) {
                // 判断条件是或，一个完成则事件完成
                and_limits = 0;
                or_limits  = 0;
            } 
            else 
            {
                if (all_limits != 1) {
                    if (rule.logic.Equals("1")) {
                        and_limits -= 1;
                    }
                    
                    if (rule.logic.Equals("0")) {
                        or_limits = 0;
                    }
                } 
                else 
                {
                    and_limits -= 1;
                    or_limits  = 0;
                }
            }
            Log.Debug(Tag,"CheckLogic处理后 and_limits : " + and_limits + ", or_limits : " + or_limits + ", rule: " + rule.@event);
        }
        
        /// <summary>
        /// 根据传入的key查找json中的属性值，返回string
        /// </summary>
        /// <param name="key"></param>
        /// <param name="data"></param>
        /// <returns>string</returns>
        private string FindObject(string key, Wb.LitJson.JsonData data) 
        {
            if (data == null || string.IsNullOrEmpty(key)) {
                return null;
            }
            
            string CheckNestedData(string k,  Wb.LitJson.JsonData jsonNode)
            {
                foreach (KeyValuePair<string, Wb.LitJson.JsonData> kvp in jsonNode)
                {
                    if (kvp.Value.IsObject)
                    {
                        CheckNestedData(k, kvp.Value);
                    }
                    if (kvp.Value.IsArray && kvp.Value.Count > 0 && kvp.Value.ContainsKey(key))
                    {
                        return kvp.Value[k]?.ToString();
                    }
                    if (kvp.Key == k)
                    {
                        return kvp.Value.ToString();
                    }
                }
                return null;
            }
            
            var jsonString = Wb.LitJson.JsonMapper.ToJson(data);
            var node = Wb.LitJson.JsonMapper.ToObject(jsonString);
            
            return CheckNestedData(key, node);
        }

        /// <summary>
        /// 定时刷新 5s 钟刷新一次
        /// </summary>
        private void StartTimer()
        {
            if (config == null || config.data == null || config.data.Count <= 0)
            {
                return;
            }
            // 遍历配置有时间类型事件时开启定时器
            for (var i = 0; i < config.data.Count; i++)
            {
                var ele = config.data[i];
                if (ele.rules != null && ele.rules.Count > 0)
                {
                    for (var j = 0; j < ele.rules.Count; j++)
                    {
                        if (ele.rules[j].timeType > 0 )
                        {
                            Log.Debug(Tag, "开启时长事件定时器 event: " + ele.@event);
                            //当前时间戳
                            var beginTime = Wb.ToolManager.Instance.GetCurrentTimeMs();
                            Wb.Extend.WbPlayerPrefs.SetString($"beginTime_{ele.@event}_{ele.rules[j].timeType}{GetItemTag()}", beginTime.ToString());
                            Wb.Extend.WbPlayerPrefs.Save();
                        }
                        if (!TimerTask.HaveTargetTask("startTimer"))
                        {
                            TimerTask.AddTask(5, (rTimes) =>
                                {
                                    CheckOnlineTimeEvents();
                                }, "startTimer", -1);
                        }
                    }
                }
            }
        }

        /// <summary>
        /// 检测是否满足在线时长
        /// </summary>
        private void CheckOnlineTimeEvents()
        {
            // Log.Debug(Tag, "检测是否满足在线时长 checkOnlineTimeEvents");
            for (var i = 0; i < config.data.Count; i++) {
                var ele = config.data[i];
                if (ele.rules != null && ele.rules.Count > 0) {
                    for (var j = 0; j < ele.rules.Count; j++) {
                        if (ele.rules[j].timeType > 0) {
                            var rules = ele.rules[j];
                            //最后用来计算是否达成条件的时间
                            long computeTime = 0;
                            if (rules.timeType == TrackDef.TIME_TYPE_TOTAL) {
                                //累计在线时长
                                computeTime = DealTimeTypeTotal(rules);
                            } else if (rules.timeType == TrackDef.TIME_TYPE_DAY_TOTAL) {
                                //当日累计在线时长
                                computeTime = DealTimeTypeDayTotal(rules);
                            } else if (rules.timeType == TrackDef.TIME_TYPE_START_TOTAL) {
                                //当次启动累计在线时长
                                computeTime = DealTimeTypeStartTotal(rules);
                            } else {
                                //24小时累计在线时长
                                computeTime = DealTimeType24HoursTotal(rules);
                            }
                            Log.Debug(Tag, "事件名称: " + ele.@event + ", 时间类型 timeType: " + rules.timeType + " (" + GetTimeTypeName(rules.timeType)+ "), 累计时间 total: " + computeTime / 1000 + ", 要求时间 time: " + rules.times);
                            //时间戳有时候前后台操作后不精准 兼容判断
                            if ( computeTime / 1000 >= rules.times) {
                                rules.isFinish = true;
                                // 判断一下是不是launch事件
                                if (ele.@event == "launch") {
                                    TjManager.Instance.TJCustomEvent($"timeTypeFinish_{rules.@event}_{rules.timeType}");
                                } else {
                                    if (Wb.Extend.WbPlayerPrefs.GetString("launchIsReported", "false") == "true" || Wb.Extend.WbPlayerPrefs.GetInt("track_type_launch") > 0) {
                                        TjManager.Instance.TJCustomEvent($"timeTypeFinish_{rules.@event}_{rules.timeType}");
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        
        private string GetTimeTypeName(int timeType)
        {
            if (timeType == TrackDef.TIME_TYPE_TOTAL)
            {
                return "累计在线时长";
            } else if (timeType == TrackDef.TIME_TYPE_DAY_TOTAL) {
                //当日累计在线时长
                return "当日累计在线时长";
            } else if (timeType == TrackDef.TIME_TYPE_START_TOTAL) {
                //当次启动累计在线时长
                return "当次启动累计在线时长";
            } else {
                //24小时累计在线时长
                return "24小时累计在线时长";
            }
        }

        /// <summary>
        /// 累计在线时长逻辑处理
        /// </summary>
        /// <param name="rules"></param>
        /// <returns></returns>
        private long DealTimeTypeTotal(RulesItem rules)
        {
            var curTime = Wb.ToolManager.Instance.GetCurrentTimeMs();
            var beginTime = long.Parse(Wb.Extend.WbPlayerPrefs.GetString($"beginTime_{rules.@event}_{rules.timeType}{GetItemTag()}", "" + curTime));
            //当前时间戳减去开始时间戳得到差异时间
            var offsetTime = curTime - beginTime;
            // Log.Debug(Tag, "累计在线时长逻辑处理 key: " + $"beginTime_{rules.@event}_{rules.timeType}{GetItemTag()}" + ", curTime: " + curTime + ", beginTime: " + beginTime + ", offsetTime: " + offsetTime + ", historyTime: " + Wb.Extend.WbPlayerPrefs.GetString($"totalTime_{rules.@event}_{rules.timeType}{GetItemTag()}", "0"));
            //历史保存的在线时长
            var historyTime = long.Parse(Wb.Extend.WbPlayerPrefs.GetString($"totalTime_{rules.@event}_{rules.timeType}{GetItemTag()}", "0"));
            //总时长
            var totalTime = offsetTime + historyTime;
            Wb.Extend.WbPlayerPrefs.SetString($"totalTime_{rules.@event}_{rules.timeType}{GetItemTag()}", "" + totalTime);
            Wb.Extend.WbPlayerPrefs.SetString($"beginTime_{rules.@event}_{rules.timeType}{GetItemTag()}", "" + curTime);
            Wb.Extend.WbPlayerPrefs.Save();
            // Log.Debug(Tag, "累计在线时长逻辑处理 key: " + $"totalTime_{rules.@event}_{rules.timeType}{GetItemTag()}" + ", historyTime: " + historyTime + ", offsetTime: " + offsetTime + ", totalTime: " + totalTime);
            return totalTime;
        }

        /// <summary>
        /// 当日累计在线时长逻辑处理
        /// </summary>
        /// <param name="rules"></param>
        /// <returns></returns>
        private long DealTimeTypeDayTotal(RulesItem rules)
        {
            // Log.Debug(Tag, "当日累计在线时长逻辑处理 dealTimeTypeDayTotal");
            var curTime = Wb.ToolManager.Instance.GetCurrentTimeMs();
            var beginTime = long.Parse(Wb.Extend.WbPlayerPrefs.GetString($"beginTime_{rules.@event}_{rules.timeType}{GetItemTag()}", curTime.ToString()));
            //当前时间戳减去开始时间戳得到差异时间
            var offsetTime = curTime - beginTime;
            //历史保存的当日在线时长
            var historyTime = long.Parse(Wb.Extend.WbPlayerPrefs.GetString($"totalTime_{rules.@event}_{GetDateStr()}{GetItemTag()}", "0"));
            //总时长
            long totalTime = 0;
            if (Wb.Extend.WbPlayerPrefs.GetString("launchIsReported_Day", "") == GetDateStr()) {
                totalTime = offsetTime + historyTime;
                Wb.Extend.WbPlayerPrefs.SetString($"totalTime_{rules.@event}_{GetDateStr()}{GetItemTag()}", totalTime.ToString());
                Wb.Extend.WbPlayerPrefs.SetString($"beginTime_{rules.@event}_{rules.timeType}{GetItemTag()}", curTime.ToString());
                Wb.Extend.WbPlayerPrefs.Save();
            } else {
                var date = Wb.Extend.WbPlayerPrefs.GetString("launchIsReported_Day", "");
                historyTime = long.Parse(Wb.Extend.WbPlayerPrefs.GetString($"totalTime_{rules.@event}_{date}{GetItemTag()}", "0"));
                totalTime = historyTime;
            }
            return totalTime;
        }

        /// <summary>
        /// 当次启动累计在线时长
        /// </summary>
        /// <param name="rules"></param>
        /// <returns></returns>
        private long DealTimeTypeStartTotal(RulesItem rules)
        {
            // Log.Debug(Tag, "当次启动累计在线时长 dealTimeTypeStartTotal");
            var curTime = Wb.ToolManager.Instance.GetCurrentTimeMs();
            if (Wb.Extend.WbPlayerPrefs.GetString($"beginTime_{rules.@event}_{rules.timeType}{GetItemTag()}") == null || Wb.Extend.WbPlayerPrefs.GetString($"beginTime_{rules.@event}_{rules.timeType}{GetItemTag()}") == "")
            {
                Wb.Extend.WbPlayerPrefs.SetString($"beginTime_{rules.@event}_{rules.timeType}{GetItemTag()}", curTime.ToString());
                Wb.Extend.WbPlayerPrefs.Save();
            }
            var beginTime = long.Parse(Wb.Extend.WbPlayerPrefs.GetString($"beginTime_{rules.@event}_{rules.timeType}{GetItemTag()}", curTime.ToString()));
            //当前时间戳减去开始时间戳得到差异时间
            var offsetTime = curTime - beginTime;
            return offsetTime;
        }

        /// <summary>
        /// 24小时累计在线时长
        /// </summary>
        /// <param name="rules"></param>
        /// <returns></returns>
        private long DealTimeType24HoursTotal(RulesItem rules)
        {
            // Log.Debug(Tag, "24小时累计在线时长 dealTimeType24HoursTotal");
            var curTime = Wb.ToolManager.Instance.GetCurrentTimeMs();
            var beginTime = long.Parse(Wb.Extend.WbPlayerPrefs.GetString($"beginTime_{rules.@event}_{rules.timeType}{GetItemTag()}", curTime.ToString()));
            //当前时间戳减去开始时间戳得到差异时间
            var offsetTime = curTime - beginTime;
            //历史保存的当日在线时长
            var historyTime = long.Parse(Wb.Extend.WbPlayerPrefs.GetString($"totalTime_{rules.@event}_{rules.timeType}{GetItemTag()}", "0"));
            //总时长
            long totalTime = 0;
            if (Is24Hours()) {
                totalTime = offsetTime + historyTime;
                Wb.Extend.WbPlayerPrefs.SetString($"totalTime_{rules.@event}_{rules.timeType}{GetItemTag()}", totalTime.ToString());
                Wb.Extend.WbPlayerPrefs.SetString($"beginTime_{rules.@event}_{rules.timeType}{GetItemTag()}", curTime.ToString());
                Wb.Extend.WbPlayerPrefs.Save();
            } else {
                totalTime = historyTime;
            }

            return totalTime;
        }

        /// <summary>
        /// 给关卡事件添加属性
        /// </summary>
        private void SaveLevelEvent()
        {
            if (config == null || config.data == null || config.data.Count == 0) {
                return;
            }
            for (var i = 0; i < config.data.Count; i++) {
                var ele = config.data[i];
                if (ele.rules != null && ele.rules.Count > 0) {
                    for (var j = 0; j < ele.rules.Count; j++) {
                        if (!string.IsNullOrEmpty(ele.rules[j].levelType)) {
                            if (Wb.Extend.WbPlayerPrefs.GetString($"levelFinish_{ele.rules[j].@event}_{ele.rules[j].levelType}", "false") == "true") {
                                ele.rules[j].isFinish = true;
                            }
                        }
                    }
                }
            }
        }
        
        /// <summary>
        /// 检测关卡类型事件上报
        /// </summary>
        /// <param name="eventID"></param>
        /// <param name="data"></param>
        public void CheckLevelReport(string eventID, Wb.LitJson.JsonData data) 
        {
            if (config == null) {
                Log.Debug(Tag, "CheckLevelReport 检测关卡类型事件上报配置为空~");
                return;
            }

            foreach (var curEvent in config.data)
            {
                Log.Debug(Tag, "CheckLevelReport 检测关卡类型事件上报event: " + curEvent.@event);
                //是否达成
                if (curEvent.rules != null && curEvent.rules.Count > 0) {
                    Log.Debug(Tag, "CheckLevelReport 检测关卡类型事件上报curEvent.rules.Count: " + curEvent.rules.Count);
                    foreach (var rules in curEvent.rules)
                    {
                        if (!string.IsNullOrWhiteSpace(rules.levelType))
                        {
                            Log.Debug(Tag, "CheckLevelReport levelType=============" + rules.levelType);
                            var computeCount = "";
                            switch (int.Parse(rules.levelType)) {
                                case TrackDef.LEVEL_TYPE_START:
                                    Log.Debug(Tag, "CheckLevelReport 获取开始关卡数量 TrackDef.LEVEL_TYPE_START");
                                    if (eventID == "begin") {
                                        computeCount = data["levelid"].ToString();
                                    }
                                    break;
                                case TrackDef.LEVEL_TYPE_WIN:
                                    Log.Debug(Tag, "CheckLevelReport 获取胜利关卡数量 TrackDef.LEVEL_TYPE_WIN");
                                    if (eventID == "complete") {
                                        computeCount = data["levelid"].ToString();
                                    }
                                    break;
                                case TrackDef.LEVEL_TYPE_FAIL:
                                    Log.Debug(Tag, "CheckLevelReport 获取失败关卡数量 TrackDef.LEVEL_TYPE_FAIL");
                                    if (eventID == "fail") {
                                        computeCount = data["levelid"].ToString();
                                    }
                                    break;
                                case TrackDef.LEVEL_TYPE_FINISH:
                                    Log.Debug(Tag, "CheckLevelReport 获取结束关卡数量 TrackDef.LEVEL_TYPE_FINISH");
                                    if (eventID == "complete" || eventID == "fail") {
                                        computeCount = data["levelid"].ToString();
                                    }
                                    break;
                                default:
                                    Log.Debug(Tag, "CheckLevelReport 获取默认关卡数量 default");
                                    break;
                            }
                            
                            Log.Debug(Tag, "CheckLevelReport 当前深度事件名称event：" + curEvent.@event);
                            if (computeCount.Equals(rules.level)) 
                            {
                                var launchIsReported = Wb.Extend.WbPlayerPrefs.GetString("launchIsReported", "false");
                                var count = Wb.Extend.WbPlayerPrefs.GetInt("track_type_launch");
                                //达成条件
                                rules.isFinish = true;
                                Wb.Extend.WbPlayerPrefs.SetString($"levelFinish_{rules.@event}_{rules.levelType}", "true");
                                Wb.Extend.WbPlayerPrefs.Save();
                                if (curEvent.@event.Equals("launch") && !(launchIsReported.Equals("true") || count > 0)) 
                                {
                                    TjManager.Instance.TJCustomEvent("levelTypeFinish_launch");
                                    return;
                                }
                                if (launchIsReported.Equals("true") || count > 0)
                                {
                                    TjManager.Instance.TJCustomEvent($"levelTypeFinish_{rules.@event}");
                                }
                            }
                            else
                            {
                                var launchIsReported = Wb.Extend.WbPlayerPrefs.GetString("launchIsReported", "false");
                                var count = Wb.Extend.WbPlayerPrefs.GetInt("track_type_launch");
                                //未达成条件
                                Log.Debug(Tag, "CheckLevelReport 条件判断 computeCount is equal rules.level? computeCount: " + computeCount + ", rules.level: " + rules.level + ", count = " + count + ", launchIsReported = " + launchIsReported);
                            }
                        }
                        else
                        {
                            Log.Debug(Tag, "CheckLevelReport levelType为空");
                        }
                    }
                }
            }
        }

        /// <summary>
        /// 获取日期 格式：2022/05/08
        /// </summary>
        /// <returns></returns>
        public string GetDateStr()
        {
            var date = DateTime.Now.ToString("yyyy/MM/dd");
            return date;
        }

        private bool IsCanReport(string eventId, DataItem tConfig) 
        {
            bool AdTypeFun(int adType) {
                switch (adType) {
                    case TrackDef.AD_TYPE_VIDEO:
                        return eventId.Contains("video");
                    case TrackDef.AD_TYPE_PLAQUE:
                        return eventId.Contains("plaque");
                    // case TrackDef.AD_TYPE_BANNER:
                    //   return eventId.Contains("banner");
                    default:
                        return false;
                }
            }
            var rules = tConfig.rules;
            if (rules == null || rules.Count == 0) {
                Log.Debug(Tag, "IsCanReport rules is null");
                return false;
            }
            var ret = false;
            foreach (var r in rules)
            {
                if (r.action != null && r.action == eventId) {
                    return true;
                }
                if (eventId.StartsWith("ad_") && eventId.EndsWith("_showed")) {
                    if (r.adType >= 0) {
                        switch (r.eventType) {
                            case TrackDef.EVENT_TYPE_ECPM:
                                ret = AdTypeFun(r.adType);
                                break;
                            case TrackDef.EVENT_TYPE_EVENT:
                                ret = AdTypeFun(r.adType);
                                break;
                            case TrackDef.EVENT_TYPE_ARPU:
                                ret = eventId.Contains("banner") == false;
                                break;
                        }
                    }
                } else if (eventId.StartsWith("levelTypeFinish_") || eventId.StartsWith("timeTypeFinish_")) {
                    var str = eventId.Split('_');
                    if (str[1].Equals("launch")) {
                        ret = r.@event == str[1];
                    } else {
                        ret = (r.@event == (str[1] + "_" + str[2]));
                    }
                }
                
                if (ret)
                {
                    return true;
                }
            }
            return false;
        }
        
        private string GetItemTag()
        {
            if (launchFirst) return "";
            var ret = Wb.Extend.WbPlayerPrefs.GetString("launchIsReported", "false");
            if (ret == "true") {
                return "";
            }

            if (Wb.Extend.WbPlayerPrefs.GetInt("track_type_launch", 0) > 0) {
                return "";
            }
            return "_tmp";
        }

        public bool IsLaunchFirst()
        {
            return launchFirst;
        }
        
        public void SetActiveFirst(bool active)
        {
            activeFirst = active;
        }
        
        public bool IsActiveFirst()
        {
            return activeFirst;
        }

        /// <summary>
        /// 保存广告事件到本地
        /// </summary>
        /// <param name="eventId">事件名称</param>
        /// <param name="reportData">ad信息</param>
        /// <param name="type">用户类型</param>
        public void SaveAdEvent(string eventId, string reportData)
        {
            UserType type = UserType.BuyNoUserNoTrack;
            if (eventId != null && eventId.StartsWith("ad_"))
            {
                if (!ToolManager.Instance.IsJson(reportData))
                {
                    Log.Debug(Tag, "Event 广告上报数据非json格式 eventId：" + eventId);
                    Log.Debug(Tag, "Event 广告上报数据非json格式 reportData：" + reportData);
                    return;
                }
                
                if (IsBuyNoUserNoTrack())
                {
                    Log.Debug(Tag, "Event 买量用户非用户级ecpm无深度配置，缓存广告事件，不处理广告event事件");
                    type = UserType.BuyNoUserNoTrack;
                } 
                else if (IsBuyNoUserTrack())
                {
                    Log.Debug(Tag, "Event 买量用户非用户级ecpm有深度配置，缓存广告事件，处理广告event事件");
                    var js = Wb.LitJson.JsonMapper.ToObject(reportData);
                    js["isEvent"] = "true";
                    reportData = js.ToJson();
                    type = UserType.BuyNoUserTrack;
                } 
                else if (IsBuyUserNoTrack())
                {
                    Log.Debug(Tag, "Event 买量用户用户级ecpm无深度配置，缓存广告事件并上报，不处理广告event事件");
                    var js = Wb.LitJson.JsonMapper.ToObject(reportData);
                    js["isReport"] = "true";
                    reportData = js.ToJson();
                    type = UserType.BuyUserNoTrack;
                }
                else
                {
                    return;
                }
            }
            else
            {
                return;
            }
            
            var local = new Wb.LitJson.JsonData();
            var key = Wb.ToolManager.Instance.GetCurrentTimeMs();
            var json = Wb.Extend.WbPlayerPrefs.GetString("ad_event_data" + type.ToString() + GetItemTag(), "");
            var obj = Wb.LitJson.JsonMapper.ToObject(reportData);
            obj["eventId"] = eventId;
            if (!obj.ContainsKey("create_ts"))
            {
                obj["create_ts"] = key;
            }
            if (json.Length == 0 || json.Equals("{}"))
            {
                local.Add(obj);
            }
            else
            {
                local = Wb.LitJson.JsonMapper.ToObject(json);
                if (local != null)  local.Add(obj);
            }

            if (local != null)
            {
                Debug.Log("DNSDK: SaveAdEvent ad_event_data local.ToJson(): " + local.ToString());
                Wb.Extend.WbPlayerPrefs.SetString("ad_event_data" + type.ToString() + GetItemTag(), local.ToString());
            }

            Wb.Extend.WbPlayerPrefs.Save();
        }

        /// <summary>
        /// 获取本地保存的广告事件
        /// </summary>
        /// <returns></returns>
        private Wb.LitJson.JsonData GetAdData(bool isLaunch, UserType type)
        {
            if (isLaunch)
            {
                var json = Wb.Extend.WbPlayerPrefs.GetString("ad_event_data" + type.ToString() + "_tmp", "{}");
                //清空缓存的广告事件
                Wb.Extend.WbPlayerPrefs.SetString("ad_event_data" + type.ToString() + "_tmp", "{}");
                Wb.Extend.WbPlayerPrefs.Save();
                Debug.Log("DNSDK: GetAdData ad_event_data" + type + "_tmp local.ToJson(): " + json);
                if (json.Length < 10) return null;
                var obj =  Wb.LitJson.JsonMapper.ToObject(json);
                return obj;
            }
            else
            {
                var json = Wb.Extend.WbPlayerPrefs.GetString("ad_event_data" + type.ToString(), "{}");
                //清空缓存的广告事件
                Wb.Extend.WbPlayerPrefs.SetString("ad_event_data" + type.ToString(), "{}");
                Wb.Extend.WbPlayerPrefs.Save();
                Debug.Log("DNSDK: GetAdData ad_event_data" + type + " local.ToJson(): " + json);
                if (json.Length < 10) return null;
                var obj =  Wb.LitJson.JsonMapper.ToObject(json);
                return obj;
            }
        }

        /// <summary>
        /// 处理缓存接口
        /// </summary>
        /// <param name="json"></param>
        /// <param name="type"></param>
        /// <param name="isReportEvent">广告event深度事件是否上报</param>
        /// <param name="isReported">普通事件是否上报</param>
        private void ReportEvent(Wb.LitJson.JsonData json, UserType type, bool isReportEvent, bool isReported)
        {
            if (json != null)
            {
                Log.Debug(Tag, "ReReportAdEvent ==== UserType: " + type + ", JSONArray count: " + json.Count);
                foreach (JsonData kvp in json)
                {
                    var reportData = kvp;
                    Log.Debug(Tag, "ReReportAdEvent ==== local ad reportData: " + reportData.ToString());
                    var eventId = reportData["eventId"].ToString();
                    Log.Debug(Tag, "ReReportAdEvent ==== local ad eventId: " + eventId);
                    var aDParam = JsonUtility.FromJson<ADParam>(reportData.ToString());
                    var user_video_ecpm = Wb.Extend.WbPlayerPrefs.GetInt("user_video_ecpm");
                    aDParam.ecpm = user_video_ecpm; //设置
                    // // 处理缓存时减去相关广告的次数，以免深度事件中重复计算
                    // var k = "wb_ad_type_" + aDParam.adType + GetItemTag();
                    // var counts = Wb.Extend.WbPlayerPrefs.GetInt(k);
                    // counts -= 1;
                    // Wb.Extend.WbPlayerPrefs.SetInt(k, counts);
                    //测试ecpm
                    
                    var testEcpm = Wb.Extend.WbPlayerPrefs.GetInt("test_ecpm", 0);
                    var js= new Wb.LitJson.JsonData
                    {
                            ["adName"] = aDParam.adName,
                            ["adPos"] = aDParam.adName,
                            ["adType"] = aDParam.adType,
                            ["adSourceType"] = aDParam.adSourceType,
                            ["adResult"] = aDParam.adResult,
                            ["ecpm"] = testEcpm != 0 ? testEcpm : aDParam.ecpm,
                            ["isPlayAgain"] = aDParam.isPlayAgain,
                            ["rewardStatus"] = aDParam.rewardStatus,
                            ["tradeId"] = aDParam.tradeId,
                            ["sid"] = aDParam.sid,
                            ["openType"] = aDParam.openType,
                            ["create_ts"] = reportData["create_ts"].ToString()
                    };
                    if (reportData.ContainsKey("isEvent"))
                    {
                        Log.Debug(Tag, "ReReportAdEvent ==== reportData isEvent: true ====== 广告event事件已上报不处理");
                        js["isEvent"] = "true";
                    }
                    Log.Debug(Tag, "ReReportAdEvent ==== reportData js: " + js.ToJson());
                    //深度事件上报同时上报延迟的普通广告事件
                    if (js.ContainsKey("isReport"))
                    {
                        //已上报过不再上报
                        Log.Debug(Tag, "ReReportAdEvent  已上报过普通事件不再上报~");
                    }
                    else
                    {
                        if (isReported)
                        {
                            Log.Debug(Tag, "ReReportAdEvent ===== 标记上报状态同时上报");
                            //TjManager.Instance.TJCustomEvent(eventId, js.ToJson(), true);
                        }
                        else
                        {
                            Log.Debug(Tag, "ReReportAdEvent ===== 未获取到用户级ecpm不上报");
                        }
                    }
                    // 上报深度事件
                    if (isReportEvent)
                    {
                        Event(eventId, js.ToJson());
                    }
                }
            }
        }

        /// <summary>
        /// 重新上报本地缓存的广告配置
        /// </summary>
        public void ReReportAdEvent()
        {
            var isBuyUser = Wb.Extend.WbPlayerPrefs.GetString("isBuyUser", "false").Equals("true");
            var isUserEcpm = Wb.Extend.WbPlayerPrefs.GetInt("isUserEcpm", 0) == 1;
            if (!isBuyUser)
            {
                Log.Debug(Tag, "ReReportAdEvent 非买量用户不处理广告缓存事件");
                return;
            }
            
            if (isBuyUser && !isUserEcpm)
            {
                Log.Debug(Tag, "ReReportAdEvent 买量用户非用户级ecpm不处理广告缓存事件");
                return;
            }

            if (IsBuyNoUserTrack())
            {
                Log.Debug(Tag, "ReReportAdEvent 买量用户非用户级ecpm有深度配置，处理缓存上报深度事件为event类型的广告事件，不上报普通广告事件");
                var json = GetAdData(true, UserType.BuyNoUserNoTrack);
                ReportEvent(json, UserType.BuyNoUserNoTrack, false, false);
                json = GetAdData(false, UserType.BuyNoUserNoTrack);
                ReportEvent(json, UserType.BuyNoUserTrack, true, false);
            }

            if (IsBuyUserNoTrack())
            {
                Log.Debug(Tag, "ReReportAdEvent 买量用户用户级ecpm没有有深度配置，处理缓存上报广告事件不处理深度事件");
                var json = GetAdData(true, UserType.BuyNoUserNoTrack);
                ReportEvent(json, UserType.BuyUserNoTrack, false, true);
                json = GetAdData(false, UserType.BuyNoUserNoTrack);
                ReportEvent(json, UserType.BuyUserNoTrack, false, true);
                
                /**********************/
                json = GetAdData(true, UserType.BuyNoUserTrack);
                ReportEvent(json, UserType.BuyUserNoTrack, false, true);
                json = GetAdData(false, UserType.BuyNoUserTrack);
                ReportEvent(json, UserType.BuyUserNoTrack, false, true);
            }

            if (IsBuyUserTrack())
            {
                Log.Debug(Tag, "ReReportAdEvent 买量用户用户级ecpm有深度配置，处理缓存上报");
                var json = GetAdData(true, UserType.BuyNoUserNoTrack);
                ReportEvent(json, UserType.BuyUserTrack, false, true);
                json = GetAdData(false, UserType.BuyNoUserNoTrack);
                ReportEvent(json, UserType.BuyUserTrack, true, true);

                /**********************/
                json = GetAdData(true, UserType.BuyNoUserTrack);
                ReportEvent(json, UserType.BuyUserTrack, false, true);
                json = GetAdData(false, UserType.BuyNoUserTrack);
                ReportEvent(json, UserType.BuyUserTrack, true, true);
                
                /**********************/
                json = GetAdData(true, UserType.BuyUserNoTrack);
                ReportEvent(json, UserType.BuyUserTrack, false, true);
                json = GetAdData(false, UserType.BuyUserNoTrack);
                ReportEvent(json, UserType.BuyUserTrack, true, true);
            }
        }

        /// <summary>
        /// 买量用户非用户级ecpm
        /// </summary>
        /// <returns></returns>
        private bool IsBuyNoUserEcpm()
        {
            //Log.Debug(Tag, "IsBuyNoUserEcpm isBuyUser = " + Wb.Extend.WbPlayerPrefs.GetString("isBuyUser", "false") + ", isUserEcpm" + Wb.Extend.WbPlayerPrefs.GetInt("isUserEcpm", 0));
            var isBuyUser = Wb.Extend.WbPlayerPrefs.GetString("isBuyUser", "false").Equals("true");
            var isUserEcpm = Wb.Extend.WbPlayerPrefs.GetInt("isUserEcpm", 0) == 1;
            return isBuyUser && !isUserEcpm;
        }
        
        /// <summary>
        /// 买量用户且用户级ecpm
        /// </summary>
        /// <returns></returns>
        private bool IsBuyUserEcpm()
        {
            //Log.Debug(Tag, "IsBuyUserEcpm isBuyUser = " + Wb.Extend.WbPlayerPrefs.GetString("isBuyUser", "false") + ", isUserEcpm = " + Wb.Extend.WbPlayerPrefs.GetInt("isUserEcpm", 0));
            var isBuyUser = Wb.Extend.WbPlayerPrefs.GetString("isBuyUser", "false").Equals("true");
            var isUserEcpm = Wb.Extend.WbPlayerPrefs.GetInt("isUserEcpm", 0) == 1;
            return isBuyUser && isUserEcpm;
        }
        
        /// <summary>
        /// 买量用户非用户级ecpm且是广告事件
        /// </summary>
        /// <returns></returns>
        public bool IsBuyNoUserEcpmAndAdEvent(string eventId)
        {
            //Log.Debug(Tag, "IsBuyNoUserEcpmAndAdEvent isBuyUser = " + Wb.Extend.WbPlayerPrefs.GetString("isBuyUser", "false") + ", isUserEcpm = " + Wb.Extend.WbPlayerPrefs.GetInt("isUserEcpm", 0));
            var isBuyUser = Wb.Extend.WbPlayerPrefs.GetString("isBuyUser", "false").Equals("true");
            var isUserEcpm = Wb.Extend.WbPlayerPrefs.GetInt("isUserEcpm", 0) == 1;
            if (isBuyUser && !isUserEcpm && eventId.StartsWith("ad_"))
            {
                return true;
            }
            return false;
        }

        /// <summary>
        /// 买量用户非用户级ecpm无深度配置
        /// </summary>
        /// <returns></returns>
        public bool IsBuyNoUserNoTrack()
        {
            if (IsBuyNoUserEcpm() && MiniDY.Common.trackStatus > 0)
            {
                return true;
            }
            return false;
        }

        /// <summary>
        /// 买量用户非用户级ecpm有深度配置
        /// </summary>
        /// <returns></returns>
        public bool IsBuyNoUserTrack()
        {
            if (IsBuyNoUserEcpm() && MiniDY.Common.trackStatus < 0)
            {
                return true;
            }
            return false;
        }
        
        /// <summary>
        /// 买量用户用户级ecpm无深度配置
        /// </summary>
        /// <returns></returns>
        public bool IsBuyUserNoTrack()
        {
            if (IsBuyUserEcpm() && MiniDY.Common.trackStatus > 0)
            {
                return true;
            }
            return false;
        }
        
        /// <summary>
        /// 买量用户用户级ecpm有深度配置
        /// </summary>
        /// <returns></returns>
        public bool IsBuyUserTrack()
        {
            if (IsBuyUserEcpm() && MiniDY.Common.trackStatus < 0)
            {
                return true;
            }
            return false;
        }
        
        /// <summary>
        /// 请求获取投放账户
        /// </summary>
        public void RequestByAccount()
        {
            Log.Debug(Tag, "RequestByAccount 请求获取投放账户");
            var activeQuery = Wb.Extend.WbPlayerPrefs.GetString("active_query", "");
            var query = ToolManager.Instance.StringToDic(activeQuery);
            if (query != null && query.Count == 0) {
#if DY_MINI_GAME
                var option = StarkSDK.s_ContainerEnv.GetLaunchOptionsSync();
                if (option != null && option.Query != null)
                {
                    if (Data.mQuery != null && Data.mQuery.Count > 0)
                    {
                        foreach (KeyValuePair<string, string> kv in Data.mQuery)
                        {
                            if (kv.Value != null)
                            {
                                if(!option.Query.ContainsKey(kv.Key))
                                {
                                    option.Query.Add(kv.Key, kv.Value);
                                }
                            }
                        }
                    }
                    query = option.Query;
                }
#elif KS_MINI_GAME
                var option = KSConfig.kSOutLaunchOption;
                if (option != null && option.query != null)
                {
                    if (Data.mQuery != null && Data.mQuery.Count > 0)
                    {
                        foreach (KeyValuePair<string, string> kv in Data.mQuery)
                        {
                            if (kv.Value != null)
                            {
                                if(!option.query.ContainsKey(kv.Key))
                                {
                                    option.query.Add(kv.Key, kv.Value);
                                }
                            }
                        }
                    }
                    query = option.query;
                }
#endif
            }
            
            var qy = new Wb.LitJson.JsonData();
            foreach (var p in query)
            {
                qy[p.Key] = p.Value;
            }
            var value = new Wb.LitJson.JsonData
            {
                ["provider"] = Data.provider,
                ["openid"] = Data.openid
            };
            if (query.Count > 0)
            {
                value["query"] = qy;
            }
            Log.Debug(Tag, "请求获取投放账户 json ===== " + value.ToJson());
            TjManager.Instance.TJCustomEvent("sdk_b_ch_req");
            var qCount = Wb.Extend.WbPlayerPrefs.GetInt("qCount", 0);
            qCount += 1;
            Wb.Extend.WbPlayerPrefs.SetInt("qCount", qCount);
            ToolManager.Instance.HttpStreamRequest(MiniDY.Url.Account, value.ToJson(), "a",
                response =>
                {
                    TjManager.Instance.TJCustomEvent("sdk_b_ch_resp");
                    Log.Debug(Tag, "获取投放账户请求返回 response = " + response);
                    var json = Wb.LitJson.JsonMapper.ToObject(response);
                    if (json.ContainsKey("ret"))
                    {
                        if (json["ret"].ToString() == "0")
                        {
                            Log.Debug(Tag, "请求获取投放账户成功 ret = 0" );
                            if (json.ContainsKey("msg"))
                            {
                                var _query = json["msg"].ToString();
                                if (_query.Contains("account"))
                                {
                                    qCount = Wb.Extend.WbPlayerPrefs.GetInt("qCount", 0);
                                    Log.Debug(Tag, "将请求的account数据保存到本地~");
                                    Wb.Extend.WbPlayerPrefs.SetString("request_query", _query);
                                    Wb.Extend.WbPlayerPrefs.Save();
                                    
                                    var js = Wb.LitJson.JsonMapper.ToObject(_query);
                                    var dic = new Dictionary<string, string>();
                                    dic.Add("account", "" + js["account"]);
                                    dic.Add("queryTimes", "" + qCount);
                                    if (js.ContainsKey("campaignId"))
                                    {
                                        dic.Add("campaignId", "" + js["campaignId"]);
                                    }
                                    TjManager.Instance.TJCustomEvent("sdk_b_ch_finish", dic);
                                }
                                GetTrackConfig(_query);
                            }
                            else
                            {
                                TjManager.Instance.TJCustomEvent("sdk_b_ch_resp_fail", new Dictionary<string, string>
                                {
                                    {"errcode", "1001"},
                                    {"reason", "请求获取投放账户失败，msg为空"}
                                });
                                Log.Debug(Tag, "请求获取投放账户失败，msg为空");
                                GetTrackConfig();
                            }
                        } 
                        else if (json["ret"].ToString() == "1")
                        {
                            Log.Debug(Tag, "请求获取投放账户失败 ret = 1" );
                            TjManager.Instance.TJCustomEvent("sdk_b_ch_resp_fail", new Dictionary<string, string>
                            {
                                {"errcode", "1"},
                                {"reason", "请求参数query和openid为空"}
                            });
                            Log.Debug(Tag, "请求获取投放账户失败， openid为空");
                            GetTrackConfig();
                        }
                        else if (json["ret"].ToString() == "1002")
                        {
                            Log.Debug(Tag, "请求获取投放账户失败 ret = 1002" );
                            TjManager.Instance.TJCustomEvent("sdk_b_ch_resp_fail", new Dictionary<string, string>
                            {
                                {"errcode", "1002"},
                                {"reason", "请求内容为空"}
                            });
                            Log.Debug(Tag, "请求获取投放账户失败， 请求内容为空");
                            GetTrackConfig();
                        }
                        else if (json["ret"].ToString() == "-1")
                        {
                            Log.Debug(Tag, "请求获取投放账户失败 ret = -1" );
                            TjManager.Instance.TJCustomEvent("sdk_b_ch_resp_fail", new Dictionary<string, string>
                            {
                                {"errcode", "-1"},
                                {"reason", "服务端解析异常"}
                            });
                            Log.Debug(Tag, "请求获取投放账户失败， 服务端解析异常");
                            GetTrackConfig();
                        }
                    }
                    else
                    {
                        TjManager.Instance.TJCustomEvent("sdk_b_ch_resp_fail", new Dictionary<string, string>
                        {
                            {"errcode", "-1"},
                            {"reason", "服务端解析异常"}
                        });
                        Log.Debug(Tag, "请求获取投放账户失败");
                        GetTrackConfig();
                    }
                },
                errMsg =>
                {
                    TjManager.Instance.TJCustomEvent("sdk_b_ch_resp_fail", new Dictionary<string, string>
                    {
                        {"errcode", "-1"},
                        {"reason", "net error"}
                    });
                    Log.Debug(Tag, "请求获取投放账户失败 errMsg = " + errMsg);
                    GetTrackConfig();
                });
        }
    }
}