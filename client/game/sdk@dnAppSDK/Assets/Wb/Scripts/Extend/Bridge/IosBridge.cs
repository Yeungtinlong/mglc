using System.Runtime.InteropServices;

namespace Wb
{
    internal class IosBridge
    {
#if UNITY_IOS
        //打开广告
        [DllImport("__Internal")]
        public static extern void OpenAd(string adName);

        //打开广告
        [DllImport("__Internal")]
        public static extern void OpenYsAd(string adName, int width, int height, int x, int y);

        //关闭广告
        [DllImport("__Internal")]
        public static extern void CloseAd(string adName);

        //检查广告是否准备好
        [DllImport("__Internal")]
        public static extern bool IsAdReady(string adName);

        //手机振动
        [DllImport("__Internal")]
        public static extern void ShockPhone();

        [DllImport("__Internal")]
        public static extern void ShockPhoneTime(long mills);

        //统计自定义事件
        [DllImport("__Internal")]
        public static extern void TJCustomEvent(string eventId);

        //统计自定义事件
        [DllImport("__Internal")]
        public static extern void TJCustomEvent2(string eventId, string label);

        //统计自定义事件,多属性
        [DllImport("__Internal")]
        public static extern void TJCustomEvent3(string eventId, string attributesStr);

        //支付
        [DllImport("__Internal")]
        public static extern void OrderPay(int payId);

        //支付
        [DllImport("__Internal")]
        public static extern void OrderPay2(int payId, string userData);

        //支付
        [DllImport("__Internal")]
        public static extern void OrderPay3(int payId, int price, string userData);


        //支付
        [DllImport("__Internal")]
        public static extern void OrderPay2(string payId, string userData);

        //支付
        [DllImport("__Internal")]
        public static extern void OrderPay3(string payId, int price, string userData);
        //使用兑换码
        [DllImport("__Internal")]
        public static extern void UseCDKey(string dhm);

        //获取礼包控制参数
        [DllImport("__Internal")]
        public static extern int GetGiftCtrlFlagUse(int giftId);

        //打开活动页面
        [DllImport("__Internal")]
        public static extern void OpenActivityPage();

        //打开公告
        [DllImport("__Internal")]
        public static extern void OpenActivityNotice();

        //打开排行榜
        [DllImport("__Internal")]
        public static extern void OpenRank();

        //打开用户协议
        [DllImport("__Internal")]
        public static extern void OpenUserAgreement();

        [DllImport("__Internal")]
        public static extern void OpenUserAgreementByWeb();

        [DllImport("__Internal")]
        public static extern void OpenUserAgreementNoCompany();

        //广告数据后台统计
        [DllImport("__Internal")]
        public static extern void SetGameName(string name);

        [DllImport("__Internal")]
        public static extern string GetAppName();

        [DllImport("__Internal")]
        public static extern string GetChannel();

        [DllImport("__Internal")]
        public static extern string GetPrjid();

        [DllImport("__Internal")]
        public static extern string GetAppid();

        [DllImport("__Internal")]
        public static extern string GetLsn();

        [DllImport("__Internal")]
        public static extern string GetCLsn();

        [DllImport("__Internal")]
        public static extern string GetUuid();

        [DllImport("__Internal")]
        public static extern string GetImsi();

        [DllImport("__Internal")]
        public static extern string GetImei();

        [DllImport("__Internal")]
        public static extern string GetAppkey();

        [DllImport("__Internal")]
        public static extern int GetNetState();

        [DllImport("__Internal")]
        public static extern string GetPackageName();

        [DllImport("__Internal")]
        public static extern string GetVerName();

        [DllImport("__Internal")]
        public static extern bool GetAuditSwitch();

        [DllImport("__Internal")]
        public static extern bool CDKeyIsSupport();

        [DllImport("__Internal")]
        public static extern bool SumbitRankData(string userId,int level, int score, int usedCoins, int leftCoins);

        [DllImport("__Internal")]
        public static extern string GetCustomSwitch(string key);
        
        [DllImport("__Internal")]
        public static extern void OpenUrl(string url);

        [DllImport("__Internal")]
        public static extern void OpenInnerUrl(string url);

        [DllImport("__Internal")]
        public static extern void OpenDialogWeb(string url, string title);

        [DllImport("__Internal")]
        public static extern void OpenActivityWeb(string url, string title);

        [DllImport("__Internal")]
        public static extern void NotifyNotification(int id, string body, long fireDate, int unitInterval, string userinfoStr);

