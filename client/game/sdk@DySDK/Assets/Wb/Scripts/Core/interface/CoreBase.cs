using System;
using UnityEngine;
using UnityEngine.UI;
using System.Collections.Generic;
#if DY_MINI_GAME
using StarkSDKSpace;
#endif
namespace Wb
{
    abstract public class CoreBase
    {
        public virtual void init() { }
        public virtual void UseCDKey(string dhm) { }
        public virtual void GetCDKeyInfo(string dhm) { }
        public virtual bool CDKeyIsSupport() { return false; }
        public virtual void OpenActivityPage() { }
        public virtual void OpenActivityNotice() { }
        public virtual void OpenRank() { }
        public virtual void OpenUserAgreement() { }
        public virtual void OpenPrivacyPolicy() { }
        public virtual void OpenUserAgreementByWeb() { }
        public virtual void OpenUserAgreementNoCompany() { }
        public virtual void OpenFeedback() { }
        public virtual void OpenFeedback(string loginId, string title) { }
        public virtual void OpenMarketPlus(string url, string param) { }
        public virtual void SumbitRankData(string userId, int level, int score, int usedCoins, int leftCoins) { }
        public virtual void SetGameName(string gameName) { }

        public virtual string GetAppName() { return ""; }
        public virtual string GetChannel() { return ""; }
        public virtual string GetPrjid() { return ""; }
        public virtual string GetAppid() { return ""; }
        public virtual string GetLsn() { return ""; }
        public virtual string GetCLsn() { return ""; }
        public virtual string GetUuid() { return ""; }
        public virtual string GetImsi() { return ""; }
        public virtual string GetImei() { return ""; }
        public virtual string GetOaid() { return ""; }
        public virtual string GetAndroidId() { return ""; }
        public virtual string GetAppKey() { return ""; }
        public virtual int GetNetState() { return -1; }
        public virtual string GetScreenSafeRect() { return ""; }
        public virtual bool SpecialScreenCheck() { return true; }
        
        public virtual string GetSignature() { return ""; }

        public virtual string GetPackageName() { return ""; }

        public virtual string GetVerName() { return ""; }
        //返回值：true-非审核状态 false-审核中
        public virtual bool GetAuditSwitch() { return true; }

        public virtual string GetCustomSwitch(string key) { return ""; }
        public virtual bool GetIsHarmonyOs() { return false; }
        public virtual void OpenUrl(string url) { }
        public virtual void OpenInnerUrl(string url) { }
        public virtual void OpenDialogWeb(string url, string title) { }
        public virtual void OpenActivityWeb(string url, string title) { }
        public virtual void NotifyNotification(int id, string body, long fireDate, int unitInterval, Dictionary<string, string> userinfo) { }
        public virtual void CancleNotification(int id) { }
        public virtual void CancleNotificationAll() { }
        public virtual bool Fastmark() { return false; }
        public virtual void JumpComment() { }
        public virtual void CloseAccount() { }
        public virtual void InitGameConfig(int version) { }
        public virtual string GetConfigValue(string key) { return ""; }
        // 移动积分兑换 获取积分数据
        public virtual void GetIntegralData() { }
        // 移动积分兑换 上报接口
        public virtual void ReportIntegral(String json) { }
        // 移动积分兑换 打开h5界面
        public virtual void OpenIntegralActivity() { }
        // 更新敏感词配置
        public virtual void wordFilterUpdate() { }
        // 处理敏感词
        public virtual string wordFilter(string sentence) { return ""; }
        // 设置当前scene的名称
        public virtual void setSceneName(string name) { }
        // 积分模块是否打开s
        public virtual bool isRedeemEnable() { return true; }
        // 积分v2获取订单列表
        public virtual void getOrderData(string outOrderId) { }
        // 积分v2获取商品列表
        public virtual void getProductData() { }
        // 积分v2获取未发货订单列表
        public virtual void getLostOrderData() { }
        // 积分v2更新订单列表状态
        public virtual void updateOrderState(string orderList) { }
        // 积分v2打开h5页
        public virtual void openNewIntegralActivity(string actJson) { }
        // 问卷调查 打开h5页
        public virtual void openQuestionH5(string winId) { }
        // 问卷调查 请求弹窗配置
        public virtual void getQuestionWinConfig() { }
        // 问卷调查 获取资源更新状态
        public virtual int getQuestionResState() { return 0; }
        // 问卷调查 获取问卷调查资源
        public virtual void getVerForNet() { }
        // 产品-问卷调查 打开h5页
        public virtual void openSurveyH5(string winId) { }
        // 产品-问卷调查 请求弹窗配置
        public virtual void getSurveyWinConfig() { }
        // 产品-问卷调查 获取资源更新状态
        public virtual int getSurveyResState() { return 0; }
        // 产品-问卷调查 获取问卷调查资源
        public virtual void getSurveyVerForNet() { }
        // 获取投放渠道
        public virtual string getBuyChannel() { return ""; }
        // 获取投放账户
        public virtual string getBuyUserId() { return ""; }
        // 积分v3获取订单列表
        public virtual void getOrderDataV3(string outOrderId) { }
        // 积分v3获取商品列表
        public virtual void getProductDataV3() { }
        // 积分v3获取未发货订单列表
        public virtual void getLostOrderDataV3() { }
        // 积分v3更新订单列表状态
        public virtual void updateOrderStateV3(string orderList) { }
        // 积分v3打开h5页
        public virtual void openNewIntegralActivityV3(string actJson) { }

