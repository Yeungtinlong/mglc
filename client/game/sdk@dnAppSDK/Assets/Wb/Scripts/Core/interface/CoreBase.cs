using System;
using UnityEngine.UI;
using System.Collections.Generic;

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
        public virtual void GetIntegralData() { }
        public virtual void ReportIntegral(String json) { }
        public virtual void OpenIntegralActivity() { }
        public virtual void wordFilterUpdate() { }
        public virtual string wordFilter(string sentence) { return ""; }
        public virtual void setSceneName(string name) { }
        public virtual bool isRedeemEnable() { return true; }
        public virtual void getOrderData(string outOrderId) { }
        public virtual void getProductData() { }
        public virtual void getLostOrderData() { }
        public virtual void updateOrderState(string orderList) { }
        public virtual void openNewIntegralActivity(string actJson) { }
        public virtual void openQuestionH5(string winId) { }
        public virtual void getQuestionWinConfig() { }
        public virtual int getQuestionResState() { return 0; }
        public virtual void getVerForNet() { }
        public virtual void openSurveyH5(string winId) { }
        public virtual void getSurveyWinConfig() { }
        public virtual int getSurveyResState() { return 0; }
        public virtual void getSurveyVerForNet() { }
        public virtual string getBuyChannel() { return ""; }
        public virtual string getBuyUserId() { return ""; }
        public virtual void getOrderDataV3(string outOrderId) { }
        public virtual void getProductDataV3() { }
        public virtual void getLostOrderDataV3() { }
        public virtual void updateOrderStateV3(string orderList) { }
        public virtual void openNewIntegralActivityV3(string actJson) { }
        public virtual string getAssetsFileData(string fileName) { return ""; }
        public virtual string getUpdateInfo() { return ""; }
        public virtual string getConfigVigameValue(string key) { return ""; }
        public virtual void setNodeInfo(string nodeInfo) { }
        public virtual string getSignMd5() { return ""; }
        public virtual string getOpenGLVersion() { return ""; }
        public virtual int openDeepLink(string openUrl) { return 0; }
        public virtual int openZfbDp() { return 0; }
        public virtual string getDnid() { return ""; }
        public virtual void setIsShowLog(bool flag) { }
        public virtual void ReportUserData(string openId, string json) { }
        public virtual void GetReportUserData(string openId) { }
        public virtual string getTasksActivities() { return ""; }
        public virtual void gameSystemLogin(string pwd, string email, string userName, int lv, int level, int gold, int accountType, string itemList, string wxId, string wxName, string wxHead, bool force) {}
        public virtual void gameSystemLogin(string pwd, string email, string userName, int lv, int level, int gold, int accountType, Dictionary<string, string> itemList, string wxId, string wxName, string wxHead) {}
        public virtual void gameSystemExchangeData(string loginId, int lv, int level, int gold, string itemList, string wxId, string wxName, string wxHead) {}
        public virtual void gameSystemQuery(string loginId) {}
        public virtual void gameSystemQuery(string loginId, string pwd, string email, string userName, int lv, int level, int gold, int accountType, Dictionary<string, string> itemList, string wxId, string wxName, string wxHead) {}
        public virtual void gameSystemQuery(string loginId, string pwd, string email, string userName, int lv, int level, int gold, int accountType, string itemList, string wxId, string wxName, string wxHead) {}
        public virtual void gameSystemReport(string loginId, int lv, int level, int gold, Dictionary<string, string> itemList, string goldLog, string toolLog) {}
        public virtual void gameSystemReport(string loginId, int lv, int level, int gold, string itemList, string goldLog, string toolLog) {}
        public virtual void gameSystemBind(string loginId, string accountId, string verifyCode, string accountHead, string accountName, int accountType) {}
        public virtual void setGameSystemUrl(string url, string version = "2") {}
        public virtual void gameSystemInviteShare(string loginId) {}
        public virtual void gameSystemInviteAward(string loginId, string posId) {}
        public virtual void gameSystemGiftPanel(string loginId) {}
        public virtual void gameSystemGiftShare(string loginId) {}
        public virtual void gameSystemGiftEnter(string loginId) {}
        public virtual void gameSystemGiftAward(string loginId, string awardType, string giftId, string shareGiftInfo) {}
        public virtual void gameSystemShareAppMessage(string info) {}
        public virtual void gameSystemUpdateWxInfo(string loginId, string wxName, string wxHead) {}
        public virtual void gameSystemGetRankConfig(string loginId) {}
        public virtual void gameSystemUpdateRankScore(string loginId, string rankId, int score) {}
        public virtual void gameSystemGetRankList(string loginId, string rankId, int pageNum) {}
        public virtual void gameSystemLockLogin(string loginId) {}
        public virtual void gameSystemFlushAesKey() {}
        public virtual void gameSystemGetServerTime() {}
        public virtual void closeAutoAlertUserAuth() {}
        public virtual void realNameAuthStart() {}
        public virtual bool IsExistModule(string moduleName) { return true; }
        public virtual void ShowYXDebugDialog() {}
        public virtual void SetLoginId(string accountId) {}
        public virtual void GetServerTime() {}
        public virtual void GetMailConfig(string userId) {}
        public virtual void GetBlackConfig(string userId) {}
        public virtual void SetAuthForceClose(bool isForce) {}
        public virtual int GetAuthState() { return 0; }
        public virtual void AuthCertify(string name, string cardId) { }
        public virtual void GameHolidays() { }
        public virtual void SetServeTimeUrl(string url) {}
        public virtual void PullLaunchAppList(string url) {}
        public virtual void OpenWebGLGame(string url) {}
        public virtual void ReportAbTestAction(string action) {}
        public virtual bool IdentityCardVerification(string cardId) { return false; }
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
        public virtual void GetLoginNoticeConfig() {}
        public virtual void GetGameNoticeConfig() {}
        public virtual void GetAccountLevel() {}
        public virtual void GetAccountInfo() {}
        public virtual string GetHostUrl(string host, string pro) { return ""; }
        public virtual void SetDebug(bool isDebug) { }
        public virtual bool IsPatch() { return false; }
        public virtual void Log(string tag, string msg) { }
        public virtual void PushSubscribe(string pushId, string pushMsg, string pushPolicy) { }
        public virtual void PushCancel(string pushId) { }
        public virtual void OpenRealNameAuth() {}
        public virtual void OhayooGetAbConfig(string key) {}
        public virtual void OhayooSetInitCallback() {}
        public virtual void OhayooSetLoginCallback() {}
        public virtual void ShowBlackDialog() {}
        public virtual void ShowCdKeyDialog(string cdKey) {}
        public virtual void ShowTipDialog(string title, string tipContent) {}
    } 
}
