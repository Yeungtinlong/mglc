#if DY_MINI_GAME
using System;
using UnityEngine;
using StarkSDKSpace;
using System.Reflection;
using System.Collections.Generic;
using System.Linq;
using Wb.Extend;

namespace Wb
{
    public class CoreDy : CoreBase
    {
        private const string Tag = "Core";
        private ShareData _shareData = null;
        private long _initTime = 0;
        public override void init() 
        {
        }

        /// <summary>
        /// 小游戏sdk初始化
        /// Start is called before the first frame update
        /// </summary>
        /// <param name="appid"></param>
        /// <param name="appKey"></param>
        /// <param name="offerId">米大师侧申请的应用ID</param>
        /// <param name="cloudEnv">云函数的环境ID</param>
        /// <param name="payRate">根据小游戏平台配置支付时设置的支付比例（1：1、1：10、1：100）确认传1、10、100</param>
        /// <param name="gravityEngineToken"></param>
        /// <param name="isRelax">手否为超休游戏</param>
        public override void miniGameInit(string appid, string appKey, string offerId, string cloudEnv, int payRate, string gravityEngineToken, bool isRelax)
        {
            Log.Debug(Tag, "小游戏sdk开始初始化 miniGameInit 当前运行 Application.platform: " + Application.platform);
            _initTime = ToolManager.Instance.GetCurrentTimeMs();
            Data.provider = "tt";
            Data.channel = "";
            Data.appid = appid;
            Data.appKey = appKey;
            Data.offerId = offerId;
            Data.cloudEnv = cloudEnv;
            Data.payRate = payRate;
            Data.isRelax = isRelax;
            
            // 设置广告配置状态
            Wb.Extend.WbPlayerPrefs.SetInt("ad_config_status", 0);
            // 上报sdk初始化事件
            ReportInitSdk();
#if UNITY_EDITOR
            
            Log.Debug(Tag, "小游戏sdk初始化 InitMockConfig使用本地模拟参数 miniGameInit pt = " + Data.provider + ", versionType = " + StarkSDK.s_ContainerEnv.GetVersionType().ToString());
            InitMockConfig(appid, appid, appKey);
#else
            // Toutiao 今日头条
            // Douyin 抖音
            // news_article_lite 今日头条（极速版)
            // live_stream 火山小视频
            // XiGua 西瓜
            // PPX 皮皮虾
            // douyin_lite 抖音（极速版）
            // live_stream_lite 火山（极速版）
            // novel_fm 番茄畅听
            // novelapp 番茄小说
            var m_HostEnum = StarkSDK.s_ContainerEnv.m_HostEnum;
            if (CanIUse.SetContainerInitCallback)
            {
                Log.Debug(Tag, "小游戏sdk初始化 miniGameInit 支持使用SetContainerInitCallback直接初始化sdk m_HostEnum: " + m_HostEnum);
                StarkSDK.API.SetContainerInitCallback(env =>
                {
                    Log.Debug(Tag, "小游戏sdk初始化 miniGameInit Container Init成功");
                    Log.Debug(Tag, "小游戏sdk初始化 miniGameInit pt = " + Data.provider + ", versionType = " + StarkSDK.s_ContainerEnv.GetVersionType().ToString());
                    InitChannel();
                    //获取到openid再进行其他处理
                    InitData(()=> {
                        InitPay();
                        InitShareData();
                        InitAd();
                        InitTrack();
                    });
                });
            }
            else
            {
                Log.Debug(Tag, "小游戏sdk初始化 miniGameInit 不支持使用SetContainerInitCallback直接初始化sdk m_HostEnum: " + m_HostEnum);
                Log.Debug(Tag, "小游戏sdk初始化 miniGameInit pt = " + Data.provider + ", versionType = " + StarkSDK.s_ContainerEnv.GetVersionType().ToString());
                InitChannel();
                //获取到openid再进行其他处理
                InitData(()=> {
                    InitPay();
                    InitShareData();
                    InitAd();
                    InitTrack();
                });
            }
#endif
        }

        public override void InitMockConfig(string appid, string pid, string appKey)
        {
            Data.provider = "tt";
            Data.channel = "pc";
            Data.appid = appid;
            Data.appKey = appKey;
            Data.openid = "test_openid";
            Data.usercode = "test_usercode";
            InitChannel();
            InitPay();
            InitShareData();
            InitAd();
            InitTrack();
            Log.Debug(Tag, "============= 模拟测试sdk初始化成功 =============");
            CoreManager.Instance.SdkInitCallBack("true#"+Data.openid+"#"+Data.usercode);
        }

        /// <summary>
        /// 初始化渠道相关的内容
        /// </summary>
        private void InitChannel()
        {
            if (StarkSDK.s_ContainerEnv != null)
            {
                var option = StarkSDK.s_ContainerEnv.GetLaunchOptionsSync();
                if (option != null)
                {
                    var query = option.Query;
                    if(Wb.Data.mQuery != null && Data.mQuery.Count > 0)
                    {
                        foreach (KeyValuePair<string, string> kv in Data.mQuery)
                        {
                            if (kv.Value != null && !option.Query.ContainsKey(kv.Key))
                            {
                                query.Add(kv.Key, kv.Value);
                            }
                        }
                    }

                    //设置投放账户
                    var account = Wb.Extend.WbPlayerPrefs.GetString("dnsdkBuyAccount", "");
                    if (account == "") {
                        if (query != null && query.Count > 0 && query.ContainsKey("account")) {
                            Wb.Extend.WbPlayerPrefs.SetString("dnsdkBuyAccount", query["account"]);
                            Wb.Extend.WbPlayerPrefs.Save();
                        }
                    }
                    //设置投放渠道
                    var buyChannel = Wb.Extend.WbPlayerPrefs.GetString("dnsdkBuyChannel", "");
                    if (buyChannel == "") {
                        if (query != null && query.Count > 0 && query.ContainsKey("channel")) {
                            Wb.Extend.WbPlayerPrefs.SetString("dnsdkBuyChannel", query["channel"]);
                            Wb.Extend.WbPlayerPrefs.Save();
                        }
                    }
                    //初始化渠道
                    var channel = Wb.Extend.WbPlayerPrefs.GetString("customChannel", "");
                    if (channel == "") {
                        if (query != null && query.Count > 0 && query.ContainsKey("channel")) {
                            channel = query["channel"];
                            Wb.Extend.WbPlayerPrefs.SetString("customChannel", channel);
                            Wb.Extend.WbPlayerPrefs.Save();
                            Data.channel = channel;
                        } 
                    } else {
                        Data.channel = channel;
                    }
                    
                    //设置用户是否为买量用户
                    var isBuyUser = Wb.Extend.WbPlayerPrefs.GetString("isBuyUser");
                    if (isBuyUser != null && isBuyUser.Trim().Length == 0) {
                        if (query != null && query.Count > 0 && query.ContainsKey("channel")) {
                            Log.Debug(Tag, "query有channel为买量用户");
                            Wb.Extend.WbPlayerPrefs.SetString("isBuyUser", "true");
                        }
                        else
                        {
                            Log.Debug(Tag, "query没有channel为非买量用户");
                            Wb.Extend.WbPlayerPrefs.SetString("isBuyUser", "false");
                        }
                        Wb.Extend.WbPlayerPrefs.Save();
                    }
                }
            }
        }