        // 获取Assets下文件内容
        public virtual string getAssetsFileData(string fileName) { return ""; }

        /// <summary>
        /// 获取apk更新弹窗信息
        /// </summary>
        /// <returns></returns>
        public virtual string getUpdateInfo() { return ""; }

        /// <summary>
        /// 根据key获取ConfigVigame.xml中的值
        /// </summary>
        /// <param name="key">关键字</param>
        /// <returns></returns>
        public virtual string getConfigVigameValue(string key) { return ""; }

        /// <summary>
        /// 设置unity当前节点信息
        /// </summary>
        /// <param name="nodeInfo"></param>
        public virtual void setNodeInfo(string nodeInfo) { }

        /// <summary>
        /// 获取签名验证MD5
        /// </summary>
        /// <returns></returns>
        public virtual string getSignMd5() { return ""; }

        /// <summary>
        /// 获取opengl版本
        /// </summary>
        /// <returns></returns>
        public virtual string getOpenGLVersion() { return ""; }

        /// <summary>
        /// 打开deepLink
        /// </summary>
        /// <param name="openUrl">deepLink链接</param>
        /// <returns>0失败；1成功</returns>
        public virtual int openDeepLink(string openUrl) { return 0; }

        /// <summary>
        /// 打开支付宝DeepLink链接
        /// </summary>
        /// <returns>0失败；1成功</returns>
        public virtual int openZfbDp() { return 0; }

        /// <summary>
        /// 获取动能id
        /// </summary>
        /// <returns>动能id</returns>
        public virtual string getDnid() { return ""; }

        /// <summary>
        /// 设置c++日志开关
        /// </summary>
        /// <param name="flag">false不打印；true打印</param>
        public virtual void setIsShowLog(bool flag) { }

        /// <summary>
        /// 上报用户信息
        /// </summary>
        /// <param name="openId">用户唯一id</param>
        /// <param name="json">信息必须为json格式</param>
        public virtual void ReportUserData(string openId, string json) { }

        /// <summary>
        /// 获取用户上报信息
        /// </summary>
        /// <param name="openId">用户唯一id</param>
        public virtual void GetReportUserData(string openId) { }

        /// <summary>
        /// 更新微信信息
        /// </summary>
        /// <param name="openId">用户唯一id</param>
        /// <param name="wxHead">头像地址</param>
        /// <param name="nickName">昵称</param>
        /// <param name="dataType">数据类型 1：微信数据 2：游戏数据</param>
        public virtual void UpdateWxInfoUserData(string openId, string wxHead, string nickName, string dataType) { }
        
        /// <summary>
        /// 获取回流邀请配置及奖励详情
        /// </summary>
        /// <param name="openId">用户唯一id</param>
        public virtual void ShareConfigUserData(string openId) { }

        /// <summary>
        /// 排行榜提交分数
        /// </summary>
        /// <param name="openId">用户唯一id</param>
        /// <param name="score">分值</param>
        public virtual void UpScoreUserData(string openId, string score) { }
        
        /// <summary>
        /// 排行榜详情
        /// </summary>
        /// <param name="openId">用户唯一id</param>
        /// <param name="pageNum">当前页码</param>
        public virtual void RankListUserData(string openId, string pageNum) { }
        
        /// <summary>
        /// 回流邀请领取奖励
        /// </summary>
        /// <param name="openId">用户唯一id</param>
        /// <param name="posId">邀请分享的位置id</param>
        public virtual void ReceiveAwardUserData(string openId, string posId) { }

