using System;
using UnityEngine;
using System.Collections.Generic;


namespace Wb
{
    internal class CoreAndroid : CoreBase
    {
        public override void init()
        {
        }

        public override void UseCDKey(string dhm)
        {
            AndroidBridge.Instance.CallFun("useCDKey", dhm);
        }
        
        public override void GetCDKeyInfo(string dhm) 
        {
            AndroidBridge.Instance.CallFun("getDhmInfo", dhm);
        }

        public override bool CDKeyIsSupport()
        {
            return AndroidBridge.Instance.CallFun<bool>("CDKeyIsSupport");
        }

        public override void OpenActivityPage()
        {
            AndroidBridge.Instance.CallFun("openActivityPage");
        }
        public override void OpenActivityNotice()
        {
            AndroidBridge.Instance.CallFun("openActivityNotice");
        }
        public override void OpenRank()
        {
            AndroidBridge.Instance.CallFun("openRank");
        }
        public override void OpenUserAgreement()
        {
            AndroidBridge.Instance.CallFun("openUserAgreement");
        }
        public override void OpenUserAgreementNoCompany()
        {
            AndroidBridge.Instance.CallFun("openUserAgreementNoCompany");
        }

        public override void OpenPrivacyPolicy()
        {
            AndroidBridge.Instance.CallFun("openPrivacyPolicy");
        }

        public override void OpenUserAgreementByWeb()
        {
            AndroidBridge.Instance.CallFun("openUserAgreementByWeb");
        }

        public override void OpenFeedback()
        {
            AndroidBridge.Instance.CallFun("openFeedback");
        }

        public override void OpenFeedback(string loginId, string title)
        {
            if (title.Length == 0)
            {
                AndroidBridge.Instance.CallFun("openFeedback", loginId);
            } 
            else 
            {
                AndroidBridge.Instance.CallFun("openFeedback", loginId, title);
            }
        }

        public override void SumbitRankData(string userId, int level, int score, int usedCoins, int leftCoins)
        {
            AndroidBridge.Instance.CallFun("sumbitRankData", userId, level, score, usedCoins, leftCoins);
        }

        public override void SetGameName(string gameName)
        {
            AndroidBridge.Instance.CallFun("setGameName", gameName);
        }

        public override string GetAppName()
        {
            return AndroidBridge.Instance.CallFun<string>("getAppName");
        }

        public override string GetChannel()
        {
            return AndroidBridge.Instance.CallFun<string>("getChannel");
        }
        public override string GetPrjid()
        {
            return AndroidBridge.Instance.CallFun<string>("getPrjid");
        }
        public override string GetAppid()
        {
            return AndroidBridge.Instance.CallFun<string>("getAppid");
        }

        public override string GetLsn()
        {
            return AndroidBridge.Instance.CallFun<string>("getLsn");
        }

        public override string GetCLsn()
        {
            return AndroidBridge.Instance.CallFun<string>("getCLsn");
        }

        public override string GetUuid()
        {
            return AndroidBridge.Instance.CallFun<string>("getUuid");
        }

        public override string GetImsi()
        {
            return AndroidBridge.Instance.CallFun<string>("getImsi");
        }

        public override string GetImei()
        {
            return AndroidBridge.Instance.CallFun<string>("getImei");
        }

        public override string GetOaid()
        {
            return AndroidBridge.Instance.CallFun<string>("getOaid");
        }

        public override string GetAndroidId()
        {
            return AndroidBridge.Instance.CallFun<string>("getAndroidId");
        }

        public override string GetAppKey()
        {
            return AndroidBridge.Instance.CallFun<string>("getAppKey");
        }

        public override int GetNetState()
        {
            return AndroidBridge.Instance.CallFun<int>("getNetState");
        }

        public override string GetSignature()
        {
            return AndroidBridge.Instance.CallFun<string>("getSignature");
        }

        public override string GetPackageName()
        {
            return AndroidBridge.Instance.CallFun<string>("getPkgName");
        }

        public override string GetVerName()
        {
            return AndroidBridge.Instance.CallFun<string>("getVerName");
        }

