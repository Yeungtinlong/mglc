#if DY_MINI_GAME
using System;
using UnityEngine;
using StarkSDKSpace;
using System.Reflection;
using StarkSDKSpace.UNBridgeLib.LitJson;
using System.Collections.Generic;
using System.Linq;
using Wb.Extend;

namespace Wb
{
    //全局参数
    public static class Data
    {
        public static string openid = "";
        public static string ptOpenid = "";
        public static string unionid = "";
        public static string usercode = "";  
        public static string opencode = "";
        public static string provider = "";
        public static string appid = "";
        public static string appKey = "";
        public static string offerId = "";
        public static string cloudEnv = "";
        public static string channel = "";
        public static string dnsdkVersion = "v1.1.0";
        public static int payRate = 10;
        public static Dictionary<string, string> mQuery = new Dictionary<string, string>();
    }

    public class CoreDy : CoreBase
    {
        private const string Tag = "Core";
        private ShareData _shareData = null;
        public override void init() 
        {
        }

        /// <summary>
        /// 小游戏sdk初始化
        /// </summary>
        /// <param name="appid"></param>
        /// <param name="appKey"></param>
        /// <param name="offerId">米大师侧申请的应用ID</param>
        /// <param name="cloudEnv">云函数的环境ID</param>
        /// <param name="payRate">根据小游戏平台配置支付时设置的支付比例（1：1、1：10、1：100）确认传1、10、100</param>
        /// <param name="gravityEngineToken"></param>
        public override void miniGameInit(string appid, string appKey, string offerId, string cloudEnv, int payRate, string gravityEngineToken)
        {
            Data.provider = "tt";
            Data.channel = "";
            Data.appid = appid;
            Data.appKey = appKey;
            Data.offerId = offerId;
            Data.cloudEnv = cloudEnv;
            Data.payRate = payRate;

            Log.Error(Tag, "小游戏sdk初始化 miniGameInit pt = " + Data.provider);
            InitChannel();
            //获取到openid再进行其他处理
            InitData(()=> {
                InitPay();
                InitShareData();
                InitAd();
            });
        }

