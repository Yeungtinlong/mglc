

using System;
using System.Collections;
using System.Collections.Generic;
using UnityEngine.Events;
using UnityEngine;

namespace Wb
{
#if UNITY_IOS
    internal class CoreIos : CoreBase
    {
        public override void init()
        {
        }

        public override void UseCDKey(string dhm)
        {
            IosBridge.UseCDKey(dhm);
        }

        public override bool CDKeyIsSupport()
        {
            return IosBridge.CDKeyIsSupport();
        }

        public override void OpenActivityPage()
        {
            IosBridge.OpenActivityPage();
        }
        public override void OpenActivityNotice()
        {
            IosBridge.OpenActivityNotice();
        }
        public override void OpenRank()
        {
            IosBridge.OpenRank();
        }
        public override void OpenUserAgreement()
        {
            IosBridge.OpenUserAgreement();
        }
        public override void OpenUserAgreementNoCompany()
        {
            IosBridge.OpenUserAgreementNoCompany();
        }
        public override void OpenPrivacyPolicy()
        {
            IosBridge.OpenPrivacyPolicy();
        }
        public override void OpenUserAgreementByWeb()
        {
            IosBridge.OpenUserAgreementByWeb();
        }
        public override void OpenFeedback()
        {
            IosBridge.OpenFeedback("", "");
        }
        public override void SumbitRankData(string userId, int level, int score, int usedCoins, int leftCoins)
        {
            IosBridge.SumbitRankData(userId, level, score, usedCoins, leftCoins);
        }

        public override void SetGameName(string gameName)
        {
            IosBridge.SetGameName(gameName);
        }

        public override string GetAppName(){
            return IosBridge.GetAppName();    
        }

        public override string GetChannel()
        {
            return IosBridge.GetChannel();
        }
        public override string GetPrjid()
        {
            return IosBridge.GetPrjid();
        }
        public override string GetAppid()
        {
            return IosBridge.GetAppid();
        }

        public override string GetLsn()
        {
            return IosBridge.GetLsn();
        }

        public override string GetCLsn() { 
            return IosBridge.GetCLsn(); 
        }

        public override string GetAndroidId()
        {
            return IosBridge.GetUuid();
        }

        public override string GetUuid()
        {
            return IosBridge.GetUuid();
        }

        public override string GetImsi()
        {
            return IosBridge.GetImsi();
        }

        public override string GetImei()
        {
            return IosBridge.GetImei();
        }

        public override string GetOaid()
        {
            return "";
        }

        public override string GetAppKey()
        {
            return IosBridge.GetAppkey();
        }

        public override int GetNetState()
        {
            return IosBridge.GetNetState();
        }

        public override string GetPackageName()
        {
            return IosBridge.GetPackageName();
        }
    
        public override string GetVerName()
        {
            return IosBridge.GetVerName();
        }
    
        public override bool GetAuditSwitch()
        {
            return IosBridge.GetAuditSwitch();
        }

        public override string GetCustomSwitch(string key)
        {
            return IosBridge.GetCustomSwitch(key);
        }

        public override bool GetIsHarmonyOs()
        {
            return false;
        }
        
        public override void OpenUrl(string url)
        {
            IosBridge.OpenUrl(url);
        }
        
        public override void OpenInnerUrl(string url)
        {
            IosBridge.OpenInnerUrl(url);
        }

        public override void OpenDialogWeb(string url, string title)
        {
            IosBridge.OpenDialogWeb(url, title);
        }

        public override void OpenActivityWeb(string url, string title)
        {
            IosBridge.OpenActivityWeb(url, title);
        }

        public override void NotifyNotification(int id, string body, long fireDate, int unitInterval, Dictionary<string, string> userinfo)
        {
            string temp = "";
            foreach (var v in userinfo)
            {
                Wb.CoreManager.Instance.Log("CoreIos","Key:" + v.Key + ";Value:" + v.Value);
                string keyValue = v.Key + "," + v.Value + "#";
                temp = temp + keyValue;
            }
            string result = temp.Substring(0, temp.Length - 1);

            IosBridge.NotifyNotification(id, body, fireDate, unitInterval, result);
            //IosBridge.NotifyNotification(id, body, fireDate, unitInterval, userinfo);
        }