        public override bool GetAuditSwitch()
        {
            return AndroidBridge.Instance.CallFun<bool>("getAuditSwitch");
        }

        public override string GetCustomSwitch(string key)
        {
            return AndroidBridge.Instance.CallFun<string>("getCustomSwitch", key);
        }

        public override bool GetIsHarmonyOs()
        {
            int ret = 0;
            ret = AndroidBridge.Instance.CallFun<int>("getIsHarmonyOs");
            return ret == 1;
        }
        public override void OpenUrl(string url)
        {
            AndroidBridge.Instance.CallFun("openUrl", url);
        }
        public override void OpenInnerUrl(string url)
        {
            AndroidBridge.Instance.CallFun("openInnerUrl", url);
        }
        public override void OpenDialogWeb(string url, string title)
        {
            AndroidBridge.Instance.CallFun("openDialogWeb", url, title);
        }
        public override void OpenActivityWeb(string url, string title)
        {
            AndroidBridge.Instance.CallFun("openActivityWeb", url, title);
        }

        public override void OpenMarketPlus(string url, string param)
        {
            AndroidBridge.Instance.CallFun("openMarketPlus", url, param);
        }

        public override void NotifyNotification(int id, string body, long fireDate, int unitInterval, Dictionary<string, string> userinfo)
        {
            AndroidBridge.Instance.CallFun("notifyNotification", id, body, fireDate, unitInterval, DicToMap(userinfo));
        }
        public override void CancleNotification(int id)
        {
            AndroidBridge.Instance.CallFun("cancleNotification", id);
        }

        public override void CloseAccount()
        {
            AndroidBridge.Instance.CallFun("closeAccount");
        }

        private AndroidJavaObject DicToMap(Dictionary<string, string> dictionary)
        {
            if (Application.platform != RuntimePlatform.Android) return null;
            if (dictionary == null) return null;
            #if UNITY_2018_4_OR_NEWER
                AndroidJavaObject map = new AndroidJavaObject("java.util.HashMap");
                foreach (KeyValuePair<string, string> pair in dictionary)
                {
                    map.Call<string>("put", pair.Key, pair.Value);
                }
                return map;
            #else 
                AndroidJavaObject javaMap = new AndroidJavaObject("java.util.HashMap");
                IntPtr putMethod = AndroidJNIHelper.GetMethodID(javaMap.GetRawClass(), "put", "(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;");
                object[] args = new object[2];
                foreach (KeyValuePair<string, string> kvp in dictionary)
                {
                    using (AndroidJavaObject k = new AndroidJavaObject("java.lang.String", kvp.Key))
                    {
                        using (AndroidJavaObject v = new AndroidJavaObject("java.lang.String", kvp.Value))
                        {
                            args[0] = k;
                            args[1] = v;
                            AndroidJNI.CallObjectMethod(javaMap.GetRawObject(), putMethod, AndroidJNIHelper.CreateJNIArgArray(args));
                        }
                    }
                }
                return javaMap;
            #endif
        }

        public override void InitGameConfig(int version)
        {
            AndroidBridge.Instance.CallFun("initGameConfig", version);
        }

        public override string GetConfigValue(string key)
        {
            return AndroidBridge.Instance.CallFun<string>("getConfigValue", key);
        }

