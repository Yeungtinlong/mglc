#if KS_MINI_GAME

using System;
using UnityEngine;
using System.Collections.Generic;
using Wb.Extend;

namespace Wb
{
    public class ADKs : ADBase
    {
        private const string Tag = "AD";

        private Dictionary<string, AdPositions> m_adPositions = new Dictionary<string, AdPositions>();
        //处理的广告配置
        private Dictionary<string, Placements> m_placements = null;
        //原始的广告配置
        private AdConfig m_adConfig = null;
        //视频广告时间间隔
        private long m_videoInterval = 0;
        //插屏广告时间间隔
        private long m_plaqueInterval = 0;
        //处理的广告配置
        private Dictionary<string, Placements> m_adData = null;
        //banner数据
        private Placements m_bannerConfig = null;
        
        public bool isLoadFail = false;

        [Serializable]
        public class Strategys : ICloneable
        {
            public List<int> rates = null;
            public string type = "";
            public int clicklimit = 0;
            public List<string> sids = null;
            public int automodel = 0;
            public int delay = 0;
            public int loadmodel = 0;
            public int ltInterval = 0;
            public int bidmodel = 0;
            public string loop = "";
            public string name = "";
            public int interval = 0;
            public int loadmax = 1;
            public string model = "";
            public int clickmax = 0;
            public int floor = 0;
            public string strategy = "";
            public string adpos_type = "";
            public string ishigh = "";
            public int showmax = 0;

            public object Clone()
            {
                return MemberwiseClone();
            }

            public override string ToString() => JsonUtility.ToJson(this);
        }

        [Serializable]
        public class Limit
        {
            public string banner = "";
            public string plaqueInterval = "";
            public string videoInterval = "";
            public override string ToString() => JsonUtility.ToJson(this);
            public object Clone()
            {
                return MemberwiseClone();
            }
        }

        [Serializable]
        public class AdSource
        {
            public string code = "";
            public int ecpm = 0;
            public string type = "";
            public string sid = "";
            public int loadmax = 1;
            public override string ToString() => JsonUtility.ToJson(this);
        }

        [Serializable]
        public class ExtraParam
        {
            public int autoInterval = 0;
            public int xdelay = 0;
            public int startLv = 0;
            public int lvInterval = -1;
            public int endLv = -1;
            public override string ToString() => JsonUtility.ToJson(this);
        }

        [Serializable]
        public class AdPositions
        {
            public int rate = 0;
            public ExtraParam extraparam = null;
            public string name = "";
            public string strategy = "";
            public int startLv = 0;
            public int lvInterval = -1;
            public int endLv = 0;
            public override string ToString() => JsonUtility.ToJson(this);
        }

        [Serializable]
        public class AdConfig
        {
            public int code = 0;
            public List<Strategys> strategys = null;
            public Limit limit = null;
            public List<AdSource> adSource = null;
            public string message = "";
            public List<AdPositions> adPositions = null;
            public string md5 = "";
            public int user_option = 0; // 1用户级 0非用户
            public int ad_interval = 300; // 单位秒
            public int user_video_ecpm = 0; // video用户级ecpm
            public int user_plaque_ecpm = 0; // plaque用户级ecpm
            public override string ToString() => JsonUtility.ToJson(this);
        }

        [Serializable]
        public class Placements
        {
            public List<AdSource> placements = null;
            public List<int> rates = null;
            public string name = "";
            public int interval = -1;
            public string model = "";
            public int loadmax = 1;
            public override string ToString() => JsonUtility.ToJson(this);
        }
        
        private void InitPositionConfig(AdConfig adConfig)
        {
            foreach (var item in adConfig.adPositions)
            {
                AdPositions tmp = new AdPositions
                {
                    name = item.name,
                    strategy = item.strategy,
                    startLv = item.extraparam.startLv,
                    lvInterval = item.extraparam.lvInterval,
                    endLv = item.extraparam.endLv
                };
                m_adPositions[item.name] = tmp;
            }
        }
        