        /// <summary>
        /// 获取启动activities
        /// </summary>
        /// <returns></returns>
        public virtual string getTasksActivities() { return ""; }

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
        /// <param name="force">true强制登录</param>
        public virtual void gameSystemLogin(string pwd, string email, string userName, int lv, int level, int gold, int accountType, string itemList, string wxId, string wxName, string wxHead, bool force) {}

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
        public virtual void gameSystemLogin(string pwd, string email, string userName, int lv, int level, int gold, int accountType, Dictionary<string, string> itemList, string wxId, string wxName, string wxHead) {}
        
        /// <summary>
        /// 用户数据交换
        /// </summary>
        /// <param name="loginId"></param>
        /// <param name="lv"></param>
        /// <param name="level"></param>
        /// <param name="gold"></param>
        /// <param name="itemList"></param>
        /// <param name="wxId"></param>
        /// <param name="wxName"></param>
        /// <param name="wxHead"></param>
        public virtual void gameSystemExchangeData(string loginId, int lv, int level, int gold, string itemList, string wxId, string wxName, string wxHead) {}

        public virtual void gameSystemQuery(string loginId) {}
        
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
        public virtual void gameSystemQuery(string loginId, string pwd, string email, string userName, int lv, int level, int gold, int accountType, Dictionary<string, string> itemList, string wxId, string wxName, string wxHead) {}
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
        public virtual void gameSystemQuery(string loginId, string pwd, string email, string userName, int lv, int level, int gold, int accountType, string itemList, string wxId, string wxName, string wxHead) {}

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
        public virtual void gameSystemReport(string loginId, int lv, int level, int gold, Dictionary<string, string> itemList, string goldLog, string toolLog) {}
   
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
        public virtual void gameSystemReport(string loginId, int lv, int level, int gold, string itemList, string goldLog, string toolLog) {}
        
        /// <summary>
        /// 绑定微信/QQ/手机号/邮箱等接口
        /// </summary>
        /// <param name="loginId">登录id</param>
        /// <param name="accountId">微信openid、QQ的openid、手机号、邮箱地址</param>
        /// <param name="verifyCode">验证码</param>
        /// <param name="accountHead">头像</param>
        /// <param name="accountName">账号名称</param>
        /// <param name="accountType">账号类型1：微信；2：QQ；3：邮箱；4、手机号</param>
        public virtual void gameSystemBind(string loginId, string accountId, string verifyCode, string accountHead, string accountName, int accountType) {}

        /// <summary>
        /// 设置用户系统协议域名
        /// </summary>
        /// <param name="url"></param>
        /// <param name="version">用户系统协议版本</param>
        public virtual void setGameSystemUrl(string url, string version = "2") {}

        /// <summary>
        /// 邀请分享配置/详情下发接口
        /// </summary>
        /// <param name="loginId">登录id</param>
        public virtual void gameSystemInviteShare(string loginId) {}

        /// <summary>
        /// 邀请分享领取奖励接口
        /// </summary>
        /// <param name="loginId"></param>
        /// <param name="posId"></param>
        public virtual void gameSystemInviteAward(string loginId, string posId) {}

        /// <summary>
        /// 礼包分享配置获取接口
        /// </summary>
        /// <param name="loginId"></param>
        public virtual void gameSystemGiftPanel(string loginId) {}

        /// <summary>
        /// 礼包分享开始分享接口
        /// </summary>
        /// <param name="loginId"></param>
        public virtual void gameSystemGiftShare(string loginId) {}

        /// <summary>
        /// 礼包分享卡片进入接口
        /// </summary>
        /// <param name="loginId"></param>
        public virtual void gameSystemGiftEnter(string loginId) {}

        /// <summary>
        /// 礼包分享领取奖励接口
        /// </summary>
        /// <param name="loginId"></param>
        public virtual void gameSystemGiftAward(string loginId, string awardType, string giftId, string shareGiftInfo) {}

        /// <summary>
        /// 用户系统分享
        /// </summary>
        /// <param name="info"></param>
        public virtual void gameSystemShareAppMessage(string info) {}
        