        // 移动积分兑换 获取积分数据
        public override void GetIntegralData()
        {
            AndroidBridge.Instance.CallFun("getIntegralData");
        }
        // 移动积分兑换 上报接口
        public override void ReportIntegral(string json) { AndroidBridge.Instance.CallFun("reportIntegral", json); }
        // 移动积分兑换 打开h5界面
        public override void OpenIntegralActivity() { AndroidBridge.Instance.CallFun("openIntegralActivity"); }
        // 更新敏感词配置
        public override void wordFilterUpdate() 
        { 
            AndroidBridge.Instance.CallFun("wordFilterUpdate"); 
        }
        // 处理敏感词
        public override string wordFilter(string sentence) 
        { 
            return AndroidBridge.Instance.CallFun<string>("wordFilter", sentence); 
        }
        // 设置当前scene的名称
        public override void setSceneName(string name) 
        {
            AndroidBridge.Instance.CallFun("setSceneName", name); 
        }
        // 积分模块是否打开
        public override bool isRedeemEnable() 
        { 
            return AndroidBridge.Instance.CallFun<bool>("redeemEnable");
        }
        // 积分v2获取订单列表
        public override void getOrderData(string outOrderId) 
        { 
            AndroidBridge.Instance.CallFun("getOrderData", outOrderId); 
        }
        // 积分v2获取商品列表
        public override void getProductData() 
        { 
            AndroidBridge.Instance.CallFun("getProdouctData"); 
        }
        // 积分v2获取未发货订单列表
        public override void getLostOrderData() 
        {
            AndroidBridge.Instance.CallFun("getLostOrderData"); 
        }
        // 积分v2更新订单列表状态
        public override void updateOrderState(string orderList) 
        { 
            AndroidBridge.Instance.CallFun("updateOrderState", orderList);
        }
        // 积分v2打开h5页
        public override void openNewIntegralActivity(string actJson) 
        { 
            AndroidBridge.Instance.CallFun("openNewIntegralActivity", actJson);
        }
        // 问卷调查 打开h5页
        public override void openQuestionH5(string winId) 
        { 
            AndroidBridge.Instance.CallFun("openQuestionH5", winId);
        }
        // 问卷调查 请求弹窗配置
        public override void getQuestionWinConfig() 
        { 
            AndroidBridge.Instance.CallFun("getQuestionWinConfig");
        }
        // 问卷调查 获取资源更新状态
        public override int getQuestionResState() 
        {
           return AndroidBridge.Instance.CallFun<int>("getQuestionResState");
        }
        // 问卷调查 获取问卷调查资源
        public override void getVerForNet() 
        { 
            AndroidBridge.Instance.CallFun("getVerForNet");
        }
        // 产品-问卷调查 打开h5页
        public override void openSurveyH5(string winId) 
        { 
            AndroidBridge.Instance.CallFun("openSurveyH5", winId);
        }
        // 产品-问卷调查 请求弹窗配置
        public override void getSurveyWinConfig() 
        { 
            AndroidBridge.Instance.CallFun("getSurveyWinConfig");
        }
        // 产品-问卷调查 获取资源更新状态
        public override int getSurveyResState() 
        { 
            return AndroidBridge.Instance.CallFun<int>("getSurveyResState");
        }
        // 产品-问卷调查 获取问卷调查资源
        public override void getSurveyVerForNet() 
        { 
            AndroidBridge.Instance.CallFun("getSurveyVerForNet");
        }
        // 获取投放渠道
        public override string getBuyChannel() 
        { 
            return AndroidBridge.Instance.CallFun<string>("getBuyChannel"); 
        }
        // 获取投放账户
        public override string getBuyUserId() 
        { 
            return AndroidBridge.Instance.CallFun<string>("getBuyUserId"); 
        }
        // 积分v3获取订单列表
        public override void getOrderDataV3(string outOrderId) 
        { 
            AndroidBridge.Instance.CallFun("getOrderDataV3", outOrderId); 
        }
        // 积分v3获取商品列表
        public override void getProductDataV3() 
        { 
            AndroidBridge.Instance.CallFun("getProdouctDataV3"); 
        }
        // 积分v3获取未发货订单列表
        public override void getLostOrderDataV3() 
        {
            AndroidBridge.Instance.CallFun("getLostOrderDataV3"); 
        }
        // 积分v3更新订单列表状态
        public override void updateOrderStateV3(string orderList) 
        { 
            AndroidBridge.Instance.CallFun("updateOrderStateV3", orderList);
        }
        // 积分v3打开h5页
        public override void openNewIntegralActivityV3(string actJson) 
        { 
            AndroidBridge.Instance.CallFun("openNewIntegralActivityV3", actJson);
        }

        // 获取Assets下文件内容
        public override string getAssetsFileData(string fileName) 
        { 
            return AndroidBridge.Instance.CallFun<string>("getAssetsFileData", fileName); 
        }

        /// <summary>
        /// 获取apk更新弹窗信息
        /// </summary>
        /// <returns></returns>
        public override string getUpdateInfo() 
        { 
            return AndroidBridge.Instance.CallFun<string>("getUpdateInfo"); 
        }