        private Dictionary<string, Placements> LoadAdConfig(AdConfig adConfig)
        {
            Log.Debug(Tag, "LoadAdConfig ========== InitPositionConfig begin");
            InitPositionConfig(adConfig);
            Log.Debug(Tag, "LoadAdConfig ========== InitPositionConfig end");
            Dictionary<string, AdSource> tempPlacements = new Dictionary<string, AdSource>();
            foreach (var item in adConfig.adSource)
            {
                Log.Debug(Tag, "item = " + item);
                tempPlacements.Add(item.sid, item);

                if (item.type.Equals("video"))
                {
                    m_adConfig.user_video_ecpm = item.ecpm;
                }
                
                if (item.type.Equals("plaque"))
                {
                    m_adConfig.user_plaque_ecpm = item.ecpm;
                }
                
                if (item.ecpm <= 0)
                {
                    Log.Debug(Tag, "item.ecpm 加载失败了 = " + item.ecpm);
                    isLoadFail = true;
                }
            }
            
            Dictionary<string, Placements> placements = new Dictionary<string, Placements>();
            foreach (var element in adConfig.strategys)
            {
                List<AdSource> adSources = new List<AdSource>();
                foreach (var sid in element.sids)
                {
                    var ele = tempPlacements[sid];
                    adSources.Add(ele);
                }
                var v = new Placements
                {
                    placements = adSources,
                    rates = element.rates,
                    name = element.name,
                    interval = element.interval,
                    model = element.model,
                    loadmax = element.loadmax
                };
                placements.Add(element.name, v);
            }
            return placements;
        }

        private void SortWaterfallPlacements(ref Dictionary<string, Placements> placements)
        {
            foreach (var item in placements)
            {
                if (item.Key.IndexOf("waterfall") != -1)
                {
                    item.Value.placements.Sort((a, b) =>
                    {
                        return b.ecpm - a.ecpm;
                    });
                }
            }
        }