        [DllImport("__Internal")]
        public static extern void CancleNotification(int id);

        [DllImport("__Internal")]
        public static extern void CancleNotificationAll();

        [DllImport("__Internal")]
        public static extern void TJEventValue(string eventId, string attributesStr, int duration);

        [DllImport("__Internal")]
        public static extern void TJPay(double money, double coin, int source);

        [DllImport("__Internal")]
        public static extern void TJPayAndBuy(double money, string item, int number, double price, int source);

        [DllImport("__Internal")]
        public static extern void onPageStart(string sid);

        [DllImport("__Internal")]
        public static extern void onPageEnd(string sid);

        [DllImport("__Internal")]
        public static extern int GetButtonType(int id);

        [DllImport("__Internal")]
        public static extern int GetMarketType();

        [DllImport("__Internal")]
        public static extern bool IsBillingPointExist(string bp);

        [DllImport("__Internal")]
        public static extern void OpenAppraise();

        [DllImport("__Internal")]
        public static extern void OpenMarket(string packageName);

        [DllImport("__Internal")]
        public static extern void OrderPayWithType(int payId, int price, int payType, string userData);

        [DllImport("__Internal")]
        public static extern void OrderPayWithType(string payId, int price, int payType, string userData);

        [DllImport("__Internal")]
        public static extern bool IsAdBeOpenInLevel(string adName, int level);

        [DllImport("__Internal")]
        public static extern string GetAdPositionParam(string adName, string param);

        [DllImport("__Internal")]
        public static extern bool IsAdTypeExist(string adName);

        [DllImport("__Internal")]
        public static extern int GetVideoLimitOpenNum();

        [DllImport("__Internal")]
        public static extern bool Fastmark();

        [DllImport("__Internal")]
        public static extern void JumpComment();

        [DllImport("__Internal")]
        public static extern int GetDefaultPayType();

        [DllImport("__Internal")]
        public static extern void StartLevel(string level);

        [DllImport("__Internal")]
        public static extern void FinishLevel(string level, string score);

        [DllImport("__Internal")]
        public static extern void FailLevel(string level, string score);

        [DllImport("__Internal")]
        public static extern void OpenPrivacyPolicy();

        [DllImport("__Internal")]
        public static extern void Login(int type);

        [DllImport("__Internal")]
        public static extern void GetUserInfo(int type);

        [DllImport("__Internal")]
        public static extern void Share(string attributesStr);

//     [DllImport("__Internal")]
//     public static extern void setDomainType(DomainType type);

//     [DllImport("__Internal")]
//     public static extern void getCashConfig();

//     [DllImport("__Internal")]
//     public static extern void reportBalance(int redBalance, int videoNumbs);
        
//     [DllImport("__Internal")]
//     public static extern void cashMoney(int type, string openid, string accessToken, float amount, int withdrawType);

        [DllImport("__Internal")]
        public static extern void InitGameConfig(int version);

        [DllImport("__Internal")]
        public static extern string GetConfigValue(string key);

        [DllImport("__Internal")]
        public static extern void GetIntegralData();

        [DllImport("__Internal")]
        public static extern void ReportIntegral(string json);

        [DllImport("__Internal")]
        public static extern void OpenIntegralActivity();

        [DllImport("__Internal")]
        public static extern void wordFilterUpdate();

        [DllImport("__Internal")]
        public static extern string wordFilter(string sentence);

        [DllImport("__Internal")]
        public static extern void getOrderData(string outOrderId);

        [DllImport("__Internal")]
        public static extern void getProductData();

        [DllImport("__Internal")]
        public static extern void getLostOrderData();

        [DllImport("__Internal")]
        public static extern void updateOrderState(string orderList);

        [DllImport("__Internal")]
        public static extern void openNewIntegralActivity(string actJson);

        [DllImport("__Internal")]
        public static extern void ApplicationExit();

        public static void SetKeyEnable()
        {
        //  throw new System.NotImplementedException();
        }

        public static void OnIconClicked(int id)
        {
        //  throw new System.NotImplementedException();
        }

        public static string GetIconURL(int id)
        {
        //  throw new System.NotImplementedException();
        return "";
        }
        public static string GetGameList()
        {
        //  throw new System.NotImplementedException();
        return "";
        }
        public static int GetIconCount()
        {
        //  throw new System.NotImplementedException();
        return 0;
        }

        [DllImport("__Internal")]
        public static extern void ShowToast(string str);
        
        [DllImport("__Internal")]
        public static extern void NetCashLogin();
        