        /// <summary>
        /// 根据key获取ConfigVigame.xml中的值
        /// </summary>
        /// <param name="key">关键字</param>
        /// <returns></returns>
        public override string getConfigVigameValue(string key) 
        { 
            return AndroidBridge.Instance.CallFun<string>("getConfigVigameValue", key);
        }

        /// <summary>
        /// 设置unity当前节点信息
        /// </summary>
        /// <param name="nodeInfo"></param>
        public override void setNodeInfo(string nodeInfo) 
        { 
            AndroidBridge.Instance.CallFun("setNodeInfo", nodeInfo);
        }

        /// <summary>
        /// 获取签名验证MD5
        /// </summary>
        /// <returns></returns>
        public override string getSignMd5() 
        { 
            return AndroidBridge.Instance.CallFun<string>("getSignMd5");
        }

        /// <summary>
        /// 获取opengl版本
        /// </summary>
        /// <returns></returns>
        public override string getOpenGLVersion() 
        {
            return AndroidBridge.Instance.CallFun<string>("getOpenGLVersion");
        }

        /// <summary>
        /// 打开deepLink
        /// </summary>
        /// <param name="openUrl">deepLink链接</param>
        /// <returns>0失败；1成功</returns>
        public override int openDeepLink(string openUrl) 
        { 
            return AndroidBridge.Instance.CallFun<int>("openDeepLink", openUrl);
        }

        /// <summary>
        /// 打开支付宝DeepLink链接
        /// </summary>
        /// <returns>0失败；1成功</returns>
        public override int openZfbDp() 
        { 
            return AndroidBridge.Instance.CallFun<int>("openZfbDp");
        }

        /// <summary>
        /// 获取动能id
        /// </summary>
        /// <returns>动能id</returns>
        public override string getDnid() 
        { 
            return AndroidBridge.Instance.CallFun<string>("getDnid"); 
        }

        /// <summary>
        /// 设置c++日志开关
        /// </summary>
        /// <param name="flag">false不打印；true打印</param>
        public override void setIsShowLog(bool flag) 
        { 
            AndroidBridge.Instance.CallFun("setLogFlag", flag);
        }

        /// <summary>
        /// 上报用户信息
        /// </summary>
        /// <param name="openId">用户唯一id</param>
        /// <param name="json">信息必须为json格式</param>
        public override void ReportUserData(string openId, string json) 
        {
            AndroidBridge.Instance.CallFun("reportUserData", json);
        }