        public override void InitMockConfig(string appid, string pid, string appKey)
        {
            Data.appid = appid;
            Data.appKey = appKey;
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
                    if(Data.mQuery.Count > 1)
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
                    var account = StarkSDK.API.PlayerPrefs.GetString("dnsdkBuyAccount", "");
                    if (account == "") {
                        if (query != null && query.Count > 0 && query.ContainsKey("account")) {
                            StarkSDK.API.PlayerPrefs.SetString("dnsdkBuyAccount", query["account"]);
                            StarkSDK.API.PlayerPrefs.Save();
                        }
                    }
                    //设置投放渠道
                    var buyChannel = StarkSDK.API.PlayerPrefs.GetString("dnsdkBuyChannel", "");
                    if (buyChannel == "") {
                        if (query != null && query.Count > 0 && query.ContainsKey("channel")) {
                            StarkSDK.API.PlayerPrefs.SetString("dnsdkBuyChannel", query["channel"]);
                            StarkSDK.API.PlayerPrefs.Save();
                        }
                    }
                    //初始化渠道
                    var channel = StarkSDK.API.PlayerPrefs.GetString("customChannel", "");
                    if (channel == "") {
                        if (query != null && query.Count > 0 && query.ContainsKey("channel")) {
                            channel = query["channel"];
                            StarkSDK.API.PlayerPrefs.SetString("customChannel", channel);
                            StarkSDK.API.PlayerPrefs.Save();
                            Data.channel = channel;
                        } 
                    } else {
                        Data.channel = channel;
                    }
                }
            }
        }

        /// <summary>
        /// 初始化基础参数
        /// </summary>
        private void InitData(Action func) 
        {
            var unionid = StarkSDK.API.PlayerPrefs.GetString("dnsdkUnionid", "");
            if (unionid.Length > 0)
            {
                Data.unionid = unionid;
            }

            var usercode = StarkSDK.API.PlayerPrefs.GetString("dnsdkUserCode", "");
            if (usercode.Length > 0)
            {
                Data.usercode = usercode;
            }

            var opencode = StarkSDK.API.PlayerPrefs.GetString("dnsdkOpenCode", "");
            if (opencode.Length > 0)
            {
                Data.opencode = opencode;
            }

            var openid = StarkSDK.API.PlayerPrefs.GetString("dnsdkOpenid", "");
            Log.Debug(Tag, "dnsdkOpenid =" + openid);
            // if (openid.Length > 0 && usercode.Length > 0)
            // {
            //     Log.Debug(Tag, "使用本地存储的dnsdkOpenid：" + openid + ", usercode：" + usercode);
            //     Data.openid = openid;
            //     var ptOpenid = StarkSDK.API.PlayerPrefs.GetString("dnsdkPtOpenid", "");
            //     Data.ptOpenid = ptOpenid;
            //     if (ptOpenid.Length <= 0)
            //     {
            //         InitPtOpenid(openId =>
            //         {
            //             TjManager.Instance.LoginPost();
            //         });
            //     }
            //     else
            //     {
            //         TjManager.Instance.LoginPost();
            //     }
            //     func?.Invoke();
            //     CoreManager.Instance.SdkInitCallBack("true#"+Data.openid+"#"+Data.usercode);
            //     return;
            // }
            // Log.Debug(Tag, "本地没有dnsdkOpenid和usercode进行网络请求");
            InitOpenid(openId => {
                Log.Debug(Tag, "回调开始执行 openid: " + Data.openid);
                TjManager.Instance.LoginPost();
                func?.Invoke();
            });
        }

        private void InitOpenid(Action<string> func = null)
        {
            TjManager.Instance.TJCustomEvent("openid_start", new Dictionary<string, string>
            {
                {"param", "0"}
            });
            StarkSDK.API.GetAccountManager().Login((code, anonymousCode, isLogin) =>
                {
                    var systemInfo = GetSystemInfo();
                    var requestData = "appid=" + Data.appid + "&js_code=" + code + "&channel=" + Data.provider + "&platform=" + systemInfo.platform;
                    Log.Debug(Tag, "获取openid 请求");
                    ToolManager.Instance.HttpRequest(MiniDY.Url.Login, requestData, response => 
                    {
                        Log.Debug(Tag, "获取openid 返回");
                        var jsonData = JsonMapper.ToObject(response);
                        if (jsonData.ContainsKey("openid"))
                        {
                            Data.openid = jsonData["openid"].ToString();
                            Data.ptOpenid = Data.openid;
                            var openid = StarkSDK.API.PlayerPrefs.GetString("dnsdkOpenid", "");
                            if (openid.Trim().Length > 0 && !openid.Equals(Data.openid))
                            {
                                Log.Debug(Tag, "本地存储的openid: " + openid);
                                Log.Debug(Tag, "请求获取到的openid: " + Data.openid);
                                Log.Error(Tag, "openid获取成功，与本地保存的openid不一致清空本地数据");
                                StarkSDK.API.PlayerPrefs.DeleteAll();
                            }
                            Log.Debug(Tag, "获取成功");
                            Data.openid = jsonData["openid"].ToString();
                            StarkSDK.API.PlayerPrefs.SetString("dnsdkOpenid", Data.openid);
                            StarkSDK.API.PlayerPrefs.SetString("dnsdkPtOpenid", Data.openid);
                            if (jsonData.ContainsKey("usercode"))
                            {
                                Data.usercode = jsonData["usercode"].ToString();
                                StarkSDK.API.PlayerPrefs.SetString("dnsdkUserCode", Data.usercode);
                                
                            }
                            if (jsonData.ContainsKey("unionid"))
                            {
                                Data.unionid = jsonData["unionid"].ToString();
                                StarkSDK.API.PlayerPrefs.SetString("dnsdkUnionid", Data.unionid);
                            }
                            StarkSDK.API.PlayerPrefs.Save();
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
                            CoreManager.Instance.SdkInitCallBack("true#"+Data.openid+"#"+Data.usercode);
                        } 
                        else
                        {
                            Log.Error(Tag, "获取openid 失败 response: " + response);
                            TjManager.Instance.TJCustomEvent("openid_end", new Dictionary<string, string>
                            {
                                {"param", "0"},
                                {"errcode", "-1"}
                            });
                            func?.Invoke(Data.openid);
                            CoreManager.Instance.SdkInitCallBack("false#"+Data.openid+"#"+Data.usercode);
                        }
                    }, 
                    errMsg => {
                        Log.Error(Tag, "获取openid 失败 errMsg: " + errMsg, true);
                        func?.Invoke(Data.openid);
                        TjManager.Instance.TJCustomEvent("openid_end", new Dictionary<string, string>
                            {
                                {"param", "0"},
                                {"errcode", "-1"}
                            });
                        CoreManager.Instance.SdkInitCallBack("false#"+Data.openid+"#"+Data.usercode);
                    });
                },
                (msg) => {
                    Log.Error(Tag, "获取openid 失败 msg: " + msg);
                    func?.Invoke(Data.openid);
                    TjManager.Instance.TJCustomEvent("openid_end", new Dictionary<string, string>
                        {
                            {"param", "0"},
                            {"errcode", "-1"}
                        });
                    CoreManager.Instance.SdkInitCallBack("false#"+Data.openid+"#"+Data.usercode);
                },
            true);
        }

        private void InitPtOpenid(Action<string> func = null)
        {
            var ptOpenid = StarkSDK.API.PlayerPrefs.GetString("dnsdkPtOpenid", "");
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
                Log.Error(Tag, "当前宿主的Container版本过低，不可使用该接口");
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
            string openCode = StarkSDK.API.PlayerPrefs.GetString("dnsdkOpenCode", "");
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
                    StarkSDK.API.PlayerPrefs.SetString("dnsdkOpenCode", h.ToString());
                    StarkSDK.API.PlayerPrefs.Save();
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
            ADManager.Instance.init();
        }
        
        private void InitShareData()
        {
            var channel = StarkSDK.API.PlayerPrefs.GetString("customChannel", "");;
            channel = channel.Length > 0 ? channel : "all";
            ToolManager.Instance.HttpRequest(MiniDY.Url.Share, "appid=" + Data.appid + "&channel=" + channel, 
                info => {
                    Log.Debug(Tag, "获取分享配置 info：" + info);
                    var jsonData = JsonMapper.ToObject(info);
                    _shareData = new ShareData
                    {
                        code = int.Parse( jsonData["code"].ToString()),
                        message = jsonData["message"].ToString(),
                        data = jsonData["data"].ToJson()
                    };
                    StarkSDK.API.PlayerPrefs.SetString("share_data", jsonData["data"].ToJson());
                    StarkSDK.API.PlayerPrefs.Save();
                }, errMsg =>
                {
                    Log.Debug(Tag, "获取分享配置失败使用本地存储数据处理 errMsg：", errMsg);
                    var info = StarkSDK.API.PlayerPrefs.GetString("share_data", "");
                    if (info.Trim().Length > 0)
                    {
                        var jsonData = JsonMapper.ToObject(info);
                        if (jsonData["data"].ToJson().Length > 0)
                        {
                            _shareData = new ShareData
                            {
                                data = jsonData["data"].ToJson()
                            };
                        }
                        else
                        {
                            Log.Error(Tag, "获取分享配置失败, 本地没有存储分享配置数据~");
                            _shareData = null;
                        }
                    }
                    else
                    {
                        Log.Error(Tag, "获取分享配置失败, 本地没有存储分享配置数据~");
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
            const int in24Hour = 24 * 60 * 60 * 1000;
            var launchTime = StarkSDK.API.PlayerPrefs.GetString("reyun_launch_time", "");
            var currentTime = 0;
            if (launchTime.Length > 0 && int.TryParse(launchTime, out currentTime)) {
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
            if (string.IsNullOrEmpty(_url))
            {
                CoreManager.Instance.ReportUserDataCallBack("login#false#{\"code\":404,\"retMsg\":\"请检查是否设置了域名\"}");
                return;
            }
            Log.Debug(Tag, "开始gameSystemLogin执行~");
            var systemInfo = GetSystemInfo();
            var fc = force ? "true" : "false";
            itemList = itemList == null ? "" : itemList;
            var back = itemList;
            if (itemList.Trim().Length>0 && itemList.Contains("\\\""))
            {
                itemList = itemList.Replace("\\\"", "\"");
            }
            else
            {
                back = itemList.Replace("\"", "\\\"");
            }
            var sharePos = "";
            var shareLoginId = "";
            var option = StarkSDK.s_ContainerEnv.GetLaunchOptionsSync();
            if (Data.mQuery.Count > 1)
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
                { "shareLoginId", shareLoginId },
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            // Log.Debug(Tag, "gameSystemLogin sign json: " + json);
            dic["itemList"] = back;
            json = ToolManager.Instance.DictionaryToJson(dic);
            // Log.Debug(Tag, "gameSystemLogin request json: " + json);
            ToolManager.Instance.HttpRequest(_url + "/dnwx/game/login/v"+_ver, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    // Log.Debug(Tag, "gameSystemLogin response: " + response);
                    var jsonData = JsonMapper.ToObject(response);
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
                    Log.Error(Tag, "gameSystemLogin errMsg: " + errMsg);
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
            if (string.IsNullOrEmpty(_url))
            {
                CoreManager.Instance.ReportUserDataCallBack("login#false#{\"code\":404,\"retMsg\":\"请检查是否设置了域名\"}");
                return;
            }
            itemList = itemList == null ? "" : itemList;
            var back = itemList;
            if (itemList.Trim().Length>0 && itemList.Contains("\\\""))
            {
                itemList = itemList.Replace("\\\"", "\"");
            }
            else
            {
                back = itemList.Replace("\"", "\\\"");
            }
            var sharePos = "";
            var shareLoginId = "";
            var option = StarkSDK.s_ContainerEnv.GetLaunchOptionsSync();
            if (Data.mQuery.Count > 1)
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
                { "shareLoginId", shareLoginId },
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            // Log.Debug(Tag, "gameSystemQuery sign json: " + json);
            dic["itemList"] = back;
            json = ToolManager.Instance.DictionaryToJson(dic);
            // Log.Debug(Tag, "gameSystemQuery request json: " + json);
            ToolManager.Instance.HttpRequest(_url + "/dnwx/game/login/v"+_ver, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    // Log.Debug(Tag, "gameSystemQuery response: " + response);
                    var jsonData = JsonMapper.ToObject(response);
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
                    Log.Error(Tag, "gameSystemQuery errMsg: " + errMsg);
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
            if (string.IsNullOrEmpty(_url))
            {
                CoreManager.Instance.ReportUserDataCallBack("report#false#{\"code\":404,\"retMsg\":\"请检查是否设置了域名\"}");
                return;
            }
            var back = itemList;
            Log.Debug(Tag, "gameSystemReport back: " + back);
            if (itemList.Trim().Length > 0 && itemList.Contains("\\\""))
            {
                itemList = itemList.Replace("\\\"", "\"");
            }
            else
            {
                back = itemList.Replace("\"", "\\\"");
            }
            var multiLogin = ""; // "{\\\"deviceId\\\":\\\"" + Data.openid + "\\\"}";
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
            //Log.Debug(Tag, "gameSystemReport sign json: " + json);
            dic["itemList"] = back;
            json = ToolManager.Instance.DictionaryToJson(dic);
            Log.Debug(Tag, "gameSystemReport request json: " + json);
            ToolManager.Instance.HttpRequest(_url + "/dnwx/game/report/v"+_ver, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Log.Debug(Tag, "gameSystemReport response: " + response);
                    var jsonData = JsonMapper.ToObject(response);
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
                    var jsonData = JsonMapper.ToObject(response);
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
            if (Data.mQuery.Count > 1)
            { 
                foreach (KeyValuePair<string, string> kv in Data.mQuery)
                {
                    if (kv.Value != null && !option.Query.ContainsKey(kv.Key))
                    {
                        option.Query.Add(kv.Key, kv.Value);
                    }
                }
            }
            var back = itemList;
            if (itemList.Trim().Length>0 && itemList.Contains("\\\""))
            {
                itemList = itemList.Replace("\\\"", "\"");
            }
            else
            {
                back = itemList.Replace("\"", "\\\"");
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
            dic["itemList"] = back;
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Log.Debug(Tag, "gameSystemExchangeData json: " + json);
            ToolManager.Instance.HttpRequest(_url + "/dnwx/game/login/v"+_ver, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Log.Debug(Tag, "gameSystemExchangeData response: " + response);
                    var jsonData = JsonMapper.ToObject(response);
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
                    var jsonData = JsonMapper.ToObject(response);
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
                    var jsonData = JsonMapper.ToObject(response);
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
                    var jsonData = JsonMapper.ToObject(response);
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
                    var jsonData = JsonMapper.ToObject(response);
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
            if (Data.mQuery.Count > 1)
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
                    var jsonData = JsonMapper.ToObject(response);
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
                    var jsonData = JsonMapper.ToObject(response);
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
            var data = JsonMapper.ToObject(info);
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
                    var jsonData = JsonMapper.ToObject(response);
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
                    var jsonData = JsonMapper.ToObject(response);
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
                    var jsonData = JsonMapper.ToObject(response);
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
                    var jsonData = JsonMapper.ToObject(response);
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
                    var jsonData = JsonMapper.ToObject(response);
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
                    var jsonData = JsonMapper.ToObject(response);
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
                    var jsonData = JsonMapper.ToObject(response);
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
                    var jsonData = JsonMapper.ToObject(response);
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
                Log.Error(Tag, "SensitiveWordCheck not support in this version of sdk !!!");
                CoreManager.Instance.MsgSecCheckCallBack( "fail#" + content);
            }
        }

        public override void InitGameConfig(int ver)
        {
            var channel = StarkSDK.API.PlayerPrefs.GetString("customChannel", "");
            if (channel.Length == 0) {
                channel = "all";
            }
            var version = StarkSDK.API.GamePublishVersion;
            if (!CanIUse.GamePublishVersion) {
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
                    var jsonData = JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200")
                    {
                        Log.Debug(Tag, "InitGameConfig response data: " + jsonData["data"].ToJson());
                        StarkSDK.API.PlayerPrefs.SetString("gameConfig", jsonData["data"].ToJson());
                        StarkSDK.API.PlayerPrefs.Save();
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
            var info = StarkSDK.API.PlayerPrefs.GetString("gameConfig", "");
            if (info.Length > 0 && info.Contains(key))
            {
                var jsonData = JsonMapper.ToObject(info);
                return jsonData[key].ToString();
            }
            return "";
        }

        public override void UseCDKey(string dhm)
        {
            var channel = StarkSDK.API.PlayerPrefs.GetString("customChannel", "");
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
                    var jsonData = JsonMapper.ToObject(response);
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
            StarkSDK.API.PlayerPrefs.SetString("loginId", accountId);
            StarkSDK.API.PlayerPrefs.Save();
        }
        
        public override void GetLocationInfo() 
        {
            ToolManager.Instance.HttpStreamRequest(MiniDY.Url.Location, "", "l", s =>
            {
                Log.Debug(Tag, "GetLocationInfo response: " + s);
                CoreManager.Instance.LocationCallBack("success#" + s);
            }, s =>
            {
                Log.Debug(Tag, "GetLocationInfo errMsg: " + s);
                CoreManager.Instance.LocationCallBack("fail#" + s);
            });
        }
    }
}
#endif