        public override void CancleNotification(int id)
        {
            IosBridge.CancleNotification(id);
        }
    
        public override void CancleNotificationAll()
        {
            IosBridge.CancleNotificationAll();
        }

        public override bool Fastmark()
        {
            return IosBridge.Fastmark();
        }

        public override void JumpComment()
        {
            IosBridge.JumpComment();
        }

        public override void InitGameConfig(int version) {
            IosBridge.InitGameConfig(version);
        }

        public override string GetConfigValue(string key) {
            return IosBridge.GetConfigValue(key);
        }
        // 移动积分兑换 获取积分数据
        public override void GetIntegralData() { 
            IosBridge.GetIntegralData();
        }
        // 移动积分兑换 上报接口
        public override void ReportIntegral(string json) { 
            IosBridge.ReportIntegral(json);
        }
        // 移动积分兑换 打开h5界面
        public override void OpenIntegralActivity() { 
            IosBridge.OpenIntegralActivity();
        }
        // 更新敏感词配置
        public override void wordFilterUpdate() { 
            IosBridge.wordFilterUpdate();
        }
        // 处理敏感词
        public override string wordFilter(string sentence) 
        { 
            return IosBridge.wordFilter(sentence); 
        }
        // 设置当前scene的名称
        public override void setSceneName(string name) 
        {
        }
        // 积分模块是否打开
        public override bool isRedeemEnable() 
        { 
            return true;
        }
        // 积分v2获取订单列表
        public override void getOrderData(string outOrderId) { 
            IosBridge.getOrderData(outOrderId);
        }
        // 积分v2获取商品列表
        public override void getProductData() { 
            IosBridge.getProductData();
        }
        // 积分v2获取未发货订单列表
        public override void getLostOrderData() { 
            IosBridge.getLostOrderData();
        }
        // 积分v2更新订单列表状态
        public override void updateOrderState(string orderList) { 
            IosBridge.updateOrderState(orderList);
        }
        // 积分v2打开h5页
        public override void openNewIntegralActivity(string actJson) { 
            IosBridge.openNewIntegralActivity(actJson);
        }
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
        // 获取Assets下文件内容
        public override string getAssetsFileData(string fileName) 
        {
            // return IosBridge.GetAssetsFileData(fileName);
            return "";
        }

        /// <summary>
        /// 获取apk更新弹窗信息
        /// </summary>
        /// <returns></returns>
        public override string getUpdateInfo() 
        { 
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
            return ""; 
        }

        /// <summary>
        /// 设置c++日志开关
        /// </summary>
        /// <param name="flag">false不打印；true打印</param>
        public override void setIsShowLog(bool flag) 
        { 
            IosBridge.SetIsShowLog(flag);
        }

        /// <summary>
        /// iOS关闭实名认证弹窗
        /// </summary>
        public override void closeAutoAlertUserAuth() 
        {
            IosBridge.CloseAutoAlertUserAuth();
        }

        /// <summary>
        /// iOS打开实名认证弹窗
        /// </summary>
        public override void realNameAuthStart() 
        {
            IosBridge.RealNameAuthStart();
        }

        /// <summary>
        /// 设置用户账号系统ID
        /// </summary>
        /// <param name="loginId">账号id</param>
        public override void SetLoginId(string loginId) 
        {
            IosBridge.SetLoginId(loginId); 
        }