        /// <summary>
        /// 初始化基础参数
        /// </summary>
        private void InitData(Action func) 
        {
            var unionid = Wb.Extend.WbPlayerPrefs.GetString("dnsdkUnionid", "");
            if (unionid.Length > 0)
            {
                Data.unionid = unionid;
            }

            var usercode = Wb.Extend.WbPlayerPrefs.GetString("dnsdkUserCode", "");
            if (usercode.Length > 0)
            {
                Data.usercode = usercode;
            }

            var opencode = Wb.Extend.WbPlayerPrefs.GetString("dnsdkOpenCode", "");
            if (opencode.Length > 0)
            {
                Data.opencode = opencode;
            }
            
            if (Data.isRelax)
            {
                Log.Debug(Tag, "============= 超休游戏 ============");
                var openid = Wb.Extend.WbPlayerPrefs.GetString("dnsdkOpenid", "");
                Log.Debug(Tag, "本地存储的dnsdkOpenid = " + openid);
                if (openid.Length > 0)
                {
                    Log.Debug(Tag, "超休游戏使用本地存储的dnsdkOpenid：" + openid + ", usercode：" + usercode);
                    Data.openid = openid;
                    Data.ptOpenid = openid;
                    InitLaunch();
                    TjManager.Instance.LoginPost();
                    func?.Invoke();
                    Log.Debug(Tag, "============= sdk初始化成功 =============");
                    CoreManager.Instance.SdkInitCallBack("true#"+Data.openid+"#"+Data.usercode);
                    return;
                }
                Log.Debug(Tag, "本地没有dnsdkOpenid和usercode进行网络请求");
            } 
            
            InitOpenid(openId => {
                Log.Debug(Tag, "回调开始执行 openid: " + Data.openid);
                InitLaunch();
                TjManager.Instance.LoginPost();
                func?.Invoke();
            });
        }

        private void InitOpenid(Action<string> func = null)
        {
            var tmpLsn = Wb.Extend.WbPlayerPrefs.GetString("dnsdk_lsn", "");
            if (tmpLsn.Length == 0)
            {
                tmpLsn = CreateLsn();
                Wb.Extend.WbPlayerPrefs.SetString("dnsdk_lsn", tmpLsn);
            }
            
            TjManager.Instance.TJCustomEvent("openid_start", new Dictionary<string, string>
            {
                {"param", "0"}
            });
            StarkSDK.API.GetAccountManager().Login((code, anonymousCode, isLogin) =>
                {
                    var systemInfo = GetSystemInfo();
                    var requestData = "appid=" + Data.appid + "&js_code=" + code + "&channel=" + Data.provider + "&platform=" + systemInfo.platform;
                    Log.Debug(Tag, "获取openid 请求");
                    ToolManager.Instance.HttpRequest(MiniDY.Url.DyLogin, requestData, response => 
                    {
                        Log.Debug(Tag, "获取openid 返回");
                        var jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                        if (jsonData.ContainsKey("openid"))
                        {
                            Data.openid = jsonData["openid"].ToString();
                            Data.ptOpenid = Data.openid;
                            var openid = Wb.Extend.WbPlayerPrefs.GetString("dnsdkOpenid", "");
                            if (openid.Trim().Length > 0 && !openid.Equals(Data.openid) && !Data.isRelax)
                            {
                                Log.Debug(Tag, "本地存储的openid: " + openid);
                                Log.Debug(Tag, "请求获取到的openid: " + Data.openid);
                                Log.Debug(Tag, "openid获取成功，与本地保存的openid不一致清空本地数据");
                                Wb.Extend.WbPlayerPrefs.DeleteAll();
                            }
                            Log.Debug(Tag, "获取成功");
                            Wb.Extend.WbPlayerPrefs.SetString("dnsdkOpenid", Data.openid);
                            Wb.Extend.WbPlayerPrefs.SetString("dnsdkPtOpenid", Data.openid);
                            if (jsonData.ContainsKey("usercode"))
                            {
                                Data.usercode = jsonData["usercode"].ToString();
                                Wb.Extend.WbPlayerPrefs.SetString("dnsdkUserCode", Data.usercode);
                            }
                            if (jsonData.ContainsKey("unionid"))
                            {
                                Data.unionid = jsonData["unionid"].ToString();
                                Wb.Extend.WbPlayerPrefs.SetString("dnsdkUnionid", Data.unionid);
                            }
                            Wb.Extend.WbPlayerPrefs.Save();
                            TjManager.Instance.TJCustomEvent("openid_end", new Dictionary<string, string>
                            {
                                {"openid", Data.openid},
                                {"usercode", Data.usercode},
                                {"unionid", Data.unionid},
                                {"param", "0"},
                                {"errcode", "0"}
                            });
                            Log.Debug(Tag, "获取openid 执行回调 openid: " + Data.openid);
                            func?.Invoke(Data.openid);

                            _initTime = ToolManager.Instance.GetCurrentTimeMs() - _initTime;
                            TjManager.Instance.TJCustomEvent("init_end", new Dictionary<string, string>
                            {
                                {"errcode", "0"},
                                {"duration", "" + _initTime}
                            });
                            Log.Debug(Tag, "============= sdk初始化成功 =============");
                            CoreManager.Instance.SdkInitCallBack("true#"+Data.openid+"#"+Data.usercode);
                        } 
                        else
                        {
                            Log.Debug(Tag, "获取openid 失败 response: " + response);
                            TjManager.Instance.TJCustomEvent("openid_end", new Dictionary<string, string>
                            {
                                {"param", "0"},
                                {"errcode", "-2"}
                            });
                            
                            _initTime = ToolManager.Instance.GetCurrentTimeMs() - _initTime;
                            TjManager.Instance.TJCustomEvent("init_end", new Dictionary<string, string>
                            {
                                {"errcode", "-2"},
                                {"duration", "" + _initTime}
                            });
                            
                            func?.Invoke(Data.openid);
                            CoreManager.Instance.SdkInitCallBack("false#"+Data.openid+"#"+Data.usercode);
                        }
                    }, 
                    errMsg => {
                        Log.Debug(Tag, "获取openid 失败 errMsg: " + errMsg, true);
                        func?.Invoke(Data.openid);
                        TjManager.Instance.TJCustomEvent("openid_end", new Dictionary<string, string>
                        {
                            {"param", "0"},
                            {"errcode", "-1"}
                        });
                        
                        _initTime = ToolManager.Instance.GetCurrentTimeMs() - _initTime;
                        TjManager.Instance.TJCustomEvent("init_end", new Dictionary<string, string>
                        {
                            {"errcode", "-1"},
                            {"duration", "" + _initTime}
                        });
                        CoreManager.Instance.SdkInitCallBack("false#"+Data.openid+"#"+Data.usercode);
                    });
                },
                (msg) => {
                    Log.Debug(Tag, "获取openid 失败 msg: " + msg);
                    func?.Invoke(Data.openid);
                    TjManager.Instance.TJCustomEvent("openid_end", new Dictionary<string, string>
                    {
                        {"param", "0"},
                        {"errcode", "-1"}
                    });
                    
                    _initTime = ToolManager.Instance.GetCurrentTimeMs() - _initTime;
                    TjManager.Instance.TJCustomEvent("init_end", new Dictionary<string, string>
                    {
                        {"errcode", "-1"},
                        {"duration", "" + _initTime}
                    });
                    CoreManager.Instance.SdkInitCallBack("false#"+Data.openid+"#"+Data.usercode);
                },
            true);
        }

        private void InitPtOpenid(Action<string> func = null)
        {
            var ptOpenid = Wb.Extend.WbPlayerPrefs.GetString("dnsdkPtOpenid", "");
            if (ptOpenid.Length > 0) return;
            InitOpenid(func);
        }

        /// <summary>
        /// 判断当前这个接口在Container下是否可以使用，若不可以使用则提醒用户
        /// </summary>
        /// <param name="caniuse">是否可用</param>
        /// <returns></returns>
        private bool ShowTipsWhenDontUse(bool caniuse)
        {
            if (Application.platform == RuntimePlatform.Android && !caniuse)
            {
                Log.Debug(Tag, "当前宿主的Container版本过低，不可使用该接口");
                AndroidUIManager.ShowToast("当前宿主的Container版本过低，不可使用该接口");
            }

            return caniuse;
        }

