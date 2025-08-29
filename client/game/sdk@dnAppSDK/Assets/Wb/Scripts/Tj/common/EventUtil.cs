#if DY_MINI_GAME
using StarkSDKSpace;
using StarkSDKSpace.UNBridgeLib.LitJson;
using System;
using System.Collections.Generic;
using UnityEngine;

namespace Wb
{
    public class  EventUtil
    {
        [Serializable]
        public class Item
        {
            /// <summary>
            /// 
            /// </summary>
            public int adType = -1;
            /// <summary>
            /// 
            /// </summary>
            public string buy_act = "";
            /// <summary>
            /// 
            /// </summary>
            public string buy_id = "";
            /// <summary>
            /// 
            /// </summary>
            public int ecpmValue = -1;
            /// <summary>
            /// 
            /// </summary>
            public int eventType = -1;
            /// <summary>
            /// 
            /// </summary>
            public string id = "";
            /// <summary>
            /// 
            /// </summary>
            public int loop = -1;
            /// <summary>
            /// 
            /// </summary>
            public int rate = -1;
            /// <summary>
            /// 
            /// </summary>
            public int times = -1;
            /// <summary>
            /// 
            /// </summary>
            public string @event = "";
            /// <summary>
            /// 
            /// </summary>
            public int timeType = -1;

            public int ecpmType = -1;

            public int checkTimes = 0;

            public override string ToString() => JsonUtility.ToJson(this);
        }

        [Serializable]
        public class Track
        {
            /// <summary>
            /// 
            /// </summary>
            public List<Item> data = null;
            /// <summary>
            /// 
            /// </summary>
            public string errmsg = "";
            /// <summary>
            /// 
            /// </summary>
            public int error = -1;
            /// <summary>
            /// 
            /// </summary>
            public string md5 = "";

            public override string ToString() => JsonUtility.ToJson(this);
        }

        private const string Tag = "DNSDK: EventUtil ";
        private const string ReYunUrl = "https://cfg.vigame.cn/v4/reyunCfg";
        private readonly Dictionary<int, List<Item>> _hashMap = new Dictionary<int, List<Item>>();
        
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
            if (PlayerPrefs.GetString("launch_date", "").Length <= 0)
            {
                PlayerPrefs.SetString("launch_date", GetStrDate());
            }

            if (PlayerPrefs.GetString("reyun_launch_time", "").Length <= 0)
            {
                PlayerPrefs.SetString("reyun_launch_time", "" + TimeUtils.GetCurrentTimeMs());
            }

            //初始化
            for (var i = 0; i < 7; i++)
            {
                _hashMap.Add(i, new List<Item>());
            }
            GetTrackConfig();
        }

        /// <summary>
        /// base64 加密
        /// </summary>
        /// <param name="plainText"></param>
        /// <returns></returns>
        private string Base64Encode(string plainText)
        {
            var plainTextBytes = System.Text.Encoding.UTF8.GetBytes(plainText);
            return Convert.ToBase64String(plainTextBytes);
        }