        public override void OpenFeedback(string loginId, string title)
        {
            IosBridge.OpenFeedback(loginId, title);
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
                IosBridge.SetGameSystemUrl2(url, version); 
            } else {
                IosBridge.SetGameSystemUrl(url); 
            }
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
        public override void gameSystemLogin(string pwd, string email, string userName, int lv, int level, int gold, int accountType, string itemList, string wxId, string wxName, string wxHead, bool force) 
        {
            IosBridge.GameSystemLogin(pwd, email, userName, lv, level, gold, accountType, itemList, wxId, wxName, wxHead); 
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
            var json = "";
            if (itemList != null)
            {
                json = ToolManager.Instance.DictionaryToJson(itemList);
            }
            IosBridge.GameSystemQuery(loginId, pwd, email, userName, lv, level, gold, accountType, json, wxId, wxName, wxHead); 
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
            IosBridge.GameSystemQuery(loginId, pwd, email, userName, lv, level, gold, accountType, itemList, wxId, wxName, wxHead); 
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
            IosBridge.GameSystemReport(loginId,lv, level, gold, itemList);  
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
            IosBridge.GameSystemBind(loginId, accountId, verifyCode, accountHead, accountName, accountType); 
        }

        /// <summary>
        /// 是否不主动弹出实名认证
        /// </summary>
        /// <param name="isForce">true不主动弹，默认主动弹出</param>
        public override void SetAuthForceClose(bool isForce) 
        {
            IosBridge.SetAuthForceClose(isForce);
        }

        /// <summary>
        /// 实名认证开关状态
        /// </summary>
        /// <returns>1游戏弹出，0不弹出</returns>
        public override int GetAuthState() 
        { 
            return IosBridge.GetAuthState();
        }

        /// <summary>
        /// 实名认证
        /// </summary>
        /// <param name="name">姓名</param>
        /// <param name="cardId">身份证号</param>
        public override void AuthCertify(string name, string cardId) 
        { 
            IosBridge.AuthCertify(name, cardId);
        }

        /// <summary>
        /// 通知未成年人游戏时间开始倒计时
        /// </summary>
        public override void GameHolidays() 
        { 
            IosBridge.GameHolidays();
        }

        public override void OpenClientCenter(string title, string loginId) 
        {
            IosBridge.OpenClientCenter(title, loginId, true);
        }

        public override void OpenQuestionnaire(string url)
        {
            IosBridge.OpenQuestionnaire(url);
        }

        public override string GetLaunchOption()
        {
            return IosBridge.GetLaunchOption();
        }

        public void ReportAbTestAction(string action) 
        {
            IosBridge.ReportAbTestAction(action);
        }

        /// <summary>
        /// 打开webgl游戏
        /// <param name="url"></param>
        /// </summary>
        public override void OpenWebGLGame(string url) 
        {
            IosBridge.OpenWebGLGame(url);
        }

        // <summary>
        /// 自定义拉取启动应用列表
        /// <param name="url"></param>
        /// </summary>
        public override void PullLaunchAppList(string url) 
        {
            IosBridge.PullLaunchAppList(url);
        }

        /// <summary>
        /// 获取黑名单数据
        /// </summary>
        public override void GetBlackConfig(string userId) 
        {
            IosBridge.GetBlackConfig(userId);
        }

        /// <summary>
        /// 获取邮件配置
        /// </summary>
        public override void GetMailConfig(string userId) 
        {
            IosBridge.GetMailConfig(userId);
        }

        public override string GetHostUrl(string host, string pro)
        {
            return IosBridge.GetHostUrl(host, pro);
        }

        public override void GetGameNoticeConfig()
        {
            IosBridge.GetGameNoticeConfig();
        }

        public override void SetDebug(bool isDebug)
        {
            IosBridge.SetDebug(isDebug);
        }

        /// <summary>
        /// 根据key获取ConfigVigame.xml中的值
        /// </summary>
        /// <param name="key">关键字</param>
        /// <returns></returns>
        public override string getConfigVigameValue(string key) 
        { 
            return IosBridge.GetConfigVigameValue(key);
        }

        public override void Log(string tag, string msg) 
        { 
            UnityEngine.Debug.Log(tag + " " + msg);
        }
        
        public override void OpenRealNameAuth() 
        {
            IosBridge.RealNameAuthStart();
        }

        public override void OhayooGetAbConfig(string key) 
        {
            // IosBridge.OhayooGetAbConfig(key);
        }

        public override void OhayooSetInitCallback()
        {
            // IosBridge.OhayooSetInitCallback();
        }
    }
#endif
}