        /// <summary>
        /// 获取广告配置
        /// </summary>
        private void GetAdConfig(Action func)
        {
            Action<bool, string> callback = (flag, data) =>
            {
                Debug.LogFormat(Tag + "GetAdConfig callback data = {0}", data);
                if (flag)
                {
                    Debug.LogFormat("DNSDK: GetAdConfig 广告配置获取成功 data = {0}", data);
                    Wb.Extend.WbPlayerPrefs.SetString("adConfig", data);
                    Wb.Extend.WbPlayerPrefs.Save();
                }
                else
                {
                    Log.Debug(Tag, "DNSDK: GetAdConfig 广告配置获取失败" + data);
                    data = Wb.Extend.WbPlayerPrefs.GetString("adConfig", "");
                    if (data.Length <= 10)
                    {
                        Log.Debug(Tag, "GetAdConfig 无广告配置，请检查！！！");
                    }
                    else
                    {
                        Log.Debug(Tag, "GetAdConfig 广告配置获取失败，使用本地配置");
                    }
                }

                if (data.Length > 10)
                {
                    Log.Debug(Tag, "======= 开始处理广告配置 =======");
                    m_adConfig = JsonUtility.FromJson<AdConfig>(data);
                    if (Data.mQuery != null && Data.mQuery.TryGetValue("user_option", out var value))
                    {
                        Log.Debug(Tag, "======= 处理广告配置 测试数据 user_option value = " + value);
                        if (value != null)
                        {
                            var user_option = int.Parse(value);
                            Log.Debug(Tag, "======= 处理广告配置 测试数据 user_option = " + user_option);
                            //设置是否为用户级ecpm标识1是0不是
                            Wb.Extend.WbPlayerPrefs.SetInt("isUserEcpm", user_option);
                        }
                    }
                    else
                    {
                        Log.Debug(Tag, "处理广告配置 m_adConfig.user_option = " + m_adConfig.user_option);
                        //设置是否为用户级ecpm标识1是0不是
                        Wb.Extend.WbPlayerPrefs.SetInt("isUserEcpm", m_adConfig.user_option);
                    }

                    //设置广告刷新时间
                    Wb.Extend.WbPlayerPrefs.SetInt("ad_interval", m_adConfig.ad_interval);
                    //处理广告配置
                    var placements = LoadAdConfig(m_adConfig);
                    //瀑布流按ecpm排序
                    // Log.Debug(Tag, "瀑布流按ecpm排序！！！");
                    SortWaterfallPlacements(ref placements);
                    //处理后的数据赋值
                    // Log.Debug(Tag, "处理后的数据赋值！！！");
                    m_placements = placements;
                    m_adData = m_placements;
                    
                    //设置ecpm
                    Wb.Extend.WbPlayerPrefs.SetInt("user_video_ecpm", m_adConfig.user_video_ecpm);
                    Wb.Extend.WbPlayerPrefs.SetInt("user_plaque_ecpm", m_adConfig.user_plaque_ecpm);
                    //状态减1
                    MiniDY.Common.adStatus -= 1;
                }
                //广告配置处理完毕，执行回调
                // Log.Debug(Tag, "广告配置处理完毕，执行回调！！！");
                if (isLoadFail)
                {
                    TjManager.Instance.TJCustomEvent("sdk_ad_cfg_parse_fail", new Dictionary<string, string>
                    {
                        {"errcode", "-1"},
                        {"reason", "ecpm数值不对"}
                    });
                }
                else
                {
                    TjManager.Instance.TJCustomEvent("sdk_ad_cfg_parse_succ");
                }
                func?.Invoke();
            };

            var json = new Wb.LitJson.JsonData
            {
                ["appid"] = Data.appid,
                ["cha_id"] = Data.channel,
                ["provider"] = Data.provider,
                ["platform"] = "android",
                ["openid"] = Data.openid
            };
            var jsonStr = json.ToJson();
            var base64 = Wb.ToolManager.Instance.Base64Encode(jsonStr);
            Log.Debug(Tag, "GetAdConfig 开始获取广告配置 jsonStr = " + jsonStr);
            TjManager.Instance.TJCustomEvent("sdk_ad_cfg_req");
            ToolManager.Instance.HttpRequest(MiniDY.Url.AdConfig, "value=" + base64,
                response =>
                {
                    m_adConfig = JsonUtility.FromJson<AdConfig>(response);
                    if (m_adConfig.code == 200)
                    {
                        Log.Debug(Tag, "GetAdConfig true code：" + m_adConfig.code);
                        TjManager.Instance.TJCustomEvent("sdk_ad_cfg_resp");
                        callback?.Invoke(true, response);
                    }
                    else
                    {
                        Log.Debug(Tag, "GetAdConfig false code：" + m_adConfig.code);
                        TjManager.Instance.TJCustomEvent("sdk_ad_cfg_resp_fail", new Dictionary<string, string> {
                            { "errcode", "" + m_adConfig.code },
                            { "reason", "" + m_adConfig.message }
                        });
                        callback?.Invoke(false, response);
                    }
                },
                errMsg =>
                {
                    Log.Debug(Tag, "GetAdConfig errMsg：" + errMsg);
                    TjManager.Instance.TJCustomEvent("sdk_ad_cfg_resp_fail", new Dictionary<string, string> {
                        { "reason", "net error 请求超时" },
                        { "errcode", "-1" }
                    });
                    callback?.Invoke(false, errMsg);
                }
            );
        }

        /// <summary>
        /// 加载视频
        /// </summary>
        private void LoadRewardedVideoAd()
        {
            // Log.Debug(Tag, "LoadRewardedVideoAd 自动加载激励视频广告功能暂不实现，均为实时加载~");
        }

        /// <summary>
        /// 加载插屏
        /// </summary>
        private void LoadInterstitialAd()
        {
            // Log.Debug(Tag, "LoadInterstitialAd 自动加载插屏广告功能暂不实现，均为实时加载~");
        }