        /// <summary>
        /// 获取深度上报事件配置
        /// </summary>
        private void GetTrackConfig()
        {
            var buyAccount = PlayerPrefs.GetString("dnsdkBuyAccount", "");
            var buyChannel = PlayerPrefs.GetString("dnsdkBuyChannel", "");
            Debug.Log(Tag + "buyAccount = " + buyAccount);
            Debug.Log(Tag + "buyChannel = " + buyChannel);
            var local = PlayerPrefs.GetString("dnsdkTrackConfig", "");
            if (!string.IsNullOrWhiteSpace(local))
            {
                Debug.Log(Tag + "深度上报事件，使用本地数据初始化！");
                var config = JsonUtility.FromJson<Track>(local);
                ParseConfig(config);
            }
            else
            {
                Action<bool, Track> callBack = (flag, data) => {
                    if (flag && data != null && data.errmsg == "success" && data.data != null && data.data.Count > 0)
                    {
                        if (!string.IsNullOrWhiteSpace(buyAccount))
                        {
                            // 保存投放账户不为空时的配置，并进行上报
                            PlayerPrefs.SetString("dnsdkTrackConfig", data.ToString());
                        }
                        ParseConfig(data);
                    }
                    else
                    {
                        Debug.Log(Tag + "深度上报事件网络获取失败！");
                    }
                };

                var json = new JsonData
                {
                    ["appid"] = Data.appid,
                    ["pid"] = Data.appid,
                    ["cha"] = Data.channel,
                    ["buy_id"] = buyChannel,
                    ["buy_act"] = buyAccount
                };
                var jsonStr = json.ToJson();
                Debug.Log(Tag + "请求网络获取深度上报事件配置 json = " + jsonStr);
                ToolManager.Instance.HttpRequest(ReYunUrl, "value=" + Base64Encode(jsonStr),
                    response =>
                    {
                        Debug.Log(Tag + "深度上报事件请求返回 response = " + response);
                        var jsonData = JsonMapper.ToObject(response);
                        if (jsonData.ContainsKey("errmsg") && jsonData["errmsg"].Equals("success"))
                        {
                            Debug.Log(Tag + "请求网络获取深度上报事件配置成功");
                            var config = JsonUtility.FromJson<Track>(response);
                            callBack(true, config);
                        }
                        else
                        {
                            Debug.Log(Tag + "请求网络获取深度上报事件配置失败");
                            callBack(false, null);
                        }
                    },
                    errMsg =>
                    {
                        Debug.Log(Tag + "请求网络获取深度上报事件配置失败 errMsg = " + errMsg);
                        callBack(false, null);
                    }
                );
            }
        }

        private void ParseConfig(Track data)
        {
            var launchFirst = false;
            foreach (var ele in data.data)
            {
                Debug.Log(Tag + "event = " + ele.@event);
                if (ele.@event == "launch" && ele.eventType == TrackDef.EVENT_TYPE_TIME && ele.times == 0) 
                {
                    launchFirst = true;
                } 
                else 
                {
                    _hashMap[ele.eventType].Add(ele);
                }
            }
            FixEvents();
            if (launchFirst)
            {
                //激活进行上报
                Report("launch", null);
            }
        }

        /// <summary>
        /// 对events做修正，剔除不能上报的
        /// </summary>
        private void FixEvents()
        {
            for (var index = 0; index <= 6; index++)
            {
                var element = _hashMap[index];
                if (element == null || element.Count <= 0) continue;
                //删除不需要上报的事件
                for (var i = element.Count - 1; i > 0; i--)
                {
                    var ele = element[i];
                    var key = "track_type_" + ele.@event;
                    var counts = PlayerPrefs.GetInt(key, 0);
                    switch (ele.loop)
                    {
                        case TrackDef.LOOP_FIRST_DAY_ONCE when (counts > 0 || !IsLaunchDay()):
                        case TrackDef.LOOP_ONCE when counts > 0:
                        case TrackDef.LOOP_FIRST_DAY when !IsLaunchDay():
                            element.RemoveAt(i);
                            break;
                        default:
                        {
                            if (ele.timeType == TrackDef.TIME_TYPE_DAY_TOTAL && !IsLaunchDay())
                            {
                                element.RemoveAt(i);
                            }
                            break;
                        }
                    }
                }
            }
        }

        private void Report(string eventId, ADParam aDParam)
        {
            var val = aDParam == null ? "" : aDParam.ToString();
            Debug.Log(Tag + "eventId : " + eventId + "  reportValue ：" + val);
            TjManager.Instance.TjSendTrackingEvent(eventId, val);
        }

        /// <summary>
        /// 过滤广告事件
        /// </summary>
        /// <param name="eventId"></param>
        /// <param name="json"></param>
        public void TrackEvent(string eventId, string json)
        {
            Debug.Log(Tag + $"TrackEvent eventId = {eventId}  json = {json}");
            // 广告事件不是这种方式的直接返回
            if (!eventId.StartsWith("ad_") || !eventId.EndsWith("_showed") || _hashMap.Count == 0) {
                Debug.Log(Tag + $"TrackEvent Count = {_hashMap.Count}");
                return;
            }

            CheckAd(json);
        }