        public virtual void gameSystemUpdateWxInfo(string loginId, string wxName, string wxHead) {}
        public virtual void gameSystemGetRankConfig(string loginId) {}
        public virtual void gameSystemUpdateRankScore(string loginId, string rankId, int score) {}
        public virtual void gameSystemGetRankList(string loginId, string rankId, int pageNum) {}
        public virtual void gameSystemLockLogin(string loginId) {}
        public virtual void gameSystemGetServerTime() {}

        /// <summary>
        /// 微信小游戏sdk初始化
        /// </summary>
        /// <param name="appid"></param>
        /// <param name="appKey"></param>
        /// <param name="offerId">米大师侧申请的应用ID</param>
        /// <param name="cloudEnv">云函数的环境ID</param>
        /// <param name="payRate">根据小游戏平台配置支付时设置的支付比例（1：1、1：10、1：100）确认传1、10、100</param>
        /// <param name="gravityEngineToken">引力引擎token</param>
        /// <param name="isRelax">是否为超休游戏</param>
        public virtual void miniGameInit(string appid, string appKey, string offerId, string cloudEnv, int payRate, string gravityEngineToken, bool isRelax) {}

        /// <summary>
        /// 设置微信小游戏用户信息上报协议url地址
        /// </summary>
        /// <param name="url"></param>
        /// <param name="ver"></param>
        public virtual void setUserDataUrl(string url, int ver) {}

        /// <summary>
        /// 一次性订阅消息通知
        /// </summary>
        /// <param name="templateId">模板id，根据游戏后台的模板id</param>
        /// <param name="noticeTime">通知时间戳</param>
        public virtual void setSubscribe(string templateId, string noticeTime) {}

        /// <summary>
        /// iOS关闭实名认证弹窗
        /// </summary>
        public virtual void closeAutoAlertUserAuth() {}

        /// <summary>
        /// iOS打开实名认证弹窗
        /// </summary>
        public virtual void realNameAuthStart() {}

        /// <summary>
        /// 微信小游戏获取openid的hash值getOpenCode
        /// </summary>
        /// <returns></returns>
        public virtual string GetOpenCode() { return "";}

        /// <summary>
        /// 判断模块是否存在
        /// </summary>
        /// <param name="moduleName">完整的模块名和版本</param>
        /// <returns></returns>
        public virtual bool IsExistModule(string moduleName) { return true; }

        /// <summary>
        /// 打开营销调试页
        /// </summary>
        public virtual void ShowYXDebugDialog() {}

        /// <summary>
        /// 设置用户账号系统ID
        /// </summary>
        /// <param name="accountId">账号id</param>
        public virtual void SetLoginId(string accountId) {}

        /// <summary>
        /// 小游戏-调用sdk方法并携带返回值
        /// </summary>
        /// <param name="funcName">函数名称</param>
        /// <param name="arg1">参数1</param>
        /// <param name="arg2">参数2</param>
        /// <param name="arg3">参数3</param>
        /// <returns></returns>
        public virtual string DnCallFuncReturn(string funcName, string arg1, string arg2, string arg3) { return ""; }

        /// <summary>
        /// 小游戏-获取互推配置
        /// </summary>
        public virtual void GetMiniPushConfig() {}

        /// <summary>
        /// 小游戏-跳转小游戏
        /// </summary>
        /// <param name="eventId">互推事件id即列表名称</param>
        /// <param name="placement">位置</param>
        /// <param name="pushAppID">要打开的小游戏appId</param>
        /// <param name="openPath">打开的页面路径</param>
        /// <param name="extraData">需要传递给目标小程序的数据</param>
        /// <param name="envVersion">要打开的小程序版本，仅在当前小程序为开发版或体验版时此参数有效</param>
        /// <param name="shortLink">小程序链接，当传递该参数后，可以不传 appId 和 path。链接可以通过【小程序菜单】->【复制链接】获取。</param>
        public virtual void navigateToMiniProgram(string eventId, string placement, string pushAppID, string openPath, string extraData, string envVersion, string shortLink) {}

        /// <summary>
        /// 获取服务器时间戳
        /// </summary>
        public virtual void GetServerTime() {}

        /// <summary>
        /// 获取服务端openid的hash值
        /// </summary>
        /// <returns></returns>
        public virtual string GetUserCode () { return ""; }

        /// <summary>
        /// 获取邮件配置
        /// </summary>
        public virtual void GetMailConfig(string userId) {}

        /// <summary>
        /// 获取黑名单数据
        /// </summary>
        public virtual void GetBlackConfig(string userId) {}