        /// <summary>
        /// 加载banner
        /// </summary>
        private void LoadBannerAd()
        {
        }

        private AdSource GetBannerAdCache()
        {
            bool isRand = false;
            foreach (var item in m_placements)
            {
                if (item.Key.IndexOf("banner") != -1)
                {
                    if (item.Key.IndexOf("rate") != -1)
                    {
                        isRand = true;
                    }
                    if (m_bannerConfig != null && m_bannerConfig.placements != null && m_bannerConfig.placements.Count > 0)
                    {
                        Log.Debug(Tag, "GetBannerAdCache banner 数据不为空继续");
                    }
                    else
                    {
                        Log.Debug(Tag, "GetBannerAdCache banner 数据为空重新初始化");
                        //deep clone
                        m_bannerConfig = Extend.Clone.DeepClone(item.Value);
                    }
                    break;
                }
            }

            AdSource cache = null;
            if (isRand)
            {
                if (m_bannerConfig.placements.Count == 1)
                {
                    Log.Debug(Tag, $"GetBannerAdCache bannerConfig.placements.Count: {m_bannerConfig.placements.Count}");
                    cache = m_bannerConfig.placements[0];
                    m_bannerConfig.placements.RemoveAt(0);
                    return cache;
                }
                //获取随机数
                int i = 0;
                System.Random ra = new System.Random();
                int r = ra.Next(1, 10) * 10;
                int rate = 0;
                for (int index = 0; index < m_bannerConfig.rates.Count; index++)
                {
                    Log.Debug(Tag, $"GetBannerAdCache bannerConfig.rates.Count: {m_bannerConfig.rates.Count}  index: {index}");
                    rate += m_bannerConfig.rates[index];
                    if (rate >= r)
                    {
                        i = index;
                        m_bannerConfig.rates.RemoveAt(index);
                        break;
                    }
                }
                Log.Debug(Tag, $"GetBannerAdCache bannerConfig.placements.Count: {m_bannerConfig.placements.Count}  index: {i}");
                cache = m_bannerConfig.placements[i];
                m_bannerConfig.placements.RemoveAt(i);
                return cache;
            }

            if (m_bannerConfig != null && m_bannerConfig.placements.Count > 0)
            {
                cache = m_bannerConfig.placements[0];
                m_bannerConfig.placements.RemoveAt(0);
                return cache;
            }

            return cache;
        }

        private AdSource GetRewardedVideoAdPlacement()
        {
            if (m_placements == null) return null;
            Placements adData = null;
            bool isRand = false;
            foreach (var item in m_placements)
            {
                if (item.Key.IndexOf("video") != -1)
                {
                    adData = item.Value;
                    if (item.Key.IndexOf("rate") != -1)
                    {
                        isRand = true;
                    }
                    break;
                }
            }
            if (isRand)
            {
                //获取随机数
                int i = 0;
                System.Random ra = new System.Random();
                int r = ra.Next(1, 10) * 10;
                int rate = 0;
                for (int index = 0; index < adData.rates.Count; index++)
                {
                    rate += adData.rates[index];
                    if (rate >= r)
                    {
                        i = index;
                        break;
                    }
                }
                adData.placements[i].loadmax = adData.loadmax;
                return adData.placements[i];
            }
            if (adData != null && adData.placements != null && adData.placements.Count > 0)
            {
                adData.placements[0].loadmax = adData.loadmax;
                return adData.placements[0];
            }
            return null;
        }