        /// <summary>
        /// 检查广告类型
        /// </summary>
        /// <param name="json"></param>
        private void CheckAd(string json)
        {
            // {"ecpm":13000,"sid":"weixin_video_38734_sptest","adPos":"home_mfzs","adSourceType":"video"}
            if (string.IsNullOrWhiteSpace(json))
            {
                return;
            }
            var val = JsonUtility.FromJson<ADParam>(json);
            var type = val.adSourceType;
            var adType = -1;
            if (type.IndexOf("plaque", StringComparison.Ordinal) != -1)
            {
                adType = TrackDef.AD_TYPE_PLAQUE;
            }
            else if (type.IndexOf("splash", StringComparison.Ordinal) != -1)
            {
                adType = TrackDef.AD_TYPE_SPLASH;
            }
            else if (type.IndexOf("banner", StringComparison.Ordinal) != -1)
            {
                adType = TrackDef.AD_TYPE_BANNER;
            }
            else if (type.IndexOf("video", StringComparison.Ordinal) != -1 && type.IndexOf("minivideo", StringComparison.Ordinal) == -1)
            {
                adType = TrackDef.AD_TYPE_VIDEO;
            }
            else if (type.IndexOf("msg", StringComparison.Ordinal) != -1 || type.IndexOf("yuans", StringComparison.Ordinal) != -1)
            {
                adType = TrackDef.AD_TYPE_MSG;
            }
            else if (type.IndexOf("icon", StringComparison.Ordinal) != -1 || type.IndexOf("minivideo", StringComparison.Ordinal) != -1)
            {
                adType = TrackDef.AD_TYPE_ICON;
            }
            if (adType == -1)
            {
                Debug.Log(Tag + "adType is error ,type is " + type);
                return;
            }
            Debug.Log(Tag + "checkAd");
            
            // 记录某种类型广告展示的次数
            var key = "wb_ad_type_" + adType;
            var counts = PlayerPrefs.GetInt(key, 0);
            counts += 1;
            
            // 保存各类型广告的 ecpm总值和次数   start
            var ecpm = 0;
            if (val.ecpm > 0) {
                ecpm = val.ecpm;
            }
            var type_total_counts_key = "type_" + adType + "_total_counts";
            var type_total_ecpm_counts_key = "type_" + adType + "_total_ecpm_counts";
            var type_total_counts = PlayerPrefs.GetInt(type_total_counts_key, 0);
            var type_total_ecpm_counts = PlayerPrefs.GetInt(type_total_ecpm_counts_key, 0);
            type_total_counts++;
            type_total_ecpm_counts += ecpm;
            PlayerPrefs.SetInt(type_total_counts_key, type_total_counts);
            PlayerPrefs.SetInt(type_total_ecpm_counts_key, type_total_ecpm_counts);
            // 保存各类型广告的 ecpm总值和次数  end
            // 保存ecpm总值  start
            if (adType != TrackDef.AD_TYPE_BANNER) {
                var totalEcpm = PlayerPrefs.GetInt("total_arpu", 0);
                totalEcpm += ecpm;
                PlayerPrefs.SetInt("total_arpu", totalEcpm);
            }
            // 保存ecpm总值  end
            PlayerPrefs.SetInt(key, counts);
            CheckArpu(val);
            CheckADEvent(adType, counts, val);
            CheckEcpm(adType, val);
        }
        
