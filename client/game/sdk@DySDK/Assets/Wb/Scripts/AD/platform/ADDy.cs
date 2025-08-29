#if DY_MINI_GAME

using System;
using UnityEngine;
using StarkSDKSpace;
using System.Collections.Generic;
using System.Runtime.CompilerServices;
using Wb.Extend;

namespace Wb
{
    public class ADDy : ADBase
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
        //广告实例
        private BannerTt m_bannerAd = null;
        //广告实例
        private InterstitialTt m_interstitialAd = null;
        //获取设备信息
        private StarkSystemInfo m_systemInfo = CoreManager.Instance.GetSystemInfo();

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
                ["platform"] = m_systemInfo.platform,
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
            if (m_bannerAd != null)
            {
                if (m_bannerAd.IsInvalid())
                {
                    m_bannerAd.Destory();
                    m_bannerAd = null;
                }
                else
                {
                    Log.Debug(Tag, "banner广告正在加载~");
                    return;
                }
            }
            var cache = GetBannerAdCache();
            if (cache is null || cache.code.Equals(""))
            {
                ReSetLoadStatus();
                Log.Debug(Tag, "LoadBannerAd Banner广告参数为空，已停止加载~");
                return;
            }
            if (cache.code.Length > 0)
            {
                int adIntervals = -1;
                if (m_adPositions.ContainsKey(cache.type))
                {
                    var strategyName = m_adPositions[cache.type].strategy;
                    Log.Debug(Tag, "LoadBannerAd 加载Banner广告 strategyName = " + strategyName);
                    if (strategyName.IndexOf("banner") != -1 && m_adData.ContainsKey(strategyName))
                    {
                        var strategy = m_adData[strategyName];
                        if (strategy != null)
                        {
                            if (strategy.interval != -1)
                            {
                                adIntervals = strategy.interval;
                            }
                        }
                    }
                    if (adIntervals == -1 && m_adConfig != null && m_adConfig.limit != null)
                    {
                        adIntervals = Int32.Parse(m_adConfig.limit.banner);
                    }

                    Log.Debug(Tag, $"LoadBannerAd 加载Banner广告 adIntervals = {adIntervals}  code = {cache.code}");
                    //创建banner对象
                    m_bannerAd = new BannerTt(cache.code, adIntervals);
                    // 加载失败等待 15 秒再次加载
                    m_bannerAd.OnError((iErrCode, errMsg) =>
                    {
                        ReSetLoadStatus();
                        Log.Debug(Tag, "LoadBannerAd 加载失败等待 15s再次加载");
                        Extend.TimerTask.RemoveTaskByTarget("bannerErrorReLoad");
                        m_bannerAd.Destory();
                        m_bannerAd = null;
                        if (m_bannerConfig != null && m_bannerConfig.placements != null && m_bannerConfig.placements.Count > 0)
                        {
                            Log.Debug(Tag, "LoadBannerAd 数据不为空继续加载");
                            LoadBannerAd();
                        }
                        else
                        {
                            Log.Debug(Tag, "LoadBannerAd 所有源加载失败开启定时，15s后再加载");
                            Extend.TimerTask.AddTask(15, (rTimes) =>
                            {
                                LoadBannerAd();
                            }, "bannerErrorReLoad");
                        }
                    });

                    m_bannerAd.OnLoad(() =>
                    {
                        ReSetLoadStatus();
                        Log.Debug(Tag, "LoadBannerAd 广告加载成功");
                        Extend.TimerTask.RemoveTaskByTarget("bannerErrorReLoad");
                        ADParam aDParam = new ADParam
                        {
                            ecpm = cache.ecpm,
                            sid = cache.sid,
                            adName = "banner",
                            adPos = "banner",
                            adType = cache.type,
                            adSourceType = cache.type,
                            user_option = "" + Wb.Extend.WbPlayerPrefs.GetInt("isUserEcpm")
                        };
                        TjManager.Instance.TJCustomEvent("ad_banner_show", aDParam.ToString());
                        m_bannerAd.Show();
                    });
                }
                else
                {
                    ReSetLoadStatus();
                    Log.Debug(Tag, "LoadBannerAd Banner不存在该type类型配置，停止加载~");
                }
            }
            else
            {
                ReSetLoadStatus();
                Log.Debug(Tag, "LoadBannerAd Banner广告参数code为空，停止加载~");
            }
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
                        var localTime = TimeUtils.GetCurrentTimeMs();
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
            Log.Debug(Tag, "init 初始化插屏广告");
            //初始化插屏广告
            if (CanIUse.StarkAdManager.CreateInterstitialAd)
            {
                 Log.Debug(Tag, "先调用CreateInterstitialAd初始化插屏组件，广告模块初始化15s后，才能展示插屏广告~");
                 StarkSDK.API.GetStarkAdManager();
                 //设置打开插屏的时间
                 m_plaqueInterval = TimeUtils.GetCurrentTimeMs() - 15000;
            }
        }

        public override void InitAd()
        {
            var ms = TimeUtils.GetCurrentTimeMs();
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
            var ms = TimeUtils.GetCurrentTimeMs();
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
                        if (CanIUse.StarkAdManager.CreateBannerAd == false)
                        {
                            ReSetLoadStatus();
                            var aDParam = new ADParam
                            {
                                ecpm = 0,
                                adName = pos,
                                adPos = pos,
                                adResult = 1,
                                palatformName = m_systemInfo.platform,
                                error = new Error
                                {
                                    errMsg = "不支持展示Banner广告！"
                                }
                            };
                            ADManager.Instance.VideoCallBack(aDParam.ToString());
                            Log.Debug(Tag, "不支持展示Banner广告！");
                            return;
                        }
                        LoadBannerAd();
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
                            palatformName = m_systemInfo.platform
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
                        if (CanIUse.StarkAdManager.ShowVideoAdWithId == false)
                        {
                            ReSetLoadStatus();
                            ADParam aDParam = new ADParam
                            {
                                ecpm = 0,
                                adName = pos,
                                adPos = pos,
                                adResult = 1,
                                palatformName = m_systemInfo.platform
                            };
    #if UNITY_EDITOR
                            aDParam.adResult = 0;
    #endif
                            aDParam.error = new Error
                            {
                                errMsg = "不支持展示视频广告！"
                            };
                            ADManager.Instance.VideoCallBack(aDParam.ToString());
                            Log.Debug(Tag, "不支持展示视频广告！");
                            return;
                        }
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
                                    palatformName = m_systemInfo.platform,
                                    user_option = "" + Wb.Extend.WbPlayerPrefs.GetInt("isUserEcpm")
                                };
                                
                                if (CanIUse.StarkAdManager.SetVideoAdCallBack == false)
                                {
                                    Log.Debug(Tag, "激励视频不支持设置回调，直接执行回调");
                                    TjManager.Instance.TJCustomEvent("ad_video_show", aDParam.ToString());
                                }
                                
                                RewardedVideoTt.Show(code, (bComplete) =>
                                {
                                    ReSetLoadStatus();
                                    Log.Debug(Tag, "激励视频关闭回调 bComplete：" + (bComplete == true ? "true" : "false"));
                                    if (bComplete)
                                    {
                                        aDParam.adResult = 0;
                                        ADManager.Instance.VideoCallBack(aDParam.ToString());
                                    }
                                    else
                                    {
                                        aDParam.adResult = 1;
                                        ADManager.Instance.VideoCallBack(aDParam.ToString());
                                    }
                                    
                                    if (CanIUse.StarkAdManager.SetVideoAdCallBack == false)
                                    {
                                        Log.Debug(Tag, "激励视频不支持设置回调，直接执行回调");
                                        TjManager.Instance.TJCustomEvent("ad_video_showed", aDParam.ToString());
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
                                    }
                                    
                                    //设置打开插屏的时间
                                    m_plaqueInterval = TimeUtils.GetCurrentTimeMs();
                                    //设置打开视频的时间
                                    m_videoInterval = m_plaqueInterval;
                                },
                                (iErrCode, errMsg) =>
                                {
                                    ReSetLoadStatus();
                                    Log.Debug(Tag, "==========>>>>>>>>广告打开失败 ~");
                                    aDParam.adResult = 2;
                                    aDParam.error = new Error
                                    {
                                        errCode = "" + iErrCode,
                                        errMsg = errMsg,
                                        err_code = "" + iErrCode
                                    };
                                    //打开广告失败上报
                                    TjManager.Instance.TJCustomEvent("open_ad_error", aDParam.ToString());
                                    //回调到游戏
                                    ADManager.Instance.VideoCallBack(aDParam.ToString());
                                }, new VideoAdCallback(aDParam));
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
                                palatformName = m_systemInfo.platform,
                                error = new Error
                                {
                                    errMsg = "未找到该配置！"
                                }
                            };
                            ADManager.Instance.VideoCallBack(aDParam.ToString());
                        }
                    }

                    //插屏广告
                    if (strategy.IndexOf("plaque", StringComparison.Ordinal) != -1)
                    {
                        if (CanIUse.StarkAdManager.CreateInterstitialAd == false)
                        {
                            ReSetLoadStatus();
                            var aDParam = new ADParam
                            {
                                ecpm = 0,
                                adName = pos,
                                adPos = pos,
                                adResult = 1,
                                palatformName = m_systemInfo.platform,
                                error = new Error
                                {
                                    errMsg = "不支持展示插屏广告！"
                                }
                            };
                            ADManager.Instance.VideoCallBack(aDParam.ToString());
                            Log.Debug(Tag, "不支持展示插屏广告！");
                            return;
                        }
                        if (m_interstitialAd != null)
                        {
                            Log.Debug(Tag, "销毁interstitialAd广告~");
                            m_interstitialAd.Destory();
                            m_interstitialAd = null;
                        }
                        var cache = GetInterstitialAdCache();
                        if (cache is null || cache.code.Equals(""))
                        {
                            ReSetLoadStatus();
                            Log.Debug(Tag, "插屏广告参数为空，已停止加载~");
                            var aDParam = new ADParam
                            {
                                ecpm = 0,
                                adName = pos,
                                adPos = pos,
                                adResult = 1,
                                palatformName = m_systemInfo.platform,
                                error = new Error
                                {
                                    errCode = "-1",
                                    errMsg = "插屏广告参数为空，已停止加载~",
                                    err_code = "-1"
                                }
                            };
                            ADManager.Instance.VideoCallBack(aDParam.ToString());
                            return;
                        }
                        Log.Debug(Tag, $"加载Interstitial广告 code = {cache.code}");
                        if (cache.code.Length > 0)
                        {
                            // AndroidUIManager.ShowProgressPopup("加载中...", true);
                            var aDParam = new ADParam
                            {
                                ecpm = cache.ecpm,
                                sid = cache.sid,
                                adName = pos,
                                adPos = pos,
                                adType = cache.type,
                                adSourceType = cache.type,
                                palatformName = m_systemInfo.platform
                            };
                            m_interstitialAd = new InterstitialTt(cache.code,
                            (errCode, errMsg) =>
                            {
                                ReSetLoadStatus();
                                //广告错误回调，参数含义 errCode, errMsg 表明错误码和错误描述.
                                Log.Debug(Tag, $"interstitialAd errCallback errCode = {errCode}, errMsg = {errMsg}");
                                if (m_interstitialAd != null)
                                {
                                    m_interstitialAd.Destory();
                                    m_interstitialAd = null;
                                }
                                aDParam.adResult = 1;
                                aDParam.adName = pos;
                                aDParam.adPos = pos;
                                aDParam.msg = errMsg;
                                aDParam.code = errCode;
                                aDParam.error = new Error
                                {
                                    errCode = errCode.ToString(),
                                    errMsg = errMsg,
                                    err_code = errCode.ToString(),
                                };
                                //回调到游戏
                                ADManager.Instance.VideoCallBack(aDParam.ToString());
                            },
                            () =>
                            {
                                ReSetLoadStatus();
                                Log.Debug(Tag, $"interstitialAd closeCallback 广告关闭回调");
                                //广告视频关闭回调.
                                if (m_interstitialAd != null)
                                {
                                    m_interstitialAd.Destory();
                                    m_interstitialAd = null;
                                }

                                aDParam.adResult = 0;
                                aDParam.adName = pos;
                                aDParam.adPos = pos;

                                //设置打开插屏的时间
                                m_plaqueInterval = TimeUtils.GetCurrentTimeMs();
                                aDParam.user_option = "" + Wb.Extend.WbPlayerPrefs.GetInt("isUserEcpm");
                                //事件上报
                                TjManager.Instance.TJCustomEvent("ad_plaque_showed", aDParam.ToString());
                                //回调到游戏
                                ADManager.Instance.VideoCallBack(aDParam.ToString());
                            },
                            () =>
                            {
                                ReSetLoadStatus();
                                Log.Debug(Tag,  $"interstitialAd loadedCallback 广告加载成功回调");
                                aDParam.user_option = "" + Wb.Extend.WbPlayerPrefs.GetInt("isUserEcpm");
                                TjManager.Instance.TJCustomEvent("ad_plaque_show", aDParam.ToString());
                                //广告加载回调.
                                m_interstitialAd?.Show();
                                //设置打开插屏的时间
                                m_plaqueInterval = TimeUtils.GetCurrentTimeMs();
                            });
                        }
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
                        palatformName = m_systemInfo.platform,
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
            AndroidUIManager.ShowProgressPopup("加载中...");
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
                var cur = TimeUtils.GetCurrentTimeMs();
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

        public override void OpenAd(string adName, bool multiton, string[] multitonRewardMsg, int multitonRewardTime, bool progressTip)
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
                            palatformName = m_systemInfo.platform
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
                        if (CanIUse.StarkAdManager.ShowVideoAdWithId == false)
                        {
                            ReSetLoadStatus();
                            ADParam aDParam = new ADParam
                            {
                                ecpm = 0,
                                adName = pos,
                                adPos = pos,
                                adResult = 1,
                                palatformName = m_systemInfo.platform
                            };
    #if UNITY_EDITOR
                            aDParam.adResult = 0;
    #endif
                            aDParam.error = new Error
                            {
                                errMsg = "不支持展示视频广告！"
                            };
                            ADManager.Instance.VideoCallBack(aDParam.ToString());
                            Log.Debug(Tag, "不支持展示视频广告！");
                            return;
                        }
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
                                    palatformName = m_systemInfo.platform,
                                    user_option = "" + Wb.Extend.WbPlayerPrefs.GetInt("isUserEcpm")
                                };
                                
                                if (CanIUse.StarkAdManager.SetVideoAdCallBack == false)
                                {
                                    Log.Debug(Tag, "激励视频不支持设置回调，直接执行回调");
                                    TjManager.Instance.TJCustomEvent("ad_video_show", aDParam.ToString());
                                }
                                
                                RewardedVideoTt.Show(code, multiton, multitonRewardMsg, multitonRewardTime, progressTip, (bComplete, num) =>
                                {
                                    ReSetLoadStatus();
                                    Log.Debug(Tag, "激励视频关闭回调 bComplete：" + (bComplete == true ? "true" : "false"));
                                    Log.Debug(Tag, "激励视频关闭回调 num：" + num);
                                    aDParam.isPlayAgain = num;
                                    if (bComplete)
                                    {
                                        aDParam.adResult = 0;
                                        ADManager.Instance.VideoCallBack(aDParam.ToString());
                                    }
                                    else
                                    {
                                        aDParam.adResult = 1;
                                        ADManager.Instance.VideoCallBack(aDParam.ToString());
                                    }
                                    
                                    if (CanIUse.StarkAdManager.SetVideoAdCallBack == false)
                                    {
                                        Log.Debug(Tag, "激励视频不支持设置回调，直接执行回调");
                                        TjManager.Instance.TJCustomEvent("ad_video_showed", aDParam.ToString());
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
                                    }
                                    
                                    //设置打开插屏的时间
                                    m_plaqueInterval = TimeUtils.GetCurrentTimeMs();
                                    //设置打开视频的时间
                                    m_videoInterval = m_plaqueInterval;
                                },
                                (iErrCode, errMsg) =>
                                {
                                    ReSetLoadStatus();
                                    Log.Debug(Tag, "==========>>>>>>>>广告打开失败 ~");
                                    aDParam.adResult = 2;
                                    aDParam.error = new Error
                                    {
                                        errCode = "" + iErrCode,
                                        errMsg = errMsg,
                                        err_code = "" + iErrCode
                                    };
                                    //打开广告失败上报
                                    TjManager.Instance.TJCustomEvent("open_ad_error", aDParam.ToString());
                                    //回调到游戏
                                    ADManager.Instance.VideoCallBack(aDParam.ToString());
                                });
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
                                palatformName = m_systemInfo.platform,
                                error = new Error
                                {
                                    errMsg = "未找到该配置！"
                                }
                            };
                            ADManager.Instance.VideoCallBack(aDParam.ToString());
                        }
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
                        palatformName = m_systemInfo.platform,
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
            AndroidUIManager.ShowProgressPopup("加载中...");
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
                var cur = TimeUtils.GetCurrentTimeMs();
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
            if (adName.IndexOf("banner", StringComparison.Ordinal) != -1)
            {
                if (m_bannerAd != null)
                {
                    m_bannerAd.Close();
                    m_bannerAd = null;
                }
                Extend.TimerTask.RemoveTaskByTarget("bannerErrorReLoad");
            }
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
            AndroidUIManager.HideProgressPopup();
            TimerTask.AddTask(2, i =>
            {
                AndroidUIManager.HideProgressPopup();
                TimerTask.RemoveTaskByTarget("HideProgressPopup");
            }, "HideProgressPopup");
            TimerTask.RemoveTaskByTarget("is_ad_loading");
        }
    }
}

#endif