        private AdSource GetInterstitialAdCache()
        {
            if (m_placements == null) return null;
            Placements adData = null;
            bool isRand = false;
            foreach (var item in m_placements)
            {
                if (item.Key.IndexOf("plaque") != -1)
                {
                    adData = item.Value;
                    if (item.Key.IndexOf("rate") != -1)
                    {
                        isRand = true;
                    }
                    break;
                }
            }
            if (isRand)
            {
                //获取随机数
                int i = 0;
                System.Random ra = new System.Random();
                int r = ra.Next(1, 10) * 10;
                int rate = 0;
                for (int index = 0; index < adData.rates.Count; index++)
                {
                    rate += adData.rates[index];
                    if (rate >= r)
                    {
                        i = index;
                        break;
                    }
                }
                adData.placements[i].loadmax = adData.loadmax;
                return adData.placements[i];
            }

            if (adData != null && adData.placements != null && adData.placements.Count > 0)
            {
                adData.placements[0].loadmax = adData.loadmax;
                return adData.placements[0];
            }
            return null;
        }

        private bool IsInterval(string pos)
        {
            if (pos == "banner")
            {
                return false;
            }
            Log.Debug(Tag, "IsInterval pos = " + pos);
            if (m_adPositions != null && m_adPositions.Count > 0 && m_adPositions.ContainsKey(pos))
            {
                Log.Debug(Tag, "IsInterval m_adPositions 包含该广告配置 pos = " + pos);
                var adData = m_placements;
                Log.Debug(Tag, "IsInterval m_placements.Count = " + m_placements.Count);
                var strategyName = m_adPositions[pos].strategy;
                Log.Debug(Tag, "IsInterval strategyName = " + strategyName);
                var interval = -1;
                if (adData.ContainsKey(strategyName))
                {
                    Log.Debug(Tag, "adData.ContainsKey = " + strategyName);
                    var strategy = adData[strategyName];
                    if (strategy != null)
                    {
                        Log.Debug(Tag, "strategy.interval = " + strategy.interval);
                        if (strategy.interval != -1)
                        {
                            interval = strategy.interval;
                        }
                        else
                        {
                            if (m_adConfig.limit != null)
                            {
                                if (strategyName.IndexOf("plaque") != -1)
                                {
                                    Int32.TryParse(m_adConfig.limit.plaqueInterval, out interval);
                                }
                                if (strategyName.IndexOf("video") != -1)
                                {
                                    Int32.TryParse(m_adConfig.limit.videoInterval, out interval);
                                }
                            }
                        }
                        Log.Debug(Tag, "IsInterval interval = " + interval);
                        if (interval < 0)
                        {
                            return false;
                        }
                        //获取当前时间毫秒
                        var localTime = Wb.ToolManager.Instance.GetCurrentTimeMs();
                        Log.Debug(Tag, "当前时间curTime = " + localTime + ", 观看时间m_plaqueInterval：" + m_plaqueInterval + ", 间隔设置时间interval：" + interval);
                        if (strategyName.IndexOf("video") != -1)
                        {
                            Log.Debug(Tag, "IsInterval " + strategyName + " saveTime = " + (localTime - m_videoInterval) / 1000);
                            if (localTime - m_videoInterval > interval * 1000)
                            {
                                return false;
                            }
                            return true;
                        }
                        if (strategyName.IndexOf("plaque") != -1)
                        {
                            interval = interval > 30 ? interval : 35;
                            Log.Debug(Tag, "IsInterval " + strategyName + " saveTime = " + (localTime - m_plaqueInterval) / 1000);
                            if (localTime - m_plaqueInterval > interval * 1000)
                            {
                                return false;
                            }
                            return true;
                        }
                    }
                }
            }
            else
            {
                Log.Debug(Tag, "不包含该广告位配置 pos：" + pos);
            }
            return false;
        }

        /// <summary>
        /// 加载广告
        /// </summary>
        private void Load()
        {
            LoadRewardedVideoAd();
            LoadInterstitialAd();
        }

        public override void init()
        {
        }