        /// <summary>
        /// Arpu上报
        /// </summary>
        /// <param name="aDParam"></param>
        private void CheckArpu(ADParam aDParam)
        {
            if (aDParam == null) {
                return;
            }
            Debug.Log(Tag + "CheckArpu");
            var totalEcpm = PlayerPrefs.GetInt("total_arpu", 0);
            var arpuEvents = _hashMap[TrackDef.EVENT_TYPE_ARPU];
            if (arpuEvents != null && arpuEvents.Count > 0) {
                arpuEvents.ForEach(e => {
                    if (totalEcpm >= e.ecpmValue) {
                        CheckLoop(e.@event, e.loop, e.rate, aDParam);
                    }
                });
            }
        }
        /// <summary>
        /// 广告event类型的事件
        /// </summary>
        /// <param name="adType">广告类型</param>
        /// <param name="counts">该类型广告展示的次数</param>
        /// <param name="aDParam">上报数据</param>
        private void CheckADEvent(int adType, int counts, ADParam aDParam)
        {
            Debug.Log(Tag + "CheckADEvent");
            var element = _hashMap[TrackDef.EVENT_TYPE_EVENT];
            if (element != null && element.Count > 0)
            {
                element.ForEach(e => {
                    if (adType == e.adType)
                    {
                        if (counts >= e.times)
                        {
                            CheckLoop(e.@event, e.loop, e.rate, aDParam);
                        }
                    }
                });
            }
        }
        /// <summary>
        /// Ecpm上报
        /// </summary>
        /// <param name="adType"></param>
        /// <param name="val"></param>
        private void CheckEcpm(int adType, ADParam val)
        {
            Debug.Log(Tag + "CheckEcpm");
            var ecpmEvents = _hashMap[TrackDef.EVENT_TYPE_ECPM];
            if (ecpmEvents != null && ecpmEvents.Count > 0)
            {
                ecpmEvents.ForEach(e =>
                {
                    if (adType == e.adType)
                    {
                        if (val.ecpm > 0)
                        {
                            var ecpm = val.ecpm;
                            var totalCounts = PlayerPrefs.GetInt(e.@event + "_counts", 0);
                            totalCounts++;
                            PlayerPrefs.SetInt(e.@event + "_counts", totalCounts);
                            switch (e.ecpmType) {
                                case TrackDef.ECPM_TYPE_EVERY_VALUE:
                                    if (ecpm >= e.ecpmValue) {
                                        var any_counts = PlayerPrefs.GetInt(e.@event + "_ecpm_counts", 0);
                                        if (any_counts >= 0) {
                                            any_counts++;
                                            PlayerPrefs.SetInt(e.@event + "_ecpm_counts", any_counts);
                                            if (any_counts >= e.times) {
                                                CheckLoop(e.@event, e.loop, e.rate, val);
                                            }
                                        }
                                    } else {
                                        PlayerPrefs.SetInt(e.@event + "_ecpm_counts", -1);
                                        PlayerPrefs.SetInt(e.@event, 1);//设置此值后下次
                                    }
                                    break;

                                case TrackDef.ECPM_TYPE_ANY_TIMES: 
                                    if (ecpm >= e.ecpmValue) {
                                        var any_counts = PlayerPrefs.GetInt(e.@event + "_any_counts", 0);
                                        any_counts++;
                                        PlayerPrefs.SetInt(e.@event + "_any_counts", any_counts);
                                        if (any_counts >= e.times) {
                                            CheckLoop(e.@event, e.loop, e.rate, val);
                                        }
                                    }
                                    break;

                                case TrackDef.ECPM_TYPE_AVGRAGE_VALUE: 
                                    Debug.Log(Tag + "checkEcpm     totalCounts = " + totalCounts + " ,getTimes = " + e.times);
                                    if (totalCounts <= e.times) {
                                        var totalEcpm = PlayerPrefs.GetInt(e.@event + "_ecpm", 0);
                                        totalEcpm += ecpm;
                                        Debug.Log(Tag + "checkEcpm   AVGRAGE   totalEcpm = "
                                                      + totalEcpm + " totalCounts = "
                                                      + totalCounts + " times = " + e.times
                                                      + " ,getEcpmValue = " + e.ecpmValue);
                                        PlayerPrefs.SetInt(e.@event + "_ecpm", totalEcpm);
                                        if (totalEcpm * 1.0 / e.times >= e.ecpmValue) {
                                            CheckLoop(e.@event, e.loop, e.rate, val);
                                        }
                                    }
                                    break;
                                
                                case TrackDef.ECPM_TYPE_TOTAL_VALUE: {
                                        var totalEcpm = PlayerPrefs.GetInt(e.@event + "_ecpm", 0);
                                        totalEcpm += ecpm;
                                        PlayerPrefs.SetInt(e.@event + "_ecpm", totalEcpm);
                                        if (totalEcpm >= e.ecpmValue) {
                                            CheckLoop(e.@event, e.loop, e.rate, val);
                                        }
                                    }
                                    break;
                                
                                case TrackDef.ECPM_TYPE_COUNTS_EVERY_VALUE: {
                                        var any_counts = PlayerPrefs.GetInt(e.@event + "_ecpm_counts", 0);
                                        if (ecpm >= e.ecpmValue) {
                                            if (any_counts >= 0) {
                                                any_counts++;
                                                PlayerPrefs.SetInt(e.@event + "_ecpm_counts", any_counts);
                                                Debug.Log(Tag + "checkEcpm     any_counts = " + any_counts + " ,times " + e.times);
                                                if (any_counts >= e.times && totalCounts >= e.checkTimes) {
                                                    CheckLoop(e.@event, e.loop, e.rate, val);
                                                }
                                            }
                                        } else if (any_counts >= e.times) {
                                            if (totalCounts >= e.checkTimes) {
                                                CheckLoop(e.@event, e.loop, e.rate, val);
                                            }
                                        } else {
                                            PlayerPrefs.SetInt(e.@event + "_ecpm_counts", -1);
                                        }
                                    }
                                    break;
                                
                                case TrackDef.ECPM_TYPE_COUNTS_ANY_TIMES: {
                                        var any_counts = PlayerPrefs.GetInt(e.@event + "_any_counts", 0);
                                        if (ecpm >= e.ecpmValue) {
                                            any_counts++;
                                            PlayerPrefs.SetInt(e.@event + "_any_counts", any_counts);
                                        }
                                        if (any_counts >= e.times && totalCounts >= e.checkTimes) {
                                            CheckLoop(e.@event, e.loop, e.rate, val);
                                        }
                                    }
                                    break;
                                
                                case TrackDef.ECPM_TYPE_COUNTS_AVGRAGE_VALUE: {
                                        var totalEcpm = PlayerPrefs.GetInt(e.@event + "_ecpm", 0);
                                        if (totalCounts <= e.times) {
                                            totalEcpm += ecpm;
                                            Debug.Log(Tag + "checkECPM   _COUNTS_AVGRAGE  totalEcpm = "
                                                          + totalEcpm + " totalCounts = "
                                                          + totalCounts + " times = " + e.times);
                                            PlayerPrefs.SetInt(e.@event + "_ecpm", totalEcpm);
                                        }
                                        if (totalCounts >= e.checkTimes &&
                                                totalEcpm * 1.0 / e.times >= e.ecpmValue) {
                                            CheckLoop(e.@event, e.loop, e.rate, val);
                                        }
                                    }
                                    break;

                                case TrackDef.ECPM_TYPE_COUNTS_TOTAL_VALUE: {
                                        var totalEcpm = PlayerPrefs.GetInt(e.@event + "_ecpm", 0);
                                        totalEcpm += ecpm;
                                        PlayerPrefs.SetInt(e.@event + "_ecpm", totalEcpm);
                                        if (totalCounts >= e.checkTimes &&
                                                totalEcpm >= e.ecpmValue) {
                                            CheckLoop(e.@event, e.loop, e.rate, val);
                                        }
                                    }
                                    break;
                                
                                default:
                                    break;
                            }
                        }
                    }
                });
            }
        }

