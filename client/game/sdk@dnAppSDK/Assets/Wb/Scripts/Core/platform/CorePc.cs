
#if UNITY_EDITOR
using System;
using UnityEngine;
using System.IO;
using System.Xml;
using System.Collections.Generic;

namespace Wb
{
    internal class CorePc : CoreBase
    {
        private const string Tag = "Core";
        public CorePc()
        {
        }
        public override void init()
        {
        }
        
        private string _appId = "";
        private string _appKey = "";
        private string _prjId = "";
        
        public override void InitMockConfig(string appId, string prjId, string appKey)
        {
            _appId = appId;
            _appKey = appKey;
            _prjId = prjId;
        }
        
        public override void UseCDKey(string dhm)
        {
            var dic = new Dictionary<string, string>
            {
                { "appid", _appId },
                { "channel", "pc" },
                { "pid", _appId },
                { "code", dhm },
                { "deviceId", GetAndroidId() },
                { "timestamp", "" + new DateTimeOffset(DateTime.UtcNow).ToUnixTimeMilliseconds() }
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Wb.CoreManager.Instance.Log(Tag, "UseCDKey request: " + json);
            ToolManager.Instance.HttpRequest("https://p.vigame.cn/code/v1/exchange", "value=" + ToolManager.Instance.Base64Encode(json), response => {
                    Wb.CoreManager.Instance.Log(Tag, "UseCDKey response: " + response);
                    var jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200")
                    {
                        CoreManager.Instance.CDKeyCallBack(jsonData["value"] + "#" + jsonData["code"] +"#"+ jsonData["message"]);
                    }
                    else
                    {
                        CoreManager.Instance.CDKeyCallBack("0#" + jsonData["code"] + "#" + jsonData["message"]);
                    }
                },
                errMsg =>
                {
                    Wb.CoreManager.Instance.Log(Tag, "UseCDKey errMsg: " + errMsg);
                    CoreManager.Instance.CDKeyCallBack("0#404#网络问题");
                }
            );
        }

        public override bool CDKeyIsSupport()
        {
            return true;
        }

        public override bool GetIsHarmonyOs()
        {
            return false;
        }

        public override string GetAppName()
        {
            return Application.productName;
        }
        
        public override void InitGameConfig(int ver)
        {
            var dic = new Dictionary<string, string>
            {
                { "appid", _appId },
                { "channel", "pc" },
                { "versionName", "all" },
                { "platform", "win" },
                { "prjid", _prjId },
                { "ver", "v" + ver },
                { "imei", GetAndroidId() },
                { "oaid", GetAndroidId() },
                { "lsn", GetAndroidId() },
                { "timestamp", "" + new DateTimeOffset(DateTime.UtcNow).ToUnixTimeMilliseconds() }
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            var param = "";
            foreach (var k in dic)
            {
                param = param + k.Key + "=" + k.Value + "&";
            }
            param = param + "sign=" + md5Str;
            Wb.CoreManager.Instance.Log(Tag, "InitGameConfig request: " + param);
            ToolManager.Instance.HttpRequest("https://p.vigame.cn/game_config/v4", "value=" + ToolManager.Instance.Base64Encode(param), response => {
                    Wb.CoreManager.Instance.Log(Tag, "InitGameConfig response: " + response);
                    var jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200")
                    {
                        Wb.CoreManager.Instance.Log(Tag, "InitGameConfig response data: " + jsonData["data"].ToJson());
                        PlayerPrefs.SetString("gameConfig", jsonData["data"].ToJson());
                        PlayerPrefs.Save();
                        CoreManager.Instance.GetGameConfigCallBack("0");
                    }
                    else
                    {
                        CoreManager.Instance.GetGameConfigCallBack("1");
                    }
                },
                errMsg =>
                {
                    Wb.CoreManager.Instance.Log(Tag, "InitGameConfig errMsg: " + errMsg);
                    CoreManager.Instance.GetGameConfigCallBack("1");
                }
            );
        }

        public override string GetConfigValue(string key)
        {
            var info = PlayerPrefs.GetString("gameConfig", "");
            if (info.Length > 0 && info.Contains(key))
            {
                var jsonData = Wb.LitJson.JsonMapper.ToObject(info);
                return jsonData[key].ToString();
            }
            return "";
        }
        // 移动积分兑换 获取积分数据
        public override void GetIntegralData() { }
        // 移动积分兑换 上报接口
        public override void ReportIntegral(string json) { }
        // 移动积分兑换 打开h5界面
        public override void OpenIntegralActivity() { }
        // 更新敏感词配置
        public override void wordFilterUpdate() { }
        // 处理敏感词
        public override string wordFilter(string sentence)
        {
            return sentence;
        }
        // 设置当前scene的名称
        public override void setSceneName(string name) { }
        // 积分模块是否打开
        public override bool isRedeemEnable()
        {
            return true;
        }
        // 积分v2获取订单列表
        public override void getOrderData(string outOrderId) { }
        // 积分v2获取商品列表
        public override void getProductData() { }
        // 积分v2获取未发货订单列表
        public override void getLostOrderData() { }
        // 积分v2更新订单列表状态
        public override void updateOrderState(string orderList) { }
        // 积分v2打开h5页
        public override void openNewIntegralActivity(string actJson) { }
        // 问卷调查 打开h5页
        public override void openQuestionH5(string winId)
        {
        }
        // 问卷调查 请求弹窗配置
        public override void getQuestionWinConfig()
        {
        }
        // 问卷调查 获取资源更新状态
        public override int getQuestionResState()
        {
            return 0;
        }
        // 问卷调查 获取问卷调查资源
        public override void getVerForNet()
        {
        }
        // 产品-问卷调查 打开h5页
        public override void openSurveyH5(string winId) { }
        // 产品-问卷调查 请求弹窗配置
        public override void getSurveyWinConfig() { }
        // 产品-问卷调查 获取资源更新状态
        public override int getSurveyResState() { return 0; }
        // 产品-问卷调查 获取问卷调查资源
        public override void getSurveyVerForNet() { }
        // 获取投放渠道
        public override string getBuyChannel() { return ""; }
        // 获取投放账户
        public override string getBuyUserId() { return ""; }
        // 积分v3获取订单列表
        public override void getOrderDataV3(string outOrderId)
        {
        }
        // 积分v3获取商品列表
        public override void getProductDataV3()
        {
        }
        // 积分v3获取未发货订单列表
        public override void getLostOrderDataV3()
        {
        }
        // 积分v3更新订单列表状态
        public override void updateOrderStateV3(string orderList)
        {
        }
        // 积分v3打开h5页
        public override void openNewIntegralActivityV3(string actJson)
        {
        }

        public override string GetChannel() { return ""; }

        // 获取Assets下文件内容
        public override string getAssetsFileData(string fileName)
        {
            string filePath = Application.streamingAssetsPath + "/" + fileName;
            // is file exist
            if (File.Exists(filePath))
            {
                return File.ReadAllText(filePath);
            }
            return "";
        }

        /// <summary>
        /// 获取apk更新弹窗信息
        /// </summary>
        /// <returns></returns>
        public override string getUpdateInfo()
        {
            string info = "{\"server\":\"pk.345zjh.com\",\"progressType\":\"0\",\"flag\":\"0\",\"downurl\":\"\",\"domain\":\"pk.345zjh.com\",\"resultCode\":\"-1\",\"notifyIcon\":\"2131230816\",\"version\":\"\",\"tips\":\"更新出现异常,或者包名不存在!\"}";
            Wb.CoreManager.Instance.Log(Tag,"ApkUpdate pc info = " + info);
            return info;
        }

        /// <summary>
        /// 根据key获取ConfigVigame.xml中的值
        /// </summary>
        /// <param name="key">关键字</param>
        /// <returns></returns>
        public override string getConfigVigameValue(string key)
        {
            // get config
            string xml = getAssetsFileData("ConfigVigame.xml");
            if (xml.Length > 0)
            {
                XmlDocument xmlDoc = new XmlDocument();
                XmlReaderSettings settings = new XmlReaderSettings();
                settings.IgnoreComments = true;
                using (XmlReader reader = XmlReader.Create(new StringReader(xml), settings))
                {
                    xmlDoc.Load(reader);
                    XmlNodeList node = xmlDoc.SelectSingleNode("ConfigVigame").ChildNodes;
                    //遍历节点
                    foreach (XmlElement config in node)
                    {
                        if (config.Name == key)
                        {
                            return config.InnerText;
                        }
                    }
                }
                return "";
            }
            return "";
        }

        /// <summary>
        /// 设置unity当前节点信息
        /// </summary>
        /// <param name="nodeInfo"></param>
        public override void setNodeInfo(string nodeInfo)
        {
        }

        /// <summary>
        /// 获取签名验证MD5
        /// </summary>
        /// <returns></returns>
        public override string getSignMd5()
        {
            return "";
        }

        /// <summary>
        /// 打开deepLink
        /// </summary>
        /// <param name="openUrl">deepLink链接</param>
        /// <returns>0失败；1成功</returns>
        public override int openDeepLink(string openUrl)
        {
            return 0;
        }

        /// <summary>
        /// 打开支付宝DeepLink链接
        /// </summary>
        /// <returns>0失败；1成功</returns>
        public override int openZfbDp()
        {
            return 0;
        }

        /// <summary>
        /// 获取动能id
        /// </summary>
        /// <returns>动能id</returns>
        public override string getDnid()
        {
            return SystemInfo.deviceUniqueIdentifier;
        }
        
        public override string GetAppKey()
        {
            return _appKey;
        }
        
        public override string GetPrjid()
        {
            return _prjId;
        }
        public override string GetAppid()
        {
            return _appId;
        }

        public override string GetLsn()
        {
            return SystemInfo.deviceUniqueIdentifier;
        }
        
        public override string GetCLsn()
        {
            return SystemInfo.deviceUniqueIdentifier;
        }

        public override string GetUuid()
        {
            return SystemInfo.deviceUniqueIdentifier;
        }

        public override string GetImsi()
        {
            return SystemInfo.deviceUniqueIdentifier;
        }

        public override string GetImei()
        {
            return SystemInfo.deviceUniqueIdentifier;
        }

        public override string GetOaid()
        {
            return SystemInfo.deviceUniqueIdentifier;
        }

        public override string GetAndroidId()
        {
            return SystemInfo.deviceUniqueIdentifier;
        }

        /// <summary>
        /// 设置c++日志开关
        /// </summary>
        /// <param name="flag">false不打印；true打印</param>
        public override void setIsShowLog(bool flag)
        {

        }

        /// <summary>
        /// 上报用户信息
        /// </summary>
        /// <param name="openId">用户唯一id</param>
        /// <param name="json">信息必须为json格式</param>
        public override void ReportUserData(string openId, string json)
        {
            ResponseDialog.ShowResponseDialog("模拟上报用户信息请求", (ret, info) =>
            {
                if (ret)
                {
                    PlayerPrefs.SetString("reportUserData", json);
                    CoreManager.Instance.ReportUserDataCallBack("update#true#{\"code\":200,\"msg\":\"上报成功\"}");
                }
                else
                {
                    CoreManager.Instance.ReportUserDataCallBack("update#false#{\"code\":100,\"msg\":\"上报失败\"}");
                }
            });
        }

        /// <summary>
        /// 获取用户上报信息
        /// </summary>
        /// <param name="openId">用户唯一id</param>
        public override void GetReportUserData(string openId)
        {
            ResponseDialog.ShowResponseDialog("模拟获取用户上报信息请求", (ret, info) =>
            {
                if (ret)
                {
                    string json = PlayerPrefs.GetString("reportUserData");
                    CoreManager.Instance.ReportUserDataCallBack("getinfo#true#" + json);
                }
                else
                {
                    CoreManager.Instance.ReportUserDataCallBack("getinfo#false#{\"code\":100,\"msg\":\"获取失败\"}");
                }
            });
        }
        
        private string url = "";
        private string ver = "2";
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
            url = sUrl;
            ver = version;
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
            if (string.IsNullOrEmpty(url))
            {
                CoreManager.Instance.ReportUserDataCallBack("login#false#{\"code\":404,\"retMsg\":\"请检查是否设置了域名\"}");
                return;
            }
            Wb.CoreManager.Instance.Log(Tag, "gameSystemLogin itemList = " + itemList);
            var fc = force ? "true" : "false";
            var dic = new Dictionary<string, string>
            {
                { "cmd", "1001" },
                { "loginId", "" },
                { "pwd", pwd },
                { "email", email },
                { "userName", userName },
                { "lv", "" + lv },
                { "level", "" + level },
                { "gold", "" + gold },
                { "accountType", "" + accountType },
                { "model", SystemInfo.deviceModel },
                { "sysVer", SystemInfo.operatingSystem },
                { "brand", SystemInfo.deviceName },
                { "netType", "2" },
                { "lsn", GetLsn() },
                { "pid", GetPrjid() },
                { "appid", GetAppid() },
                { "chaid", "pc" },
                { "pkgName", "pc" },
                { "os", SystemInfo.operatingSystem },
                { "aid", GetAndroidId() },
                { "idfa", GetAndroidId() },
                { "itemList", itemList },
                { "wxid", wxId },
                { "wxname", wxName },
                { "wxhead", wxHead },
                { "timestamp", "" + new DateTimeOffset(DateTime.UtcNow).ToUnixTimeMilliseconds() },
                { "multiLogin", "" },
                { "sharePos", "" },
                { "shareLoginId", "" },
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Wb.CoreManager.Instance.Log(Tag,"gameSystemLogin json: " + json);
            ToolManager.Instance.HttpRequest(url + "/dnwx/game/login/v"+ver, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Wb.CoreManager.Instance.Log(Tag,"gameSystemLogin response: " + response);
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
                    Wb.CoreManager.Instance.Log(Tag,"gameSystemLogin errMsg: " + errMsg);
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
        public override void gameSystemQuery(string loginId, string pwd, string email, string userName, int lv, int level, int gold, int accountType, Dictionary<string, string> itemList, string wxId, string wxName, string wxHead) 
        {
            if (string.IsNullOrEmpty(url))
            {
                CoreManager.Instance.ReportUserDataCallBack("login#false#{\"code\":404,\"retMsg\":\"请检查是否设置了域名\"}");
                return;
            }

            var dic = new Dictionary<string, string>
            {
                { "cmd", "1002" },
                { "loginId", loginId },
                { "pwd", pwd },
                { "email", email },
                { "userName", userName },
                { "lv", "" + lv },
                { "level", "" + level },
                { "gold", "" + gold },
                { "accountType", "" + accountType },
                { "model", SystemInfo.deviceModel },
                { "sysVer", SystemInfo.operatingSystem },
                { "brand", SystemInfo.deviceName },
                { "netType", "2" },
                { "lsn", GetLsn() },
                { "pid", GetPrjid() },
                { "appid", GetAppid() },
                { "chaid", "pc" },
                { "pkgName", "pc" },
                { "os", SystemInfo.operatingSystem },
                { "aid", GetAndroidId() },
                { "idfa", GetAndroidId() },
                { "itemList", ToolManager.Instance.DictionaryToJson(itemList) },
                { "wxid", wxId },
                { "wxname", wxName },
                { "wxhead", wxHead },
                { "timestamp", "" + new DateTimeOffset(DateTime.UtcNow).ToUnixTimeMilliseconds() },
                { "sharePos", "" },
                { "shareLoginId", "" },
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Wb.CoreManager.Instance.Log(Tag,"gameSystemQuery json: " + json);
            ToolManager.Instance.HttpRequest(url + "/dnwx/game/login/v"+ver, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Wb.CoreManager.Instance.Log(Tag,"gameSystemQuery response: " + response);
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
                    Wb.CoreManager.Instance.Log(Tag,"gameSystemQuery errMsg: " + errMsg);
                    CoreManager.Instance.ReportUserDataCallBack("login#false#" + errMsg);
                }
            );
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
        public override void gameSystemQuery(string loginId, string pwd, string email, string userName, int lv, int level, int gold, int accountType, string itemList, string wxId, string wxName, string wxHead) 
        {
            if (string.IsNullOrEmpty(url))
            {
                CoreManager.Instance.ReportUserDataCallBack("login#false#{\"code\":404,\"retMsg\":\"请检查是否设置了域名\"}");
                return;
            }
        
            var dic = new Dictionary<string, string>
            {
                { "cmd", "1002" },
                { "loginId", loginId },
                { "pwd", pwd },
                { "email", email },
                { "userName", userName },
                { "lv", "" + lv },
                { "level", "" + level },
                { "gold", "" + gold },
                { "accountType", "" + accountType },
                { "model", SystemInfo.deviceModel },
                { "sysVer", SystemInfo.operatingSystem },
                { "brand", SystemInfo.deviceName },
                { "netType", "2" },
                { "lsn", GetLsn() },
                { "pid", GetPrjid() },
                { "appid", GetAppid() },
                { "chaid", "pc" },
                { "pkgName", "pc" },
                { "os", SystemInfo.operatingSystem },
                { "aid", GetAndroidId() },
                { "idfa", GetAndroidId() },
                { "itemList", itemList },
                { "wxid", wxId },
                { "wxname", wxName },
                { "wxhead", wxHead },
                { "timestamp", "" + new DateTimeOffset(DateTime.UtcNow).ToUnixTimeMilliseconds() },
                { "sharePos", "" },
                { "shareLoginId", "" },
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Wb.CoreManager.Instance.Log(Tag,"gameSystemQuery json: " + json);
            ToolManager.Instance.HttpRequest(url + "/dnwx/game/login/v"+ver, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Wb.CoreManager.Instance.Log(Tag,"gameSystemQuery response: " + response);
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
                    Wb.CoreManager.Instance.Log(Tag,"gameSystemQuery errMsg: " + errMsg);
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
            if (string.IsNullOrEmpty(url))
            {
                CoreManager.Instance.ReportUserDataCallBack("report#false#{\"code\":404,\"retMsg\":\"请检查是否设置了域名\"}");
                return;
            }

            var dic = new Dictionary<string, string>
            {
                { "cmd", "2001" },
                { "appid", GetAppid() },
                { "pid", GetPrjid() },
                { "chaid", "pc" },
                { "pkgName", "pc" },
                { "os", SystemInfo.operatingSystem },
                { "loginId", loginId },
                { "lv", "" + lv },
                { "level", "" + level },
                { "gold", "" + gold },
                { "timestamp", "" + new DateTimeOffset(DateTime.UtcNow).ToUnixTimeMilliseconds() },
                { "itemList", itemList },
                { "multiLogin", "" }
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Wb.CoreManager.Instance.Log(Tag,"gameSystemReport json: " + json);
            ToolManager.Instance.HttpRequest(url + "/dnwx/game/report/v"+ver, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Wb.CoreManager.Instance.Log(Tag,"gameSystemReport response: " + response);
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
                    Wb.CoreManager.Instance.Log(Tag,"gameSystemReport errMsg: " + errMsg);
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
            if (string.IsNullOrEmpty(url))
            {
                CoreManager.Instance.ReportUserDataCallBack("bind#false#{\"code\":404,\"retMsg\":\"请检查是否设置了域名\"}");
                return;
            }

            var dic = new Dictionary<string, string>
            {
                { "appid", GetAppid() },
                { "pid", GetPrjid() },
                { "loginId", loginId },
                { "account", accountId },
                { "verifyCode", verifyCode },
                { "head", accountHead },
                { "name", accountName },
                { "accountType", "" + accountType },
                { "timestamp", "" + new DateTimeOffset(DateTime.UtcNow).ToUnixTimeMilliseconds() }
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Wb.CoreManager.Instance.Log(Tag,"gameSystemBind json: " + json);
            ToolManager.Instance.HttpRequest(url + "/dnwx/game/bind/v"+ver, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Wb.CoreManager.Instance.Log(Tag,"gameSystemBind response: " + response);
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
                    Wb.CoreManager.Instance.Log(Tag,"gameSystemBind errMsg: " + errMsg);
                    CoreManager.Instance.ReportUserDataCallBack("bind#false#" + errMsg);
                }
            );
        }
        
        public override void gameSystemExchangeData(string loginId, int lv, int level, int gold, string itemList, string wxId, string wxName, string wxHead)
        {
            CoreManager.Instance.ReportUserDataCallBack("exchange#false#该功能无法在Unity Editor中使用~");
        }
        
        public override void gameSystemInviteShare(string loginId)
        {
            var dic = new Dictionary<string, string>
            {
                { "appid", GetAppid() },
                { "pid", GetPrjid() },
                { "loginId", loginId },
                { "timestamp", "" + new DateTimeOffset(DateTime.UtcNow).ToUnixTimeMilliseconds() }
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Wb.CoreManager.Instance.Log(Tag,"gameSystemInviteShare json: " + json);
            ToolManager.Instance.HttpRequest(url + "/dnwx/share/inviteShare/v"+ver, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Wb.CoreManager.Instance.Log(Tag,"gameSystemInviteShare response: " + response);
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
                    Wb.CoreManager.Instance.Log(Tag,"gameSystemInviteShare errMsg: " + errMsg);
                    CoreManager.Instance.ReportUserDataCallBack("inviteShare#false#" + errMsg);
                }
            );
        }

        public override void gameSystemInviteAward(string loginId, string posId)
        {
            var dic = new Dictionary<string, string>
            {
                { "appid", GetAppid() },
                { "pid", GetPrjid() },
                { "loginId", loginId },
                { "posId", posId },
                { "timestamp", "" + new DateTimeOffset(DateTime.UtcNow).ToUnixTimeMilliseconds() }
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Wb.CoreManager.Instance.Log(Tag,"gameSystemInviteAward json: " + json);
            ToolManager.Instance.HttpRequest(url + "/dnwx/share/inviteAward/v"+ver, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Wb.CoreManager.Instance.Log(Tag,"gameSystemInviteAward response: " + response);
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
                    Wb.CoreManager.Instance.Log(Tag,"gameSystemInviteAward errMsg: " + errMsg);
                    CoreManager.Instance.ReportUserDataCallBack("inviteAward#false#" + errMsg);
                }
            );
        }

        public override void gameSystemGiftPanel(string loginId)
        {
            var dic = new Dictionary<string, string>
            {
                { "appid", GetAppid() },
                { "pid", GetPrjid() },
                { "loginId", loginId },
                { "timestamp", "" + new DateTimeOffset(DateTime.UtcNow).ToUnixTimeMilliseconds() }
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Wb.CoreManager.Instance.Log(Tag,"gameSystemGiftPanel json: " + json);
            ToolManager.Instance.HttpRequest(url + "/dnwx/share/giftPanel/v"+ver, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Wb.CoreManager.Instance.Log(Tag,"gameSystemGiftPanel response: " + response);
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
                    Wb.CoreManager.Instance.Log(Tag,"gameSystemGiftPanel errMsg: " + errMsg);
                    CoreManager.Instance.ReportUserDataCallBack("giftPanel#false#" + errMsg);
                }
            );
        }

        public override void gameSystemGiftShare(string loginId)
        {
            var dic = new Dictionary<string, string>
            {
                { "appid", GetAppid() },
                { "pid", GetPrjid() },
                { "loginId", loginId },
                { "timestamp", "" + new DateTimeOffset(DateTime.UtcNow).ToUnixTimeMilliseconds() }
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Wb.CoreManager.Instance.Log(Tag,"gameSystemGiftShare json: " + json);
            ToolManager.Instance.HttpRequest(url + "/dnwx/share/giftShare/v"+ver, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Wb.CoreManager.Instance.Log(Tag,"gameSystemGiftShare response: " + response);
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
                    Wb.CoreManager.Instance.Log(Tag,"gameSystemGiftShare errMsg: " + errMsg);
                    CoreManager.Instance.ReportUserDataCallBack("giftShare#false#" + errMsg);
                }
            );
        }

        public override void gameSystemGiftEnter(string loginId)
        {
            var dic = new Dictionary<string, string>
            {
                { "appid", GetAppid() },
                { "pid", GetPrjid() },
                { "loginId", loginId },
                { "shareGiftInfo","eyJnaWZ0X2lkIjoiMTM2NjVfMTM2NjUxMDA4Ml8xX0g1SjhKMyIsInNoYXJlTG9naW5JZCI6IjEzNjY1MTAwODIifQ==" },
                { "timestamp", "" + new DateTimeOffset(DateTime.UtcNow).ToUnixTimeMilliseconds() }
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Wb.CoreManager.Instance.Log(Tag,"gameSystemGiftEnter json: " + json);
            ToolManager.Instance.HttpRequest(url + "/dnwx/share/giftEnter/v"+ver, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Wb.CoreManager.Instance.Log(Tag,"gameSystemGiftEnter response: " + response);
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
                    Wb.CoreManager.Instance.Log(Tag,"gameSystemGiftEnter errMsg: " + errMsg);
                    CoreManager.Instance.ReportUserDataCallBack("giftEnter#false#" + errMsg);
                }
            );
        }

        public override void gameSystemGiftAward(string loginId, string awardType, string giftId, string shareGiftInfo)
        {
            Wb.CoreManager.Instance.Log(Tag,"shareLoginId 该参数无法在Unity Editor中使用~");
            var dic = new Dictionary<string, string>
            {
                { "appid", GetAppid() },
                { "pid", GetPrjid() },
                { "loginId", loginId },
                { "awardType", awardType },
                { "receiveId", giftId },
                { "shareGiftInfo", shareGiftInfo },
                { "shareLoginId", "需真实分享才有效，Unity Editor无法使用" },
                { "timestamp", "" + new DateTimeOffset(DateTime.UtcNow).ToUnixTimeMilliseconds() }
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Wb.CoreManager.Instance.Log(Tag,"gameSystemGiftAward json: " + json);
            ToolManager.Instance.HttpRequest(url + "/dnwx/share/giftAward/v"+ver, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Wb.CoreManager.Instance.Log(Tag,"gameSystemGiftAward response: " + response);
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
                    Wb.CoreManager.Instance.Log(Tag,"gameSystemGiftAward errMsg: " + errMsg);
                    CoreManager.Instance.ReportUserDataCallBack("giftAward#false#" + errMsg);
                }
            );
        }

        public override void gameSystemShareAppMessage(string info)
        {
            Wb.CoreManager.Instance.Log(Tag,"该功能无法在Unity Editor中使用~");
        }

        public override void gameSystemUpdateWxInfo(string loginId, string wxName, string wxHead)
        {
            CoreManager.Instance.ReportUserDataCallBack("updateWxInfo#false#该功能无法在Unity Editor中使用~");
        }

        public override void gameSystemGetRankConfig(string loginId)
        {
            var dic = new Dictionary<string, string>
            {
                { "appid", GetAppid() },
                { "pid", GetPrjid() },
                { "loginId", loginId },
                { "chaid", "pc" },
                { "pkgName", "pc" },
                { "os",  SystemInfo.operatingSystem},
                { "timestamp", "" + new DateTimeOffset(DateTime.UtcNow).ToUnixTimeMilliseconds() }
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Wb.CoreManager.Instance.Log(Tag,"gameSystemGetRankConfig json: " + json);
            ToolManager.Instance.HttpRequest(url + "/dnwx/rank/config/v"+ver, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Wb.CoreManager.Instance.Log(Tag,"gameSystemGetRankConfig response: " + response);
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
                    Wb.CoreManager.Instance.Log(Tag,"gameSystemGetRankConfig errMsg: " + errMsg);
                    CoreManager.Instance.ReportUserDataCallBack("rankConfig#false#" + errMsg);
                }
            );
        }

        public override void gameSystemUpdateRankScore(string loginId, string rankId, int score)
        {
            var dic = new Dictionary<string, string>
            {
                { "appid", GetAppid() },
                { "pid", GetPrjid() },
                { "loginId", loginId },
                { "chaid", "pc" },
                { "pkgName", "pc" },
                { "os",  SystemInfo.operatingSystem},
                { "rankId", rankId },
                { "score", "" + score },
                { "timestamp", "" + new DateTimeOffset(DateTime.UtcNow).ToUnixTimeMilliseconds() }
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Wb.CoreManager.Instance.Log(Tag,"gameSystemUpdateRankScore json: " + json);
            ToolManager.Instance.HttpRequest(url + "/dnwx/rank/upScore/v"+ver, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Wb.CoreManager.Instance.Log(Tag,"gameSystemUpdateRankScore response: " + response);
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
                    Wb.CoreManager.Instance.Log(Tag,"gameSystemUpdateRankScore errMsg: " + errMsg);
                    CoreManager.Instance.ReportUserDataCallBack("rankUpScore#false#" + errMsg);
                }
            );
        }

        public override void gameSystemGetRankList(string loginId, string rankId, int pageNum)
        {
            var dic = new Dictionary<string, string>
            {
                { "appid", GetAppid() },
                { "pid", GetPrjid() },
                { "loginId", loginId },
                { "chaid", "pc" },
                { "pkgName", "pc" },
                { "os",  SystemInfo.operatingSystem},
                { "rankId", rankId },
                { "pageNum", "" + pageNum },
                { "timestamp", "" + new DateTimeOffset(DateTime.UtcNow).ToUnixTimeMilliseconds() }
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Wb.CoreManager.Instance.Log(Tag,"gameSystemGetRankList json: " + json);
            ToolManager.Instance.HttpRequest(url + "/dnwx/rank/rankList/v"+ver, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Wb.CoreManager.Instance.Log(Tag,"gameSystemGetRankList response: " + response);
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
                    Wb.CoreManager.Instance.Log(Tag,"gameSystemGetRankList errMsg: " + errMsg);
                    CoreManager.Instance.ReportUserDataCallBack("rankList#false#" + errMsg);
                }
            );
        }

        public override void gameSystemLockLogin(string loginId)
        {
            var dic = new Dictionary<string, string>
            {
                { "appid", GetAppid() },
                { "pid", GetPrjid() },
                { "loginId", loginId },
                { "chaid", "pc" },
                { "pkgName", "pc" },
                { "os",  SystemInfo.operatingSystem},
                { "multiLogin", "" },
                { "timestamp", "" + new DateTimeOffset(DateTime.UtcNow).ToUnixTimeMilliseconds() }
            };
            var md5Str = ToolManager.Instance.GenSign(GetAppKey(), dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Wb.CoreManager.Instance.Log(Tag,"gameSystemLockLogin json: " + json);
            ToolManager.Instance.HttpRequest(url + "/dnwx/game/lockLogin/v"+ver, "value=" + ToolManager.Instance.Base64Encode(json), response => {
                    Wb.CoreManager.Instance.Log(Tag,"gameSystemLockLogin response: " + response);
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
                    Wb.CoreManager.Instance.Log(Tag,"gameSystemLockLogin errMsg: " + errMsg);
                    CoreManager.Instance.ReportUserDataCallBack("lock#false#" + errMsg);
                }
            );
        }

        public override void gameSystemGetServerTime()
        {
            ToolManager.Instance.HttpRequest(url + "/getTime", "",response => {
                    Wb.CoreManager.Instance.Log(Tag,"gameSystemGetServerTime response: " + response);
                    var jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200")
                    {
                        CoreManager.Instance.ReportUserDataCallBack("getTime#true#" + response);
                    }
                    else
                    {
                        CoreManager.Instance.ReportUserDataCallBack("getTime#false#" + response);
                    }
                },
                errMsg =>
                {
                    Debug.Log("gameSystemGetServerTime errMsg: " + errMsg);
                    CoreManager.Instance.ReportUserDataCallBack("getTime#false#" + errMsg);
                }
            );
        }
        
        /// <summary>
        /// 实名认证开关状态
        /// </summary>
        /// <returns>1游戏弹出，0不弹出</returns>
        public override int GetAuthState()
        {
            return 1;
        }

        /// <summary>
        /// 实名认证
        /// </summary>
        /// <param name="name">姓名</param>
        /// <param name="cardId">身份证号</param>
        public override void AuthCertify(string name, string cardId)
        {
            ResponseDialog.ShowResponseDialog("模拟实名认证", (ret, info) =>
            {
                if (ret)
                {
                    CoreManager.Instance.AuthCertifyCallBack(@"{""ret"":""0"",""msg"":""认证成功"",""body"":""eyJhZ2UiOjMfQ==""}");
                }
                else
                {
                    CoreManager.Instance.AuthCertifyCallBack(@"{""ret"":""1"",""msg"":""认证失败"",""body"":""eyJhZ2UiOjMfQ==""}");
                }
            });
        }

        public override void Log(string tag, string msg) 
        { 
            UnityEngine.Debug.Log(tag + " " + msg);
        }
    }
}
#endif