        public override void InitAd()
        {
            var ms = Wb.ToolManager.Instance.GetCurrentTimeMs();
            Wb.Extend.WbPlayerPrefs.SetString("Ad_Request_Time", ms.ToString());
            GetAdConfig(() =>
            {
                Load();
                //设置广告配置获取状态 1获取成功
                Wb.Extend.WbPlayerPrefs.SetInt("ad_config_status", 1);
                if (MiniDY.Common.trackStatus <= 1)
                {
                    //重新上报本地缓存的广告配置
                    Log.Debug(Tag, "InitAd 广告配置获取成功且深度事件配置也获取成功上报缓存广告事件~ MiniDY.Common.trackStatus = " + MiniDY.Common.trackStatus);
                    EventUtil.Instance.ReReportAdEvent();
                }
                else
                {
                    Log.Debug(Tag, "InitAd 广告配置获取成功但深度事件配置暂未获取成功不处理上报缓存广告事件~ MiniDY.Common.trackStatus = " + MiniDY.Common.trackStatus);
                }
            });
        }

        /// <summary>
        /// 初始化并打开广告
        /// </summary>
        private void InitAndOpenAd(string adName, Action<string> callBack)
        {
            var ms = Wb.ToolManager.Instance.GetCurrentTimeMs();
            Wb.Extend.WbPlayerPrefs.SetString("Ad_Request_Time", ms.ToString());
            GetAdConfig(() =>
            {
                Load();
                //设置广告配置获取状态 1获取成功
                Wb.Extend.WbPlayerPrefs.SetInt("ad_config_status", 1);
                if (MiniDY.Common.trackStatus <= 1)
                {
                    //重新上报本地缓存的广告配置
                    Log.Debug(Tag, "InitAd 广告配置获取成功且深度事件配置也获取成功上报缓存广告事件~ MiniDY.Common.trackStatus = " + MiniDY.Common.trackStatus);
                    EventUtil.Instance.ReReportAdEvent();
                }
                else
                {
                    Log.Debug(Tag, "InitAd 广告配置获取成功但深度事件配置暂未获取成功不处理上报缓存广告事件~ MiniDY.Common.trackStatus = " + MiniDY.Common.trackStatus);
                }
                // 开始执行打开广告逻辑
                Log.Debug(Tag, "InitAndOpenAd 开始执行打开广告逻辑");
                callBack?.Invoke(adName);
            });
        }