        /// <summary>
        /// 检测是否可重复上报并上报
        /// </summary>
        /// <param name="eventId">事件event</param>
        /// <param name="loopType">loop类型</param>
        /// <param name="rate">上报几率</param>
        /// <param name="aDParam">上报事件内容</param>
        private void CheckLoop(string eventId, int loopType, int rate, ADParam aDParam)
        {
            var rd = new System.Random();
            var key = "track_type_" + eventId;
            var counts = PlayerPrefs.GetInt(key, 0);
            var reportEnable = false;
            switch (loopType)
            {
                case TrackDef.LOOP_FOREVER:
                {
                    if (rate <= 0 || rate >= 100 || (rd.Next(0, 1) * 100 <= rate)) {
                        reportEnable = true;
                    }

                    break;
                }
                case TrackDef.LOOP_FIRST_DAY when IsLaunchDay():
                {
                    if (rate <= 0 || rate >= 100 || (rd.Next(0, 1) * 100 <= rate))
                    {
                        reportEnable = true;
                    }

                    break;
                }
                case TrackDef.LOOP_FIRST_DAY_ONCE when counts == 0 && IsLaunchDay():
                {
                    if (rate <= 0 || rate >= 100 || (rd.Next(0, 1) * 100 <= rate))
                    {
                        reportEnable = true;
                    }
                    PlayerPrefs.SetInt(key, counts + 1);
                    break;
                }
                case TrackDef.LOOP_ONCE when counts == 0:
                {
                    if (rate <= 0 || rate >= 100 || (rd.Next(0, 1) * 100 <= rate))
                    {
                        reportEnable = true;
                    }
                    PlayerPrefs.SetInt(key, counts + 1);
                    break;
                }
                case TrackDef.LOOP_24_FIRST when Is24Hours() && counts == 0:
                {
                    if (rate <= 0 || rate >= 100 || (rd.Next(0, 1) * 100 <= rate))
                    {
                        reportEnable = true;
                    }
                    PlayerPrefs.SetInt(key, counts + 1);
                    break;
                }
                case TrackDef.LOOP_24_FOREVER when Is24Hours():
                {
                    if (rate <= 0 || rate >= 100 || (rd.Next(0, 1) * 100 <= rate))
                    {
                        reportEnable = true;
                    }

                    break;
                }
            }

            if (reportEnable)
            {
                var dic = new Dictionary<string, string>();
                if (aDParam != null)
                {
                    // {"ecpm":13000,"sid":"weixin_video_38734_sptest","adPos":"home_mfzs","adSourceType":"video"}
                    var type = aDParam.adSourceType;
                    var key_param1 = "";
                    var key_param2 = "";
                    var ad_type = 0;
                    if (type.IndexOf("plaque", StringComparison.Ordinal) != -1) {
                        key_param1 = "param3";
                        key_param2 = "param4";
                        ad_type = TrackDef.AD_TYPE_PLAQUE;
                    } else if (type.IndexOf("splash", StringComparison.Ordinal) != -1) {
                        key_param2 = "param6";
                        ad_type = TrackDef.AD_TYPE_SPLASH;
                    } else if (type.IndexOf("video", StringComparison.Ordinal) != -1 && type.IndexOf("minivideo", StringComparison.Ordinal) == -1) {
                        key_param1 = "param1";
                        key_param2 = "param2";
                        ad_type = TrackDef.AD_TYPE_VIDEO;
                    } else if (type.IndexOf("msg", StringComparison.Ordinal) != -1 || type.IndexOf("yuans", StringComparison.Ordinal) != -1) {
                        key_param1 = "param7";
                        key_param2 = "param8";
                        ad_type = TrackDef.AD_TYPE_MSG;
                    }
                    if (key_param1.Length > 0) {
                        // map[key_param1] = "" + PlayerPrefs.GetInt("wb_ad_type_" + ad_type, 0);
                        dic.Add(key_param1, "" + PlayerPrefs.GetInt("wb_ad_type_" + ad_type, 0));
                    }
                    if (key_param2.Length > 0) {
                        var type_total_counts_key = "type_" + ad_type + "_total_counts";
                        var type_total_ecpm_counts_key = "type_" + ad_type + "_total_ecpm_counts";
                        var type_total_counts = PlayerPrefs.GetInt(type_total_counts_key, 0);
                        var type_total_ecpm_counts = PlayerPrefs.GetInt(type_total_ecpm_counts_key, 0);
                        if (type_total_counts != 0) {
                            // map[key_param2] = "" + (type_total_ecpm_counts * 1.0f / type_total_counts);
                            dic.Add(key_param2, "" + (type_total_ecpm_counts * 1.0f / type_total_counts));
                        } else {
                            // map[key_param2] = "0";
                            dic.Add(key_param2, "0");
                        }
                    }
                    var totalEcpm = PlayerPrefs.GetInt("total_arpu", 0);
                    // map["param5"] = "" + totalEcpm / 1000;
                    dic.Add("param5", "" + totalEcpm / 1000);
                    Report(eventId, aDParam);
                }
            }
        }

        /// <summary>
        /// 是否是安装当天
        /// </summary>
        private bool IsLaunchDay()
        {
            var date = PlayerPrefs.GetString("launch_date", "");
            var cur = GetStrDate();
            return (date == cur);
        }

        private string GetStrDate()
        {
            return DateTime.Now.ToString("yyyy-MM-dd");
        }

        /// <summary>
        /// 是否在24小时内
        /// </summary>
        /// <returns>bool</returns>
        private bool Is24Hours()
        {
            const int hour24 = 24 * 60 * 60 * 1000;
            var saveTime = long.Parse(PlayerPrefs.GetString("reyun_launch_time", "0"));
            var subTime = TimeUtils.GetCurrentTimeMs() - saveTime;
            return subTime > 0 && subTime <= hour24;
        }
    }
}

#endif