        [DllImport("__Internal")]
        public static extern void NetCashGetUserInfo(string userId, string apiToken);
        
        [DllImport("__Internal")]
        public static extern void NetCashEnterWallet();
        
        [DllImport("__Internal")]
        public static extern void NetCashBindWX(string openId, string accessToken, string nickName, string head);
        
        [DllImport("__Internal")]
        public static extern void NetCashQuickAward(int ecpm, string scene, int isVideo);
        
        [DllImport("__Internal")]
        public static extern void NetCashWithdraw(int drawType, float amount);

        [DllImport("__Internal")]
        public static extern void NetCashLimitWithdraw(int drawType, float amount);
        
        [DllImport("__Internal")]
        public static extern void NetCashWXLogin(string openId, string accessToken, string nickName, string head);
        
        [DllImport("__Internal")]
        public static extern void NetCashGetPigglyInfo();
        
        [DllImport("__Internal")]
        public static extern void NetCashGetPiggly();
        
        [DllImport("__Internal")]
        public static extern void NetCashRecordRequire(string requireType);
        
        [DllImport("__Internal")]
        public static extern void NetCashWithDrawConfig();
        
        [DllImport("__Internal")]
        public static extern void NetCashRequireWithDraw(string drawId, string userType, float amount);

        [DllImport("__Internal")]
        public static extern void NetCashNewWithDraw(string drawId, string userType, float amount);
        
        [DllImport("__Internal")]
        public static extern void GetChatList();
        
        [DllImport("__Internal")]
        public static extern void GetWeChatInfo(int numWx);
        
        [DllImport("__Internal")]
        public static extern void GetHbGroupMsg(int queueNum, string sessionId);
        
        [DllImport("__Internal")]
        public static extern void GetUserSysInfo(string userId);
        
        [DllImport("__Internal")]
        public static extern void InviteShare();
        
        [DllImport("__Internal")]
        public static extern void InviteVisit();
        
        [DllImport("__Internal")]
        public static extern void InviteLogin();
        
        [DllImport("__Internal")]
        public static extern void GetInviteInfo();
        
        [DllImport("__Internal")]
        public static extern void GetInviteDevoteList(int page, int offset);
        
        [DllImport("__Internal")]
        public static extern void GetInviteDrawList(int page, int offset);
        
        [DllImport("__Internal")]
        public static extern void InviteADReport(int ecpm);
        
        [DllImport("__Internal")]
        public static extern void InviteBindWX(string openId, string accessToken, string nickName, string head);
        
        [DllImport("__Internal")]
        public static extern void InviteWithDraw(int drawType, float amount);

        [DllImport("__Internal")]
        public static extern void InviteGetRankInfo();

        [DllImport("__Internal")]
        public static extern void InvitePassReport(int level);
        
        [DllImport("__Internal")]
        public static extern void PvpLogin(string openId, string nickName, string head);
        
        [DllImport("__Internal")]
        public static extern void PvpGameStart(string matchId);
        
        [DllImport("__Internal")]
        public static extern void PvpReceiveAward(string transId);
        
        [DllImport("__Internal")]
        public static extern void PvpWithDraw(string awardId);
        
        [DllImport("__Internal")]
        public static extern void PvpAdReport(int ecpm);
        
        [DllImport("__Internal")]
        public static extern void PvpWithDrawList(int page, int offset);
        
        [DllImport("__Internal")]
        public static extern void PvpBindWX(string openid, string nickName, string head);
        
        [DllImport("__Internal")]
        public static extern void PvpTicketReport(int ticketNum, int type);

        [DllImport("__Internal")]
        public static extern void TJChargeResult(string tradeId);
            
        [DllImport("__Internal")]
        public static extern void OrderPay4(int payId, int price, string giftId, string giftType, int giftNum, string levelId, string tokenType, string userdata, string payPush);

        [DllImport("__Internal")]
        public static extern void OrderPay5(int payId, int price, string giftId, string giftType, int giftNum, string levelId, string tokenType, string userdata, string payPush, string productId);

        [DllImport("__Internal")]
        public static extern void OrderPay4(string payId, int price, string giftId, string giftType, int giftNum, string levelId, string tokenType, string userdata, string payPush);

        [DllImport("__Internal")]
        public static extern void OrderPay5(string payId, int price, string giftId, string giftType, int giftNum, string levelId, string tokenType, string userdata, string payPush, string productId);
        [DllImport("__Internal")]
        public static extern void OrderPayJson(string json);
        [DllImport("__Internal")]
        public static extern string GetLostTradeIdList();