        /// <summary>
        /// 获取用户上报信息
        /// </summary>
        /// <param name="openId">用户唯一id</param>
        public override void GetReportUserData(string openId) 
        {
            AndroidBridge.Instance.CallFun("getReportUserData");
        }

        
        /// <summary>
        /// 获取启动activities
        /// </summary>
        /// <returns></returns>
       public override string getTasksActivities()
       {
            return AndroidBridge.Instance.CallFun<string>("getTasksActvitys"); 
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
        public override void gameSystemLogin(string pwd, string email, string userName, int lv, int level, int gold, int accountType, Dictionary<string, string> itemList, string wxId, string wxName, string wxHead) 
        {
            AndroidBridge.Instance.CallFun("gameSystemLogin", pwd, email, userName, lv, level, gold, accountType, DicToMap(itemList), wxId, wxName, wxHead); 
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
            AndroidBridge.Instance.CallFun("gameSystemLogin", pwd, email, userName, lv, level, gold, accountType, itemList, wxId, wxName, wxHead); 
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
            AndroidBridge.Instance.CallFun("gameSystemQuery", loginId, pwd, email, userName, lv, level, gold, accountType, DicToMap(itemList), wxId, wxName, wxHead); 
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
            AndroidBridge.Instance.CallFun("gameSystemQuery", loginId, pwd, email, userName, lv, level, gold, accountType, itemList, wxId, wxName, wxHead); 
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
        public override void gameSystemReport(string loginId, int lv, int level, int gold, Dictionary<string, string> itemList, string goldLog, string toolLog) 
        {
            AndroidBridge.Instance.CallFun("gameSystemReport", loginId,lv, level, gold, DicToMap(itemList), goldLog, toolLog); 
        }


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
            AndroidBridge.Instance.CallFun("gameSystemReport", loginId,lv, level, gold, itemList, goldLog, toolLog);  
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
            AndroidBridge.Instance.CallFun("gameSystemBind", loginId, accountId, verifyCode, accountHead, accountName, accountType); 
        }

        /// <summary>
        /// 设置用户系统协议域名
        /// </summary>
        /// <param name="url"></param>
        /// <param name="version"></param>
        public override void setGameSystemUrl(string url, string version = "2") 
        {
            if (!url.EndsWith("/"))
            {
                url += "/"; 
            }
            if (string.Compare(version, "2", StringComparison.Ordinal) > 0)
            {
                AndroidBridge.Instance.CallFun("setGameSystemUrl", url, version); 
            } else {
                AndroidBridge.Instance.CallFun("setGameSystemUrl", url); 
            }
        }

        public override void gameSystemGetServerTime() 
        {
            AndroidBridge.Instance.CallFun("gameSystemServerTime"); 
        }

        public override void gameSystemFlushAesKey() 
        {
            AndroidBridge.Instance.CallFun("gameSystemFlushAesKey"); 
        }

        /// <summary>
        /// 判断模块是否存在
        /// </summary>
        /// <param name="moduleName">完整的模块名和版本</param>
        /// <returns></returns>
        public override bool IsExistModule(string moduleName) 
        { 
            return AndroidBridge.Instance.CallFun<bool>("isExistModule", moduleName);
        }

        /// <summary>
        /// 打开营销调试页
        /// </summary>
        public override void ShowYXDebugDialog() 
        {
            AndroidBridge.Instance.CallFun("showYXDebugDialog"); 
        }

        /// <summary>
        /// 设置用户账号系统ID
        /// </summary>
        /// <param name="accountId">账号id</param>
        public override void SetLoginId(string accountId) 
        {
            AndroidBridge.Instance.CallFun("setAccountId", accountId); 
        }

        /// <summary>
        /// 获取邮件配置
        /// </summary>
        public override void GetMailConfig(string userId) 
        {
            AndroidBridge.Instance.CallFun("getMailConfig", userId);
        }

        /// <summary>
        /// 获取黑名单数据
        /// </summary>
        public override void GetBlackConfig(string userId) 
        {
            AndroidBridge.Instance.CallFun("getBlackConfig", userId);
        }

        /// <summary>
        /// 是否不主动弹出实名认证
        /// </summary>
        /// <param name="isForce">true不主动弹，默认主动弹出</param>
        public override void SetAuthForceClose(bool isForce)
        {
            AndroidBridge.Instance.CallFun("setAuthForceClose", isForce);
        }

        /// <summary>
        /// 实名认证开关状态
        /// </summary>
        /// <returns>1游戏弹出，0不弹出</returns>
        public override int GetAuthState()
        {
            return AndroidBridge.Instance.CallFun<int>("authState");
        }

        /// <summary>
        /// 实名认证
        /// </summary>
        /// <param name="name">姓名</param>
        /// <param name="cardId">身份证号</param>
        public override void AuthCertify(string name, string cardId)
        {
            AndroidBridge.Instance.CallFun("certification", name, cardId);
        }

        /// <summary>
        /// 获取未成年人游戏时间
        /// </summary>
        public override void GameHolidays()
        {
            AndroidBridge.Instance.CallFun("gameHolidays");
        }

        // <summary>
        /// 自定义拉取启动应用列表
        /// <param name="url"></param>
        /// </summary>
        public override void PullLaunchAppList(string url) 
        {
            AndroidBridge.Instance.CallFun("pullLaunchAppList", url);
        }

        /// <summary>
        /// 打开webgl游戏
        /// <param name="url"></param>
        /// </summary>
        public override void OpenWebGLGame(string url) 
        {
            AndroidBridge.Instance.CallFun("OpenWebGLGame", url);
        }

        /// <summary>
        /// 上报abtest事件
        /// <param name="action"></param>
        /// </summary>
        public override void ReportAbTestAction(string action) 
        {
            AndroidBridge.Instance.CallFun("reportAbTestAction", action);
        }

        public override bool IdentityCardVerification(string cardId) 
        {
            return AndroidBridge.Instance.CallFun<bool>("identityCardVerification", cardId);
        }
        public override void RequestPermission(string per)
        {
            AndroidBridge.Instance.CallFun("requestPermissions", per);
        }
        public override bool GrantedPermission(string per)
        {
            return AndroidBridge.Instance.CallFun<bool>("grantedPermission", per);
        }

        public override string GetLaunchOption()
        {
            return AndroidBridge.Instance.CallFun<string>("getLaunchOption");
        }

        public override void OpenClientCenter(string title, string loginId) 
        {
            AndroidBridge.Instance.CallFun("openClientCenter", title, loginId, true);
        }

        public override void GetLocationInfo()
        {
            AndroidBridge.Instance.CallFun("getLocationInfo");
        }

        public override void OpenQuestionnaire(string url)
        {
            AndroidBridge.Instance.CallFun("openQuestionnaire", url);
        }
        
        public override bool OpenNotificationSettings() 
        {
            return AndroidBridge.Instance.CallFun<bool>("openNotificationSettings");
        }

        public override void OpenDB() 
        {
            AndroidBridge.Instance.CallFun("openDB");
        }

        public override string GetCity()
        {
            return AndroidBridge.Instance.CallFun<string>("getCity");
        }

        public override string GetIp()
        {
            return AndroidBridge.Instance.CallFun<string>("getIp");
        }

        public override void GetLoginNoticeConfig()
        {
            AndroidBridge.Instance.CallFun("getLoginNoticeConfig");
        }

        public override void GetGameNoticeConfig()
        {
            AndroidBridge.Instance.CallFun("getGameNoticeConfig");
        }

        public override void GetAccountLevel() 
        {
            AndroidBridge.Instance.CallFun("getAccountLevel");
        }
        
        public override void GetAccountInfo() 
        {
            AndroidBridge.Instance.CallFun("getAccountInfo");
        }
        
        public override string GetHostUrl(string host, string pro)
        {
            return AndroidBridge.Instance.CallFun<string>("getHostUrl", host, pro);
        }

        public override string GetScreenSafeRect()
        {
            return AndroidBridge.Instance.CallFun<string>("getScreenSafeRect");
        }

        public override bool SpecialScreenCheck()
        {
            return AndroidBridge.Instance.CallFun<bool>("checkHasCutout");
        }

        public override void SetDebug(bool isDebug)
        {
            AndroidBridge.Instance.CallFun("setDebug", isDebug);
        }

        public override bool IsPatch()
        {
            var tag = AndroidBridge.Instance.CallFun<bool>("isPatch");
            return tag;
        }

        public override void Log(string tag, string msg) 
        { 
            AndroidBridge.Instance.CallFun("d", tag, msg);
        }
        
        public override void PushSubscribe(string pushId, string pushMsg, string pushPolicy) 
        { 
            AndroidBridge.Instance.CallFun("pushSubscribe", pushId, pushMsg, pushPolicy);
        }
        
        public override void PushCancel(string pushId) 
        { 
            AndroidBridge.Instance.CallFun("pushCancel", pushId);
        }

        public override void OpenRealNameAuth() 
        {
            AndroidBridge.Instance.CallFun("openAuth");
        }

        public override void OhayooGetAbConfig(string key) 
        {
            AndroidBridge.Instance.CallFun("ohayooGetAbConfig", key);
        }
        
        public override void OhayooSetInitCallback()
        {
            AndroidBridge.Instance.CallFun("ohayooSetInitCallback");
        }

        public override void ShowBlackDialog() 
        {
            AndroidBridge.Instance.CallFun("checkAndShowDialogIfBlacklist");
        }

        public override void ShowCdKeyDialog(string cdKey) 
        {
            AndroidBridge.Instance.CallFun("showCdKeyDialog", cdKey);
        }

        public override void ShowTipDialog(string title, string tipContent)
        {
            AndroidBridge.Instance.CallFun("showTipDialog", title, tipContent);
        }
    }
}