        private string CreateLsn()
        {
            string dt = DateTime.Now.ToString();
            StarkSystemInfo res = GetSystemInfo();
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

        private void InitOpenCode()
        {
            string openCode = Wb.Extend.WbPlayerPrefs.GetString("dnsdkOpenCode", "");
            if(openCode.Length > 2)
            {
                Data.opencode = openCode;
            } else {
                long h = 0;
                string openid = Data.openid;
                if (openid.Length == 0)
                {
                    h = 0;
                }
                else
                {
                    long g = 0;
                    int length = openid.Length;
                    for (int i = 0; i < length; i++)
                    {
                        h = (h << 4) + (openid[i].GetHashCode() & 0xff);
                        if ((g = (h & 0xF0000000)) != 0)
                        {
                            h = h ^ (g >> 24);
                            h = h ^ g;
                        }
                    }
                    h = Math.Abs(h);
                    Wb.Extend.WbPlayerPrefs.SetString("dnsdkOpenCode", h.ToString());
                    Wb.Extend.WbPlayerPrefs.Save();
                    Data.opencode = h.ToString();
                }
            }
            Log.Debug(Tag, "dn opencode = " + Data.opencode);
        }
        /// <summary>
        /// 获取openid的hash值GetOpenCode
        /// </summary>
        /// <returns></returns>
        public override string GetOpenCode() 
        { 
            return Data.opencode;
        }
        
        public override string GetAndroidId()
        {
            return Data.openid;
        }
        
        public override string GetLsn()
        {
            return Data.openid;
        }

        public override string GetCLsn()
        {
            return Data.openid;
        }

        public override string GetAppKey()
        {
            return Data.appKey;
        }
        
        public override string GetAppid()
        {
            return Data.appid;
        }
        
        public override string GetPrjid()
        {
            return Data.appid;
        }
        
        private void InitPay()
        {
            PayManager.Instance.init();
        }

        private void InitAd()
        {
            Log.Debug(Tag, "初始化请求广告配置");
            ADManager.Instance.InitAd();
        }

        private void InitTrack()
        {
            //初始化深度事件配置
            Log.Debug(Tag, "初始化请求深度事件配置");
            EventUtil.Instance.Init();
        }
        
        private void InitShareData()
        {
            var channel = Wb.Extend.WbPlayerPrefs.GetString("customChannel", "");;
            channel = channel.Length > 0 ? channel : "all";
            ToolManager.Instance.HttpRequest(MiniDY.Url.Share, "appid=" + Data.appid + "&channel=" + channel, 
                info => {
                    Log.Debug(Tag, "获取分享配置 info：" + info);
                    var jsonData = Wb.LitJson.JsonMapper.ToObject(info);
                    _shareData = new ShareData
                    {
                        code = int.Parse(jsonData["code"].ToString()),
                        message = jsonData["message"].ToString(),
                        data = jsonData["data"].ToJson()
                    };
                    Wb.Extend.WbPlayerPrefs.SetString("share_data", jsonData["data"].ToJson());
                    Wb.Extend.WbPlayerPrefs.Save();
                }, 
                errMsg => {
                    Log.Debug(Tag, "获取分享配置失败使用本地存储数据处理 errMsg：" + errMsg);
                    var info = Wb.Extend.WbPlayerPrefs.GetString("share_data", "");
                    if (info != null && info.Length > 0 && info.Trim().Length > 0 && ToolManager.Instance.IsJson(info))
                    {
                        var jsonData = Wb.LitJson.JsonMapper.ToObject(info);
                        if (jsonData != null && jsonData.ContainsKey("data") && jsonData["data"].ToJson().Length > 0)
                        {
                            _shareData = new ShareData
                            {
                                data = jsonData["data"].ToJson()
                            };
                        }
                        else
                        {
                            Log.Debug(Tag, "获取分享配置失败, 本地没有存储分享配置数据~");
                            _shareData = null;
                        }
                    }
                    else
                    {
                        Log.Debug(Tag, "获取分享配置失败, 本地没有存储分享配置数据~");
                        _shareData = null;
                    }
                });
        }

        public override ShareItem GetSharePlacement(string shareName)
        {
            return _shareData.data.Length > 10 ? _shareData.GetRandomData(shareName) : null;
        }
        
        public override bool IsNewUser()
        {
            const long in24Hour = 24 * 60 * 60 * 1000;
            var launchTime = Wb.Extend.WbPlayerPrefs.GetString("reyun_launch_time", "");
            long currentTime = 0;
            if (launchTime.Length > 0 && long.TryParse(launchTime, out currentTime)) {
                Log.Debug(Tag, "DNSDK: launchTime: " + launchTime);
            }
            if (currentTime == 0) {
                return true;
            }
            var ms = TimeUtils.GetCurrentTimeMs();
            return (ms - currentTime <= in24Hour);
        }
        
        private string _url = "";
        private string _ver = "2";
        /// <summary>
        /// 设置用户系统协议域名
        /// </summary>
        /// <param name="sUrl"></param>
        /// <param name="version"></param>
        public override void setGameSystemUrl(string sUrl, string version = "2")
        {
            if (sUrl.EndsWith("/"))
            {
                sUrl = sUrl.Substring(0, sUrl.Length - 1);
            }
            _url = sUrl;
            _ver = version;
        }

        /// <summary>
        /// 注册登录
        /// </summary>
        /// <param name="pwd"></param>
        /// <param name="email"></param>
        /// <param name="userName"></param>
        /// <param name="lv"></param>
        /// <param name="level"></param>
        /// <param name="gold"></param>
        /// <param name="accountType">0：游客；1：微信；2：QQ；3：邮箱；4、手机号</param>
        /// <param name="itemList"></param>
        /// <param name="wxId"></param>
        /// <param name="wxName"></param>
        /// <param name="wxHead"></param>
        /// <param name="force"></param>
        public override void gameSystemLogin(string pwd, string email, string userName, int lv, int level, int gold, int accountType, string itemList, string wxId, string wxName, string wxHead, bool force)
        {
            if (string.IsNullOrEmpty(Data.openid))
            {
                Log.Error("Error", "=============== sdk还未初始化完成，调用时机过早会导致数据异常 ===============");
            }
            
            if (string.IsNullOrEmpty(_url))
            {
                CoreManager.Instance.ReportUserDataCallBack("login#false#{\"code\":404,\"retMsg\":\"请检查是否设置了域名\"}");
                return;
            }
            Log.Debug(Tag, "开始gameSystemLogin执行~");
            var systemInfo = GetSystemInfo();
            var fc = force ? "true" : "false";
            itemList = itemList ?? "";
            var sharePos = "";
            var shareLoginId = "";
            var option = StarkSDK.s_ContainerEnv.GetLaunchOptionsSync();
            if (Wb.Data.mQuery != null && Data.mQuery.Count > 0)
            { 
                foreach (KeyValuePair<string, string> kv in Data.mQuery)
                {
                    if (kv.Value != null && !option.Query.ContainsKey(kv.Key))
                    {
                        option.Query.Add(kv.Key, kv.Value);
                    }
                }
            }
            
            if (option?.Query != null && option.Query.Count > 0)
            {
                if (option.Query.ContainsKey("sharePos"))
                {
                    sharePos = option.Query["sharePos"];
                }
                if (option.Query.ContainsKey("shareLoginId"))
                {
                    shareLoginId = option.Query["shareLoginId"];
                }
            }

            var multiLogin = ""; // ""{\\\"deviceId\\\":" + Data.openid + "\\\",\\\"force\\\":\\\"" + (force ? "true" : "false") + "\\\"}";
            var dic = new Dictionary<string, string>
            {
                { "cmd", "1001" },
                { "loginId", "" },
                { "pwd",  "" + pwd },
                { "email",  "" + email },
                { "userName",  "" + userName },
                { "lv", "" + lv },
                { "level", "" + level },
                { "gold", "" + gold },
                { "accountType", "1" },
                { "model",  "" + systemInfo.model },
                { "sysVer",  "" + systemInfo.system },
                { "brand",  "" + systemInfo.brand },
                { "netType", "" },
                { "lsn",  "" + GetLsn() },
                { "pid",   "" + Data.appid},
                { "appid",  "" + Data.appid},
                { "chaid",  "" + Data.channel},
                { "pkgName",  "" },
                { "os",  "" + systemInfo.system },
                { "aid",  "" + GetAndroidId() },
                { "idfa",  "" + GetAndroidId() },
                { "itemList",  "" + itemList },
                { "wxid",  "" + Data.openid },
                { "wxname",  "" + RemoveEmoji(wxName) },
                { "wxhead",  "" + wxHead },
                { "timestamp", "" + TimeUtils.GetCurrentTimeMs() },
                { "multiLogin", multiLogin},
                { "sharePos", sharePos },
                { "shareLoginId", shareLoginId }
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            ToolManager.Instance.HttpRequest(_url + "/dnwx/game/login/v"+_ver, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    // Log.Debug(Tag, "gameSystemLogin response: " + response);
                    var jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200")
                    {
                        CoreManager.Instance.ReportUserDataCallBack("login#true#" + response);
                    }
                    else
                    {
                        CoreManager.Instance.ReportUserDataCallBack("login#false#" + response);
                    }
                },
                errMsg =>
                {
                    Log.Debug(Tag, "gameSystemLogin errMsg: " + errMsg);
                    CoreManager.Instance.ReportUserDataCallBack("login#false#" + errMsg);
                }
            );
        }

        /// <summary>
        /// 查询
        /// </summary>
        /// <param name="loginId"></param>
        public override void gameSystemQuery(string loginId)
        {
            gameSystemQuery(loginId, "", "", "", 0, 0, 0, 0, "", "", "", ""); 
        }

        /// <summary>
        /// 查询
        /// </summary>
        /// <param name="loginId"></param>
        /// <param name="pwd"></param>
        /// <param name="email"></param>
        /// <param name="userName"></param>
        /// <param name="lv"></param>
        /// <param name="level"></param>
        /// <param name="gold"></param>
        /// <param name="accountType">0：游客；1：微信；2：QQ；3：邮箱；4、手机号</param>
        /// <param name="itemList"></param>
        /// <param name="wxId"></param>
        /// <param name="wxName"></param>
        /// <param name="wxHead"></param>
        /// <param name="force"></param>
        public override void gameSystemQuery(string loginId, string pwd, string email, string userName, int lv, int level, int gold, int accountType, string itemList, string wxId, string wxName, string wxHead)
        {
            if (string.IsNullOrEmpty(Data.openid))
            {
                Log.Error("Error", "=============== sdk还未初始化完成，调用时机过早会导致数据异常 ===============");
            }
            
            if (string.IsNullOrEmpty(_url))
            {
                CoreManager.Instance.ReportUserDataCallBack("login#false#{\"code\":404,\"retMsg\":\"请检查是否设置了域名\"}");
                return;
            }
            itemList = itemList ?? "";
            var sharePos = "";
            var shareLoginId = "";
            var option = StarkSDK.s_ContainerEnv.GetLaunchOptionsSync();
            if (Wb.Data.mQuery != null && Data.mQuery.Count > 0)
            { 
                foreach (KeyValuePair<string, string> kv in Data.mQuery)
                {
                    if (kv.Value != null && !option.Query.ContainsKey(kv.Key))
                    {
                        option.Query.Add(kv.Key, kv.Value);
                    }
                }
            }
            
            if (option?.Query != null && option.Query.Count > 0)
            {
                if (option.Query.ContainsKey("sharePos"))
                {
                    sharePos = option.Query["sharePos"];
                }
                if (option.Query.ContainsKey("shareLoginId"))
                {
                    shareLoginId = option.Query["shareLoginId"];
                }
            }
            var systemInfo = GetSystemInfo();
            var dic = new Dictionary<string, string>
            {
                { "cmd", "1002" },
                { "loginId",  "" + loginId },
                { "pwd",  "" + pwd },
                { "email",  "" + email },
                { "userName",  "" + userName },
                { "lv", "" + lv },
                { "level", "" + level },
                { "gold", "" + gold },
                { "accountType", "1" },
                { "model",  "" + systemInfo.model },
                { "sysVer",  "" + systemInfo.platform },
                { "brand",  "" + systemInfo.brand },
                { "netType", "" },
                { "lsn",  "" + GetLsn() },
                { "pid",  "" + GetPrjid() },
                { "appid",  "" + GetAppid() },
                { "chaid", "" + Data.channel },
                { "pkgName", "" },
                { "os",  "" + systemInfo.system },
                { "aid",  "" + GetAndroidId() },
                { "idfa",  "" + GetAndroidId() },
                { "itemList",  "" + itemList },
                { "wxid",  "" + Data.openid },
                { "wxname",  "" + RemoveEmoji(wxName) },
                { "wxhead",  "" + wxHead },
                { "timestamp", "" + TimeUtils.GetCurrentTimeMs() },
                { "sharePos", sharePos },
                { "shareLoginId", shareLoginId }
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            ToolManager.Instance.HttpRequest(_url + "/dnwx/game/login/v"+_ver, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    // Log.Debug(Tag, "gameSystemQuery response: " + response);
                    var jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200")
                    {
                        CoreManager.Instance.ReportUserDataCallBack("login#true#" + response);
                    }
                    else
                    {
                        CoreManager.Instance.ReportUserDataCallBack("login#false#" + response);
                    }
                },
                errMsg =>
                {
                    Log.Debug(Tag, "gameSystemQuery errMsg: " + errMsg);
                    CoreManager.Instance.ReportUserDataCallBack("login#false#" + errMsg);
                }
            );
        }
        
        /// <summary>
        /// 上报
        /// </summary>
        /// <param name="loginId"></param>
        /// <param name="lv"></param>
        /// <param name="level"></param>
        /// <param name="gold"></param>
        /// <param name="itemList"></param>
        /// <param name="goldLog"></param>
        /// <param name="toolLog"></param>
        public override void gameSystemReport(string loginId, int lv, int level, int gold, string itemList, string goldLog, string toolLog)
        {
            if (string.IsNullOrEmpty(Data.openid))
            {
                Log.Error("Error", "=============== sdk还未初始化完成，调用时机过早会导致数据异常 ===============");
            }
            
            if (string.IsNullOrEmpty(_url))
            {
                CoreManager.Instance.ReportUserDataCallBack("report#false#{\"code\":404,\"retMsg\":\"请检查是否设置了域名\"}");
                return;
            }
            var multiLogin = "";
            var systemInfo = GetSystemInfo();
            var dic = new Dictionary<string, string>
            {
                { "cmd", "2001" },
                { "appid", "" + GetAppid() },
                { "pid", "" + GetPrjid() },
                { "chaid", "" + Data.channel },
                { "pkgName", "" },
                { "os", "" + systemInfo.system },
                { "loginId", "" + loginId },
                { "lv", "" + lv },
                { "level", "" + level },
                { "gold", "" + gold },
                { "timestamp", "" + TimeUtils.GetCurrentTimeMs() },
                { "itemList", "" + itemList },
                { "multiLogin", "" + multiLogin }
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Log.Debug(Tag, "gameSystemReport request json: " + json);
            ToolManager.Instance.HttpRequest(_url + "/dnwx/game/report/v"+_ver, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Log.Debug(Tag, "gameSystemReport response: " + response);
                    var jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200")
                    {
                        CoreManager.Instance.ReportUserDataCallBack("report#true#" + response);
                    }
                    else
                    {
                        CoreManager.Instance.ReportUserDataCallBack("report#false#" + response);
                    }
                },
                errMsg =>
                {
                    Log.Debug(Tag, "gameSystemReport errMsg: " + errMsg);
                    CoreManager.Instance.ReportUserDataCallBack("report#false#" + errMsg);
                }
            );
        }

        /// <summary>
        /// 绑定微信/QQ/手机号/邮箱等接口
        /// </summary>
        /// <param name="loginId">登录id</param>
        /// <param name="accountId">微信openid、QQ的openid、手机号、邮箱地址</param>
        /// <param name="verifyCode">验证码</param>
        /// <param name="accountHead">头像</param>
        /// <param name="accountName">账号名称</param>
        /// <param name="accountType">账号类型1：微信；2：QQ；3：邮箱；4、手机号</param>
        public override void gameSystemBind(string loginId, string accountId, string verifyCode, string accountHead, string accountName, int accountType)
        {
            if (string.IsNullOrEmpty(_url))
            {
                CoreManager.Instance.ReportUserDataCallBack("bind#false#{\"code\":404,\"retMsg\":\"请检查是否设置了域名\"}");
                return;
            }

            var dic = new Dictionary<string, string>
            {
                { "appid", "" + GetAppid() },
                { "pid", "" + GetPrjid() },
                { "loginId", "" + loginId },
                { "account", "" + accountId },
                { "verifyCode", "" + verifyCode },
                { "head", "" + accountHead },
                { "name", "" + accountName },
                { "accountType", "1" },
                { "timestamp", "" + TimeUtils.GetCurrentTimeMs() }
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Log.Debug(Tag, "gameSystemBind json: " + json);
            ToolManager.Instance.HttpRequest(_url + "/dnwx/game/bind/v"+_ver, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Log.Debug(Tag, "gameSystemBind response: " + response);
                    var jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200")
                    {
                        CoreManager.Instance.ReportUserDataCallBack("bind#true#" + response);
                    }
                    else
                    {
                        CoreManager.Instance.ReportUserDataCallBack("bind#false#" + response);
                    }
                },
                errMsg =>
                {
                    Log.Debug(Tag, "gameSystemBind errMsg: " + errMsg);
                    CoreManager.Instance.ReportUserDataCallBack("bind#false#" + errMsg);
                }
            );
        }
        
        public override void gameSystemExchangeData(string loginId, int lv, int level, int gold, string itemList, string wxId, string wxName, string wxHead)
        {
            var sharePos = "";
            var shareLoginId = "";
            var oldLoginId = "";
            var oldOpenId = "";
            var option = StarkSDK.s_ContainerEnv.GetLaunchOptionsSync();
            if (Wb.Data.mQuery != null && Data.mQuery.Count > 0)
            { 
                foreach (KeyValuePair<string, string> kv in Data.mQuery)
                {
                    if (kv.Value != null && !option.Query.ContainsKey(kv.Key))
                    {
                        option.Query.Add(kv.Key, kv.Value);
                    }
                }
            }
            if (option != null && option.Query != null && option.Query.Count > 0)
            {
                if (option.Query.ContainsKey("sharePos"))
                {
                    sharePos = option.Query["sharePos"];
                }
                
                if (option.Query.ContainsKey("shareLoginId"))
                {
                    shareLoginId = option.Query["shareLoginId"];
                }
                if (option.Query.ContainsKey("oldLoginId"))
                {
                    oldLoginId = option.Query["oldLoginId"];
                }
                if (option.Query.ContainsKey("oldOpenId"))
                {
                    oldOpenId = option.Query["oldOpenId"];
                }
            }

            var dic = new Dictionary<string, string>
            {
                { "cmd", "1003" },
                { "loginId", loginId },
                { "lv", "" + lv },
                { "level", "" + level },
                { "gold", "" + gold },
                { "accountType", "1" },
                { "itemList", "" + itemList },
                { "wxid", "" + Data.openid },
                { "wxname", "" + RemoveEmoji(wxName) },
                { "wxhead", "" + wxHead },
                { "pid", "" + Data.appid },
                { "appid", "" + Data.appid },
                { "sharePos", sharePos },
                { "shareLoginId", shareLoginId },
                { "oldLoginId", oldLoginId },
                { "oldWxid", oldOpenId },
                { "timestamp", "" + TimeUtils.GetCurrentTimeMs() },
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Log.Debug(Tag, "gameSystemExchangeData json: " + json);
            ToolManager.Instance.HttpRequest(_url + "/dnwx/game/login/v"+_ver, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Log.Debug(Tag, "gameSystemExchangeData response: " + response);
                    var jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200")
                    {
                        CoreManager.Instance.ReportUserDataCallBack("exchange#true#" + response);
                    }
                    else
                    {
                        CoreManager.Instance.ReportUserDataCallBack("exchange#false#" + response);
                    }
                },
                errMsg =>
                {
                    Log.Debug(Tag, "gameSystemExchangeData errMsg: " + errMsg);
                    CoreManager.Instance.ReportUserDataCallBack("exchange#false#" + errMsg);
                }
            );
        }
        
        public override void gameSystemInviteShare(string loginId)
        {
            var dic = new Dictionary<string, string>
            {
                { "appid", "" + GetAppid() },
                { "pid", "" + GetPrjid() },
                { "loginId", "" + loginId },
                { "timestamp", "" + TimeUtils.GetCurrentTimeMs() }
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Log.Debug(Tag, "gameSystemInviteShare json: " + json);
            ToolManager.Instance.HttpRequest(_url + "/dnwx/share/inviteShare/v"+_ver, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Log.Debug(Tag, "gameSystemInviteShare response: " + response);
                    var jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200")
                    {
                        CoreManager.Instance.ReportUserDataCallBack("inviteShare#true#" + response);
                    }
                    else
                    {
                        CoreManager.Instance.ReportUserDataCallBack("inviteShare#false#" + response);
                    }
                },
                errMsg =>
                {
                    Log.Debug(Tag, "gameSystemInviteShare errMsg: " + errMsg);
                    CoreManager.Instance.ReportUserDataCallBack("inviteShare#false#" + errMsg);
                }
            );
        }

        public override void gameSystemInviteAward(string loginId, string posId)
        {
            var dic = new Dictionary<string, string>
            {
                { "appid", "" + GetAppid() },
                { "pid", "" + GetPrjid() },
                { "loginId", "" + loginId },
                { "posId", "" + posId },
                { "timestamp", "" + TimeUtils.GetCurrentTimeMs() }
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Log.Debug(Tag, "gameSystemInviteAward json: " + json);
            ToolManager.Instance.HttpRequest(_url + "/dnwx/share/inviteAward/v"+_ver, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Log.Debug(Tag, "gameSystemInviteAward response: " + response);
                    var jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200")
                    {
                        CoreManager.Instance.ReportUserDataCallBack("inviteAward#true#" + response);
                    }
                    else
                    {
                        CoreManager.Instance.ReportUserDataCallBack("inviteAward#false#" + response);
                    }
                },
                errMsg =>
                {
                    Log.Debug(Tag, "gameSystemInviteAward errMsg: " + errMsg);
                    CoreManager.Instance.ReportUserDataCallBack("inviteAward#false#" + errMsg);
                }
            );
        }

        public override void gameSystemGiftPanel(string loginId)
        {
            var dic = new Dictionary<string, string>
            {
                { "appid", "" + GetAppid() },
                { "pid", "" + GetPrjid() },
                { "loginId", "" + loginId },
                { "timestamp", "" + TimeUtils.GetCurrentTimeMs() }
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Log.Debug(Tag, "gameSystemGiftPanel json: " + json);
            ToolManager.Instance.HttpRequest(_url + "/dnwx/share/giftPanel/v"+_ver, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Log.Debug(Tag, "gameSystemGiftPanel response: " + response);
                    var jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200")
                    {
                        CoreManager.Instance.ReportUserDataCallBack("giftPanel#true#" + response);
                    }
                    else
                    {
                        CoreManager.Instance.ReportUserDataCallBack("giftPanel#false#" + response);
                    }
                },
                errMsg =>
                {
                    Log.Debug(Tag, "gameSystemGiftPanel errMsg: " + errMsg);
                    CoreManager.Instance.ReportUserDataCallBack("giftPanel#false#" + errMsg);
                }
            );
        }

        public override void gameSystemGiftShare(string loginId)
        {
            var dic = new Dictionary<string, string>
            {
                { "appid", "" + GetAppid() },
                { "pid", "" + GetPrjid() },
                { "loginId", "" + loginId },
                { "timestamp", "" + TimeUtils.GetCurrentTimeMs() }
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Log.Debug(Tag, "gameSystemGiftShare json: " + json);
            ToolManager.Instance.HttpRequest(_url + "/dnwx/share/giftShare/v"+_ver, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Log.Debug(Tag, "gameSystemGiftShare response: " + response);
                    var jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200")
                    {
                        CoreManager.Instance.ReportUserDataCallBack("giftShare#true#" + response);
                    }
                    else
                    {
                        CoreManager.Instance.ReportUserDataCallBack("giftShare#false#" + response);
                    }
                },
                errMsg =>
                {
                    Log.Debug(Tag, "gameSystemGiftShare errMsg: " + errMsg);
                    CoreManager.Instance.ReportUserDataCallBack("giftShare#false#" + errMsg);
                }
            );
        }

        public override void gameSystemGiftEnter(string loginId)
        {
            var shareGiftInfo = "";
            var option = StarkSDK.s_ContainerEnv.GetLaunchOptionsSync();
            if (Wb.Data.mQuery != null && Data.mQuery.Count > 0)
            { 
                foreach (KeyValuePair<string, string> kv in Data.mQuery)
                {
                    if (kv.Value != null && !option.Query.ContainsKey(kv.Key))
                    {
                        option.Query.Add(kv.Key, kv.Value);
                    }
                }
            }
            if (option?.Query != null && option.Query.Count > 0)
            {
                if (option.Query.ContainsKey("shareGiftInfo"))
                {
                    shareGiftInfo = option.Query["shareGiftInfo"];
                }
            }
            
            var dic = new Dictionary<string, string>
            {
                { "appid", "" + GetAppid() },
                { "pid", "" + GetPrjid() },
                { "loginId", "" + loginId },
                { "shareGiftInfo","" + shareGiftInfo },
                { "timestamp", "" + TimeUtils.GetCurrentTimeMs() }
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Log.Debug(Tag, "gameSystemGiftEnter json: " + json);
            ToolManager.Instance.HttpRequest(_url + "/dnwx/share/giftEnter/v"+_ver, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Log.Debug(Tag, "gameSystemGiftEnter response: " + response);
                    var jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200")
                    {
                        CoreManager.Instance.ReportUserDataCallBack("giftEnter#true#" + response);
                    }
                    else
                    {
                        CoreManager.Instance.ReportUserDataCallBack("giftEnter#false#" + response);
                    }
                },
                errMsg =>
                {
                    Log.Debug(Tag, "gameSystemGiftEnter errMsg: " + errMsg);
                    CoreManager.Instance.ReportUserDataCallBack("giftEnter#false#" + errMsg);
                }
            );
        }

        public override void gameSystemGiftAward(string loginId, string awardType, string receiveId, string shareGiftInfo)
        {
            var dic = new Dictionary<string, string>
            {
                { "appid", "" + GetAppid() },
                { "pid", "" + GetPrjid() },
                { "loginId", "" + loginId },
                { "awardType", "" + awardType },
                { "receiveId", "" + receiveId },
                { "shareGiftInfo","" + shareGiftInfo },
                { "timestamp", "" + TimeUtils.GetCurrentTimeMs() }
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Log.Debug(Tag, "gameSystemGiftAward json: " + json);
            ToolManager.Instance.HttpRequest(_url + "/dnwx/share/giftAward/v"+_ver, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Log.Debug(Tag, "gameSystemGiftAward response: " + response);
                    var jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200")
                    {
                        CoreManager.Instance.ReportUserDataCallBack("giftAward#true#" + response);
                    }
                    else
                    {
                        CoreManager.Instance.ReportUserDataCallBack("giftAward#false#" + response);
                    }
                },
                errMsg =>
                {
                    Log.Debug(Tag, "gameSystemGiftAward errMsg: " + errMsg);
                    CoreManager.Instance.ReportUserDataCallBack("giftAward#false#" + errMsg);
                }
            );
        }

        public override void gameSystemShareAppMessage(string info)
        {
            var data = Wb.LitJson.JsonMapper.ToObject(info);
            var query = "sharePos=" + data["sharePos"] + "&shareLoginId=" + data["shareLoginId"] + "&shareGiftInfo=" + data["shareGiftInfo"];
            Log.Debug(Tag, "用户系统分享 data = : " + query);
            Wb.SocialManager.Instance.ShareAppMessage("invite_share", query);
        }

        public override void gameSystemUpdateWxInfo(string loginId, string wxName, string wxHead)
        {
            var dic = new Dictionary<string, string>
            {
                { "appid", "" + GetAppid() },
                { "pid", "" + GetPrjid() },
                { "loginId", "" + loginId },
                { "wxid", "" + Data.openid },
                { "wxname", "" + RemoveEmoji(wxName) },
                { "wxhead","" + wxHead },
                { "timestamp", "" + TimeUtils.GetCurrentTimeMs() }
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Log.Debug(Tag, "gameSystemUpdateWxInfo json: " + json);
            ToolManager.Instance.HttpRequest(_url + "/dnwx/game/updateWxInfo/v"+_ver, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Log.Debug(Tag, "gameSystemUpdateWxInfo response: " + response);
                    var jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200")
                    {
                        CoreManager.Instance.ReportUserDataCallBack("updateWxInfo#true#" + response);
                    }
                    else
                    {
                        CoreManager.Instance.ReportUserDataCallBack("updateWxInfo#false#" + response);
                    }
                },
                errMsg =>
                {
                    Log.Debug(Tag, "gameSystemUpdateWxInfo errMsg: " + errMsg);
                    CoreManager.Instance.ReportUserDataCallBack("updateWxInfo#false#" + errMsg);
                }
            );
        }

        public override void gameSystemGetRankConfig(string loginId)
        {
            var systemInfo = GetSystemInfo();
            var dic = new Dictionary<string, string>
            {
                { "appid", "" + GetAppid() },
                { "pid", "" + GetPrjid() },
                { "loginId", "" + loginId },
                { "chaid", "" + Data.channel },
                { "pkgName", "" },
                { "os", "" + systemInfo.system},
                { "timestamp", "" + TimeUtils.GetCurrentTimeMs() }
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Log.Debug(Tag, "gameSystemGetRankConfig json: " + json);
            ToolManager.Instance.HttpRequest(_url + "/dnwx/rank/config/v"+_ver, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Log.Debug(Tag, "gameSystemGetRankConfig response: " + response);
                    var jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200")
                    {
                        CoreManager.Instance.ReportUserDataCallBack("rankConfig#true#" + response);
                    }
                    else
                    {
                        CoreManager.Instance.ReportUserDataCallBack("rankConfig#false#" + response);
                    }
                },
                errMsg =>
                {
                    Log.Debug(Tag, "gameSystemGetRankConfig errMsg: " + errMsg);
                    CoreManager.Instance.ReportUserDataCallBack("rankConfig#false#" + errMsg);
                }
            );
        }

        public override void gameSystemUpdateRankScore(string loginId, string rankId, int score)
        {
            var systemInfo = GetSystemInfo();
            var dic = new Dictionary<string, string>
            {
                { "appid", "" + GetAppid() },
                { "pid", "" + GetPrjid() },
                { "loginId", "" + loginId },
                { "chaid", "" + Data.channel },
                { "pkgName", "" },
                { "os",  "" + systemInfo.system },
                { "rankId", "" + rankId },
                { "score", "" + score },
                { "timestamp", "" + TimeUtils.GetCurrentTimeMs() }
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Log.Debug(Tag, "gameSystemUpdateRankScore json: " + json);
            ToolManager.Instance.HttpRequest(_url + "/dnwx/rank/upScore/v"+_ver, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Log.Debug(Tag, "gameSystemUpdateRankScore response: " + response);
                    var jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200")
                    {
                        CoreManager.Instance.ReportUserDataCallBack("rankUpScore#true#" + response);
                    }
                    else
                    {
                        CoreManager.Instance.ReportUserDataCallBack("rankUpScore#false#" + response);
                    }
                },
                errMsg =>
                {
                    Log.Debug(Tag, "gameSystemUpdateRankScore errMsg: " + errMsg);
                    CoreManager.Instance.ReportUserDataCallBack("rankUpScore#false#" + errMsg);
                }
            );
        }

        public override void gameSystemGetRankList(string loginId, string rankId, int pageNum)
        {
            var systemInfo = GetSystemInfo();
            var dic = new Dictionary<string, string>
            {
                { "appid", "" + GetAppid() },
                { "pid", "" + GetPrjid() },
                { "loginId", "" + loginId },
                { "chaid", "" + Data.channel },
                { "pkgName", "" },
                { "os",  "" + systemInfo.system},
                { "rankId", "" + rankId },
                { "pageNum", "" + pageNum },
                { "timestamp", "" + TimeUtils.GetCurrentTimeMs() }
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Log.Debug(Tag, "gameSystemGetRankList json: " + json);
            ToolManager.Instance.HttpRequest(_url + "/dnwx/rank/rankList/v"+_ver, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Log.Debug(Tag, "gameSystemGetRankList response: " + response);
                    var jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200")
                    {
                        CoreManager.Instance.ReportUserDataCallBack("rankList#true#" + response);
                    }
                    else
                    {
                        CoreManager.Instance.ReportUserDataCallBack("rankList#false#" + response);
                    }
                },
                errMsg =>
                {
                    Log.Debug(Tag, "gameSystemGetRankList errMsg: " + errMsg);
                    CoreManager.Instance.ReportUserDataCallBack("rankList#false#" + errMsg);
                }
            );
        }

        public override void gameSystemLockLogin(string loginId)
        {
            var multiLogin = ""; // ""{\\\"deviceId\\\":\\\"" + Data.openid + "\\\"}";
            var systemInfo = GetSystemInfo();
            var dic = new Dictionary<string, string>
            {
                { "appid", "" + GetAppid() },
                { "pid", "" + GetPrjid() },
                { "loginId", "" + loginId },
                { "chaid", "" + Data.channel },
                { "pkgName", "" },
                { "os",  "" + systemInfo.system},
                { "multiLogin", "" + multiLogin },
                { "timestamp", "" + TimeUtils.GetCurrentTimeMs() }
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Log.Debug(Tag, "gameSystemLockLogin json: " + json);
            ToolManager.Instance.HttpRequest(_url + "/dnwx/game/lockLogin/v"+_ver, "value=" + ToolManager.Instance.Base64Encode(json), response => {
                    Log.Debug(Tag, "gameSystemLockLogin response: " + response);
                    var jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200")
                    {
                        CoreManager.Instance.ReportUserDataCallBack("lock#true#" + response);
                    }
                    else
                    {
                        CoreManager.Instance.ReportUserDataCallBack("lock#false#" + response);
                    }
                },
                errMsg =>
                {
                    Log.Debug(Tag, "gameSystemLockLogin errMsg: " + errMsg);
                    CoreManager.Instance.ReportUserDataCallBack("lock#false#" + errMsg);
                }
            );
        }

        public override void gameSystemGetServerTime()
        {
            ToolManager.Instance.HttpRequest(_url + "/getTime", "value=",response => {
                    Log.Debug(Tag, "gameSystemGetServerTime response: " + response);
                    CoreManager.Instance.ReportUserDataCallBack("time#true#" + response);
                },
                errMsg =>
                {
                    Log.Debug(Tag, "gameSystemGetServerTime errMsg: " + errMsg);
                    CoreManager.Instance.ReportUserDataCallBack("time#false#" + errMsg);
                }
            );
        }
        
        public override void ReportSubscribe(string url, string templateId)
        {
            var dic = new Dictionary<string, string>
            {
                { "appid", "" + GetAppid() },
                { "openid", "" + Data.openid },
                { "template_id", "" + templateId },
                { "timestamp", "" + TimeUtils.GetCurrentTimeMs() }
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Log.Debug(Tag, "ReportSubscribe json: " + json);
            ToolManager.Instance.HttpRequest(url, "value=" + ToolManager.Instance.Base64Encode(json), response => {
                    Log.Debug(Tag, "ReportSubscribe response: " + response);
                    var jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200")
                    {
                        CoreManager.Instance.ReportUserDataCallBack("reportSubscribe#true#" + response);
                    }
                    else
                    {
                        CoreManager.Instance.ReportUserDataCallBack("reportSubscribe#false#" + response);
                    }
                },
                errMsg =>
                {
                    Log.Debug(Tag, "ReportSubscribe errMsg: " + errMsg);
                    CoreManager.Instance.ReportUserDataCallBack("reportSubscribe#false#" + errMsg);
                }
            );
        }
        
        /// <summary>
        /// 获取邮件配置
        /// </summary>
        public override void GetMailConfig(string userId) 
        {
            var dic = new Dictionary<string, string>
            {
                { "userid", "" + userId },
                { "appid", "" + GetAppid() },
                { "lsn", "" },
                { "pid", "" + GetPrjid() },
                { "idfa", "" },
                { "aid", "" + Data.openid },
                { "timestamp", "" + TimeUtils.GetCurrentTimeMs() }
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Log.Debug(Tag, "GetMailConfig request: " + json);
            ToolManager.Instance.HttpRequest(MiniDY.Url.Mail, "value=" + ToolManager.Instance.Base64Encode(json), response => {
                    Log.Debug(Tag, "GetMailConfig response: " + response);
                    var jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200")
                    {
                        CoreManager.Instance.ReportUserDataCallBack("mail#true#" + response);
                    }
                    else
                    {
                        CoreManager.Instance.ReportUserDataCallBack("mail#false#" + response);
                    }
                },
                errMsg =>
                {
                    Log.Debug(Tag, "GetMailConfig errMsg: " + errMsg);
                    CoreManager.Instance.ReportUserDataCallBack("mail#false#" + errMsg);
                }
            );
        }

        /// <summary>
        /// 获取黑名单配置
        /// </summary>
        public override void GetBlackConfig(string userId) 
        {
            var dic = new Dictionary<string, string>
            {
                { "userid", "" + userId },
                { "appid", "" + GetAppid() },
                { "lsn", "" },
                { "pid", "" + GetPrjid() },
                { "idfa", "" },
                { "aid", "" + Data.openid },
                { "timestamp", "" + TimeUtils.GetCurrentTimeMs() }
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Log.Debug(Tag, "GetBlackConfig request: " + json);
            ToolManager.Instance.HttpRequest(MiniDY.Url.Black, "value=" + ToolManager.Instance.Base64Encode(json), response => {
                    Log.Debug(Tag, "GetBlackConfig response: " + response);
                    var jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200")
                    {
                        CoreManager.Instance.ReportUserDataCallBack("black#true#" + response);
                    }
                    else
                    {
                        CoreManager.Instance.ReportUserDataCallBack("black#false#" + response);
                    }
                },
                errMsg =>
                {
                    Log.Debug(Tag, "GetBlackConfig errMsg: " + errMsg);
                    CoreManager.Instance.ReportUserDataCallBack("black#false#" + errMsg);
                }
            );
        }
        
        private static string RemoveEmoji(string str)
        {
            str = System.Text.RegularExpressions.Regex.Replace(str, @"\p{Cs}", "");
            try
            {
                var sb = new System.Text.StringBuilder();
                //关键代码
                foreach (var a in str)
                {
                    var bts = System.Text.Encoding.UTF32.GetBytes(a.ToString());
                    if (bts[0] == 253 && bts[1] == 255)
                    {
                        //表情符
                        //str = str.Replace(a.ToString(), "");
                    }
                    else
                    {
                        sb.Append(a);
                    }
                }
                return sb.ToString();
            }
            catch (Exception)
            {
                return str;
            }
        }

        public override void MsgSecCheck(string content, string scene, string openid, string title, string nickname, string signature)
        {
            if (CanIUse.SensitiveWordCheck)
            {
                StarkSDK.API.SensitiveWordCheck(content, 
                    b =>
                {
                    //true 有敏感词 false 没有敏感词
                    var suggest = b ? "risky" : "pass";
                    CoreManager.Instance.MsgSecCheckCallBack(suggest + "#" + content);
                }, s =>
                {
                    CoreManager.Instance.MsgSecCheckCallBack( "fail#" + content);
                });
            }
            else
            {
                Log.Debug(Tag, "SensitiveWordCheck not support in this version of sdk !!!");
                CoreManager.Instance.MsgSecCheckCallBack( "fail#" + content);
            }
        }

        public override void InitGameConfig(int ver)
        {
            if (string.IsNullOrEmpty(Data.openid))
            {
                Log.Error("Error", "=============== sdk还未初始化完成，调用时机过早会导致数据异常 ===============");
            }
            
            var channel = Wb.Extend.WbPlayerPrefs.GetString("customChannel", "");
            if (channel.Length == 0) {
                channel = "all";
            }
            var version = GetVerName();
            if (!CanIUse.GamePublishVersion) 
            {
                version = "all";
            } 
            var info = GetSystemInfo();
            var platform = "win";
            if (info?.platform != null && info.platform.Length > 0)
            {
                platform = info.platform;
            }

            var dic = new Dictionary<string, string>
            {
                { "appid", Data.appid },
                { "channel", channel },
                { "versionName", version },
                { "platform", platform },
                { "prjid", Data.appid },
                { "ver", "v" + ver },
                { "imei", Data.openid },
                { "oaid", Data.openid },
                { "lsn", Data.openid },
                { "timestamp", "" + TimeUtils.GetCurrentTimeMs() }
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            var param = "";
            foreach (var k in dic)
            {
                param = param + k.Key + "=" + k.Value + "&";
            }
            param = param + "sign=" + md5Str;
            Log.Debug(Tag, "InitGameConfig request: " + param);
            ToolManager.Instance.HttpRequest(MiniDY.Url.OnLine, "value=" + ToolManager.Instance.Base64Encode(param), response => {
                    Log.Debug(Tag, "InitGameConfig response: " + response);
                    var jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200")
                    {
                        Log.Debug(Tag, "InitGameConfig response data: " + jsonData["data"].ToJson());
                        Wb.Extend.WbPlayerPrefs.SetString("gameConfig", jsonData["data"].ToJson());
                        Wb.Extend.WbPlayerPrefs.Save();
                        CoreManager.Instance.GetGameConfigCallBack("0");
                    }
                    else
                    {
                        CoreManager.Instance.GetGameConfigCallBack("1");
                    }
                },
                errMsg =>
                {
                    Log.Debug(Tag, "InitGameConfig errMsg: " + errMsg);
                    CoreManager.Instance.GetGameConfigCallBack("1");
                }
            );
        }

        public override string GetConfigValue(string key)
        {
            var info = Wb.Extend.WbPlayerPrefs.GetString("gameConfig", "");
            if (info.Length > 0 && info.Contains(key))
            {
                var jsonData = Wb.LitJson.JsonMapper.ToObject(info);
                return jsonData[key].ToString();
            }
            return "";
        }

        public override void UseCDKey(string dhm)
        {
            var channel = Wb.Extend.WbPlayerPrefs.GetString("customChannel", "");
            if (channel.Length == 0) {
                channel = "wx";
            }
            var dic = new Dictionary<string, string>
            {
                { "appid", Data.appid },
                { "channel", channel },
                { "pid", Data.appid },
                { "code", dhm },
                { "deviceId", Data.openid },
                { "timestamp", "" + TimeUtils.GetCurrentTimeMs() }
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Log.Debug(Tag, "UseCDKey request: " + json);
            ToolManager.Instance.HttpRequest(MiniDY.Url.CdKey, "value=" + ToolManager.Instance.Base64Encode(json), response => {
                    Log.Debug(Tag, "UseCDKey response: " + response);
                    var jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200")
                    {
                        CoreManager.Instance.CDKeyCallBack(jsonData["value"] + "#" + jsonData["code"] +"#"+ jsonData["message"]);
                    }
                    else
                    {
                        CoreManager.Instance.CDKeyCallBack("0#" + jsonData["code"] + "#" + jsonData["retMsg"]);
                    }
                },
                errMsg =>
                {
                    Log.Debug(Tag, "UseCDKey errMsg: " + errMsg);
                    CoreManager.Instance.CDKeyCallBack("0#404#网络问题");
                }
            );
        }

        public override bool CDKeyIsSupport()
        {
            return true;
        }

        public override StarkSystemInfo GetSystemInfo()
        {
            var platform = "unknown";
#if UNITY_ANDROID
            platform = "android";
#endif
#if UNITY_IOS
            platform = "ios";
#endif
            return CanIUse.GetSystemInfo ? StarkSDK.API.GetSystemInfo() : new StarkSystemInfo
            {
                platform = platform,
                model = "unknown",
                brand = "unknown",
                system = platform
            };
        }

        public override void SetLoginId(string accountId)
        {
            Wb.Extend.WbPlayerPrefs.SetString("loginId", accountId);
            Wb.Extend.WbPlayerPrefs.Save();
        }
        
        public override void GetLocationInfo() 
        {
            ToolManager.Instance.HttpStreamRequest(MiniDY.Url.Location, "", "l", s =>
            {
                // Log.Debug(Tag, "GetLocationInfo response: " + s);
                CoreManager.Instance.LocationCallBack("success#" + s);
            }, s =>
            {
                // Log.Debug(Tag, "GetLocationInfo errMsg: " + s);
                CoreManager.Instance.LocationCallBack("fail#" + s);
            });
        }
        
        /// <summary>
        /// 获取小游戏版本
        /// </summary>
        /// <returns>游戏发布版本号，发布版本时发布工具中指定的版本号</returns>
        public override string GetVerName()
        {
            var version = "";
            var versionType = StarkSDK.s_ContainerEnv.GetVersionType();
            if (versionType == VersionType.None || versionType == VersionType.Test)
            {
                version = "develop";
                return version;
            }
            if (versionType == VersionType.Perview)
            {
                version = "trial";
                return version;
            }
            if (CanIUse.GamePublishVersion) {
                version = StarkSDK.API.GamePublishVersion;
            }
            return version;
        }

        public override void GetLoginNoticeConfig() 
        {
            Log.Debug(Tag, "GetLoginNoticeConfig 功能暂未实现");
        }

        public override void GetGameNoticeConfig()
        {
            Log.Debug(Tag, "GetGameNoticeConfig 功能暂未实现");
        }

        /// <summary>
        /// sdk init 事件上报
        /// </summary>
        private void ReportInitSdk()
        {
            var ret = Wb.Extend.WbPlayerPrefs.GetInt("dnsdkInit", 0);
            if (ret != 0)
            {
                //只上报一次，避免重复上报
                Log.Debug(Tag, "init 已上报！");
                return;
            }
            Wb.Extend.WbPlayerPrefs.SetInt("dnsdkInit", 1);
            TjManager.Instance.TJCustomEvent("init");
        }

        /// <summary>
        /// 初始化上报
        /// </summary>
        private void InitLaunch()
        {
            var ret = Wb.Extend.WbPlayerPrefs.GetInt("init_launch", 0);
            if (ret != 0)
            {
                //只上报一次，避免重复上报
                Log.Debug(Tag, "init_launch 已上报！");
                return;
            }
            Wb.Extend.WbPlayerPrefs.SetInt("init_launch", 1);
            TjManager.Instance.TJCustomEvent("init_launch"); 
        }
    }
}
#endif