        [DllImport("__Internal")]
        public static extern void ClearTradeIdList(string tradeId);

        [DllImport("__Internal")]
        public static extern void CloseAutoAlertUserAuth();

        [DllImport("__Internal")]
        public static extern void RealNameAuthStart();

        [DllImport("__Internal")]
        public static extern void OpenWxCustomer();

        [DllImport("__Internal")]
        public static extern void OpenAutoPos(string adName);

        [DllImport("__Internal")]
        public static extern void CloseAutoPos(string adName);

        [DllImport("__Internal")]
        public static extern void SetLoginId(string accountId); 

        //打开反馈界面
        [DllImport("__Internal")]
        public static extern void OpenFeedback(string loginId, string title);

        [DllImport("__Internal")]
        public static extern void SetGameSystemUrl(string url);
        
        [DllImport("__Internal")]
        public static extern void SetGameSystemUrl2(string url, string version);

        [DllImport("__Internal")]
        public static extern void GameSystemLogin(string pwd, string email, string userName, int lv, int level, int gold, int accountType, string itemList, string wxId, string wxName, string wxHead); 

        [DllImport("__Internal")]
        public static extern void GameSystemQuery(string loginId, string pwd, string email, string userName, int lv, int level, int gold, int accountType, string itemList, string wxId, string wxName, string wxHead);
        
        [DllImport("__Internal")]
        public static extern void GameSystemReport(string loginId, int lv, int level, int gold, string itemList);  
        
        [DllImport("__Internal")]
        public static extern void GameSystemBind(string loginId, string accountId, string verifyCode, string accountHead, string accountName, int accountType); 
        
        [DllImport("__Internal")]
        public static extern string GetLostTradeInfoList();

        [DllImport("__Internal")]
        public static extern void ClearTradeInfoList(string tradeId);

        [DllImport("__Internal")]
        public static extern void SetAuthForceClose(bool isForce);

        [DllImport("__Internal")]
        public static extern int GetAuthState();

        [DllImport("__Internal")]
        public static extern void AuthCertify(string name, string cardId);

        [DllImport("__Internal")]
        public static extern void GameHolidays();
        
        [DllImport("__Internal")]
        public static extern void OpenClientCenter(string title, string loginId, bool isShowQA);

        [DllImport("__Internal")]
        public static extern string GetUnshippedOrderList();
        
        [DllImport("__Internal")]
        public static extern string ConsumePayOrder(string orderId);

        [DllImport("__Internal")]
        public static extern void SetConsumeOrderSwitch(bool isAuto);

        [DllImport("__Internal")]
        public static extern void OpenQuestionnaire(string url);

        [DllImport("__Internal")]
        public static extern void ReplenishmentPayOrder();
		
	    [DllImport("__Internal")]
        public static extern void GetUnshippedOrderListInThread();

        [DllImport("__Internal")]
        public static extern void SetTjParameter(string json);

        [DllImport("__Internal")]
        public static extern void SetCommonParameter(string json);

        [DllImport("__Internal")]
        public static extern string GetLaunchOption();
        
        [DllImport("__Internal")]
        public static extern void ReportAbTestAction(string action);

        [DllImport("__Internal")]
        public static extern void OpenWebGLGame(string url); 

        [DllImport("__Internal")]
        public static extern void PullLaunchAppList(string url); 
        
        [DllImport("__Internal")]
        public static extern void GetBlackConfig(string userId);
        
        [DllImport("__Internal")]
        public static extern void GetMailConfig(string userId);
        
        [DllImport("__Internal")]
        public static extern void wb_universal_bridge_method(string className, string funcName, string arg);
        
        [DllImport("__Internal")]
        public static extern string GetHostUrl(string host, string pro);
        
        [DllImport("__Internal")]
        public static extern void SetTjArtifact(string json);

        [DllImport("__Internal")]
        public static extern void GetGameNoticeConfig();

        [DllImport("__Internal")]
        public static extern void SetDebug(bool isDebug);

        [DllImport("__Internal")]
        public static extern void SetIsShowLog(bool isDebug);

        [DllImport("__Internal")]
        public static extern string GetConfigVigameValue(string key);

        // [DllImport("__Internal")]
        // public static extern void OhayooGetAbConfig(string key);
        
        // [DllImport("__Internal")]
        // public static extern void OhayooSetInitCallback();

        // [DllImport("__Internal")]
        // public static extern string GetAssetsFileData(string fileName);
#endif
    }
}