        /// <summary>
        /// 是否不主动弹出实名认证
        /// </summary>
        /// <param name="isForce">true不主动弹，默认主动弹出</param>
        public virtual void SetAuthForceClose(bool isForce) {}

        /// <summary>
        /// 实名认证开关状态
        /// </summary>
        /// <returns>1游戏弹出，0不弹出</returns>
        public virtual int GetAuthState() { return 0; }

        /// <summary>
        /// 实名认证
        /// </summary>
        /// <param name="name">姓名</param>
        /// <param name="cardId">身份证号</param>
        public virtual void AuthCertify(string name, string cardId) { }

        /// <summary>
        /// 获取未成年人游戏时间
        /// </summary>
        public virtual void GameHolidays() { }

        /// <summary>
        /// 设置获取服务器时间地址
        /// </summary>
        public virtual void SetServeTimeUrl(string url) {}

        /// <summary>
        /// 自定义拉取启动应用列表
        /// <param name="url"></param>
        /// </summary>
        public virtual void PullLaunchAppList(string url) {}

        /// <summary>
        /// 打开webgl游戏
        /// <param name="url"></param>
        /// </summary>
        public virtual void OpenWebGLGame(string url) {}

        /// <summary>
        /// 上报abtest事件
        /// <param name="action"></param>
        /// </summary>
        public virtual void ReportAbTestAction(string action) {}

        public virtual void GameClubButtonCreate(RectTransform trans, GameClubBase param) {}
        public virtual void GameClubButtonDestroy() {}
        public virtual void GameClubButtonHide() {}
        public virtual void GameClubButtonShow() {}
        public virtual void GameClubButtonOffTap() {}

        public virtual void FeedbackButtonCreate(RectTransform trans, GameClubBase param) {}
        public virtual void FeedbackButtonDestroy() {}
        public virtual void FeedbackButtonHide() {}
        public virtual void FeedbackButtonShow() {}
        public virtual void FeedbackButtonOffTap() {}
        public virtual void MsgSecCheck(string content, string scene, string openid, string title, string nickname, string signature) {}
        public virtual bool IdentityCardVerification(string cardId) { return false; }
        public virtual void OpenPrivacy(RawImage rawImage, string company, string title, string color, bool isShowHeader) {}
        public virtual void HidePrivacy() {}
        public virtual void ShowLoginTip(RawImage rawImage) {}
        public virtual void HideLoginTip() {}
        public virtual void RequestPermission(string per) {}
        public virtual bool GrantedPermission(string per) { return false; }
        public virtual string GetLaunchOption() { return ""; }
        public virtual void OpenClientCenter(string title, string loginId) {}
        public virtual void InitMockConfig(string appid, string prjId, string appKey) {}
        public virtual void GetLocationInfo() {}
        public virtual void OpenQuestionnaire(string url) {}
        public virtual bool OpenNotificationSettings() {return false; }
        public virtual void OpenDB() {}
        public virtual string GetCity() { return ""; }
        public virtual string GetIp() { return ""; }
        public virtual void ReportSubscribe(string url, string templateId) { }
        public virtual void ChooseMedia() {}
        public virtual void UpLoadFile(string path) {}
        public virtual void AddQuery(string query) {}
        public virtual void GetWxGiftInfo() {}
        public virtual bool IsSupportExit() {return false; }
        public virtual bool IsSupportRestart() {return false; }
        public virtual void RestartMiniProgram() {}
        public virtual void ExitMiniProgram() {}
        public virtual void GetLoginNoticeConfig() {}
        public virtual void GetGameNoticeConfig() {}
        public virtual bool IsNewUser(){ return false; }
        public virtual void GetAccountLevel() {}
        public virtual ShareItem GetSharePlacement(string shareName) { return null; }
#if DY_MINI_GAME
        public virtual StarkSystemInfo GetSystemInfo() { return new StarkSystemInfo(); }
#endif
        public virtual string GetHostUrl(string host, string pro) { return ""; }
        public virtual string GetDataCdn() { return ""; }
        public virtual string GetItem(string key, string value) { return value; }
        public virtual void GetPrivacySetting() { }
        public virtual void RequirePrivacyAuthorize() { }
        public virtual void OpenPrivacyContract() { }
        public virtual void OnNeedPrivacyAuthorization() { }
        public virtual void AgreePrivacy() { }
        public virtual void DisagreePrivacy() { }
		public virtual void SetDebug(bool isDebug) { }
        
        public virtual Dictionary<string, string> GetLaunchOptionQuery() { return null; }
    } 
}