        public override void OpenAd(string adName)
        {
            if (string.IsNullOrEmpty(Data.openid))
            {
                Log.Error("Error", "=============== sdk还未初始化完成，调用时机过早会导致数据异常 ===============");
            }
            
            void CallBack(string pos)
            {
                //打开广告事件打点
                TjManager.Instance.TJCustomEvent("open_ad", "{\"adPos\":\""+ pos + "\"}");
                
                if (m_adPositions.ContainsKey(pos))
                {
                    var strategy = m_adPositions[pos].strategy;
                    //banner
                    if (strategy.IndexOf("banner", StringComparison.Ordinal) != -1)
                    {
                        Log.Debug(Tag, "不支持打开banner");
                        return;
                    }

                    //间隔判断
                    if (IsInterval(pos))
                    {
                        ReSetLoadStatus();
                        Log.Debug(Tag, "打开广告太快，请稍后打开！");
                        ADParam aDParam = new ADParam
                        {
                            ecpm = 0,
                            adName = pos,
                            adPos = pos,
                            adResult = 1,
                            palatformName = "android"
                        };
                        aDParam.error = new Error
                        {
                            errMsg = "打开广告太快，请稍后打开"
                        };
                        ADManager.Instance.VideoCallBack(aDParam.ToString());
                        return;
                    }

                    //视频
                    if (strategy.IndexOf("video", StringComparison.Ordinal) != -1)
                    {
                        var placement = GetRewardedVideoAdPlacement();
                        if (placement != null && placement.code.Length > 0)
                        {
                            var code = placement.code;
                            var loadmax = placement.loadmax;
                            Log.Debug(Tag, "加载RewardedVideo广告 code = " + code + " placement = " + placement.ToString() + " loadmax = " + loadmax);
                            if (!string.IsNullOrEmpty(code))
                            {
                                // AndroidUIManager.ShowProgressPopup("加载中...", true);
                                var aDParam = new ADParam
                                {
                                    ecpm = placement.ecpm,
                                    sid = placement.sid,
                                    adName = pos,
                                    adPos = pos,
                                    adType = placement.type,
                                    adSourceType = placement.type,
                                    palatformName = "android",
                                    user_option = "" + Wb.Extend.WbPlayerPrefs.GetInt("isUserEcpm")
                                };
                                //TjManager.Instance.TJCustomEvent("ad_video_load", aDParam.ToString());
                                //TjManager.Instance.TJCustomEvent("ad_video_loaded", aDParam.ToString());
                                TjManager.Instance.TJCustomEvent("ad_video_show", aDParam.ToString());
                                RewardedVideoKs.Show(code, (aDCloseResult) =>
                                {
                                    ReSetLoadStatus();
                                    Log.Debug(Tag, "激励视频关闭回调 isEnded：" + (aDCloseResult.isEnded == true ? "true" : "false"));
                                    if (aDCloseResult.isEnded)
                                    {
                                        aDParam.adResult = 0;
                                        ADManager.Instance.VideoCallBack(aDParam.ToString());
                                    }
                                    else
                                    {
                                        aDParam.adResult = 1;
                                        ADManager.Instance.VideoCallBack(aDParam.ToString());
                                    }
                                    Log.Debug(Tag, "==========>>>>>>>>广告关闭回调~");
                                    TjManager.Instance.TJCustomEvent("ad_video_close", aDParam.ToString());
                                    var ret = aDParam.adResult == 0;
                                    var val = new Wb.LitJson.JsonData
                                    {
                                        ["isEnded"] = ret ? "true" : "false",
                                        ["adSourceType"] = aDParam.adSourceType,
                                        ["adPos"] = aDParam.adName,
                                        ["ecpm"] = aDParam.ecpm,
                                        ["sid"] = aDParam.sid
                                    };
                                    TjManager.Instance.TjSendVideoShowEvent(val.ToJson());
                                    
                                    //设置打开插屏的时间
                                    m_plaqueInterval = Wb.ToolManager.Instance.GetCurrentTimeMs();
                                    //设置打开视频的时间
                                    m_videoInterval = m_plaqueInterval;
                                },
                                (aDErrorResult) =>
                                {
                                    ReSetLoadStatus();
                                    Log.Debug(Tag, "==========>>>>>>>>广告打开失败 ~");
                                    aDParam.adResult = 2;
                                    aDParam.error = new Error
                                    {
                                        errCode = "" + aDErrorResult.code,
                                        errMsg = aDErrorResult.msg,
                                        err_code = "" + aDErrorResult.code
                                    };
                                    //TjManager.Instance.TJCustomEvent("ad_video_show_fail", aDParam.ToString());
                                    //打开广告失败上报
                                    TjManager.Instance.TJCustomEvent("ad_video_error", aDParam.ToString());
                                    //回调到游戏
                                    ADManager.Instance.VideoCallBack(aDParam.ToString());
                                }, (aDShowResult =>
                                {
                                    aDParam = new ADParam
                                    {
                                        ecpm = placement.ecpm,
                                        sid = placement.sid,
                                        adName = pos,
                                        adPos = pos,
                                        adType = placement.type,
                                        adSourceType = placement.type,
                                        palatformName = "android",
                                        user_option = "" + Wb.Extend.WbPlayerPrefs.GetInt("isUserEcpm")
                                    };
                                    Log.Debug(Tag, "==========>>>>>>>>广告显示回调~");
                                    TjManager.Instance.TJCustomEvent("ad_video_showed", aDParam.ToString());
                                }));
                            }
                        }
                        else
                        {
                            ReSetLoadStatus();
                            var aDParam = new ADParam
                            {
                                ecpm = 0,
                                adName = pos,
                                adPos = pos,
                                adResult = 1,
                                palatformName = "android",
                                error = new Error
                                {
                                    errMsg = "未找到该配置！"
                                }
                            };
                            TjManager.Instance.TJCustomEvent("ad_video_error", aDParam.ToString());
                            ADManager.Instance.VideoCallBack(aDParam.ToString());
                        }
                    }

                    //插屏广告
                    if (strategy.IndexOf("plaque", StringComparison.Ordinal) != -1)
                    {
                        Log.Debug(Tag, "不支持打开plaque");
                    }
                }
                else
                {
                    Log.Debug(Tag, "OpenAd 未找到该广告位配置，请检查~ pos: " + pos);
                    ReSetLoadStatus();
                    var aDParam = new ADParam
                    {
                        ecpm = 0,
                        adName = pos,
                        adPos = pos,
                        adResult = 1,
                        palatformName = "android",
                        error = new Error
                        {
                            errMsg = "未找到该广告位配置，请检查~"
                        }
                    };
                    ADManager.Instance.VideoCallBack(aDParam.ToString());
                }
            }

            if (Data.isAdLoading)
            {
                Log.Debug(Tag, "=============== 广告正在加载中，请稍后重试 ===============");
                return;
            }
            Log.Debug(Tag, "打开广告，广告位名称adName: " + adName);
            //修改广告加载状态
            Data.isAdLoading = true;
            //添加修改状态定时器任务，10s后回复加载状态
            TimerTask.AddTask(10, i =>
            {
                Log.Debug(Tag, "10s后回复加载状态adName: " + adName);
                ReSetLoadStatus();
            }, "is_ad_loading");
            
            //获取广告刷新间隔时间
            var adInterval = Wb.Extend.WbPlayerPrefs.GetInt("ad_interval", 300);
            var ms = Wb.Extend.WbPlayerPrefs.GetString("Ad_Request_Time", "");
            Log.Debug(Tag, "OpenAd 触发广告检测逻辑~ save: " + ms);
            if (!string.IsNullOrEmpty(ms))
            {
                var cur = Wb.ToolManager.Instance.GetCurrentTimeMs();
                Log.Debug(Tag, "OpenAd 触发广告检测逻辑~ cur: " + cur);
                var old = long.TryParse(ms, out var result);
                if (!old) return;
                cur -= result;
                Log.Debug(Tag, "OpenAd 触发广告检测逻辑~ sub: " + cur);
                if (cur < adInterval * 1000)
                {
                    Log.Debug(Tag, "OpenAd 不满足时间限制直接打开广告~");
                    CallBack(adName);
                }
                else
                {
                    Log.Debug(Tag, "OpenAd 满足时间限制主动触发获取广告配置~");
                    InitAndOpenAd(adName, CallBack);
                }
            }
            else
            {
                Log.Debug(Tag, "OpenAd 时间数据为空直接打开广告~");
                CallBack(adName);
            }
        }
        
        public override bool IsAdReady(string pos)
        {
            //实时加载无法判断是否加载好
            return true;
        }

        public override void CloseAd(string adName)
        {
        }

        public override bool IsAdBeOpenInLevel(string pos, int level)
        {
            if (level < 0) return false;
            if (m_adPositions.ContainsKey(pos))
            {
                var strategy = m_adPositions[pos];
                if (strategy.startLv > 0 && strategy.lvInterval > 0)
                {
                    if (level < strategy.startLv  // 小于最小关卡
                        || (strategy.endLv > 0 && strategy.endLv < level)  //大于最大关卡
                        || (strategy.lvInterval != 0 && (level - strategy.startLv) % strategy.lvInterval != 0)) //不满足间隔)
                    {
                        return false;
                    }
                }
            }
            return IsAdReady(pos);
        }

        /// <summary>
        /// 重置加载状态
        /// </summary>
        private void ReSetLoadStatus()
        {
            //重置状态
            Log.Debug(Tag, "重置广告加载状态~");
            Data.isAdLoading = false;
        }
    }
}

#endif
