using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using UnityEngine;

namespace Wb
{
    internal class MiniGameBridge
    {
#if UNITY_WEBGL
	    /// <summary>
	    /// 调用js方法
	    /// </summary>
	    /// <param name="funcName"></param>
	    /// <param name="arg1"></param>
	    /// <param name="arg2"></param>
	    /// <param name="arg3"></param>
	    [DllImport("__Internal")]
        public static extern void DnCallFunc(string funcName, string arg1 = null, string arg2 = null, string arg3 = null);

	    /// <summary>
	    /// 调用js方法
	    /// </summary>
	    /// <param name="funcName"></param>
	    /// <param name="arg1"></param>
	    /// <param name="arg2"></param>
	    /// <param name="arg3"></param>
	    [DllImport("__Internal")]
        public static extern string DnCallFuncReturn(string funcName, string arg1 = null, string arg2 = null, string arg3 = null);

        [DllImport("__Internal")]
        public static extern void TJCustomEvent(string key, string val);

        [DllImport("__Internal")]
        public static extern void TjSendShowEvent(string eventId, string val);

        [DllImport("__Internal")]
        public static extern void TjSendClickEvent(string eventId, string val);

        [DllImport("__Internal")]
        public static extern void TjSendVideoShowEvent(string val);

        [DllImport("__Internal")]
        public static extern void TjSendLevelEvent(string eventId, string val);

        [DllImport("__Internal")]
        public static extern void TjSendAccountEvent(string eventId, string val);

        [DllImport("__Internal")]
        public static extern void TjSendShareEvent(string eventId, string val);

        [DllImport("__Internal")]
        public static extern void TjSendTrackingEvent(string eventId, string val);
        [DllImport("__Internal")]
        public static extern void ReportUserData(string openId, string json);

        [DllImport("__Internal")]
        public static extern void GetReportUserData(string openId);

        [DllImport("__Internal")]
        public static extern void UpdateWxInfoUserData(string openId, string wxHead, string nickName, string dataType);

        [DllImport("__Internal")]
        public static extern void ShareConfigUserData(string openId);

        [DllImport("__Internal")]
        public static extern void ReceiveAwardUserData(string openId, string posId);

        [DllImport("__Internal")]
        public static extern void UpScoreUserData(string openId, string score);
        
        [DllImport("__Internal")]
        public static extern void RankListUserData(string openId, string pageNum);
        
        [DllImport("__Internal")]
        public static extern void GetTradeOrderId(string userId, string custom, string payId, string payPrice, string payDesc);
        
        [DllImport("__Internal")]
        public static extern void ConsumeOrder(string orderId);

        [DllImport("__Internal")]
        public static extern void QueryOrder(string orderId);

        [DllImport("__Internal")]
        public static extern void OpenAd(string adName);
        
        [DllImport("__Internal")]
        public static extern bool IsAdReady(string adName);

        [DllImport("__Internal")]
        public static extern void CloseAd(string adName);

        [DllImport("__Internal")]
        public static extern bool IsAdBeOpenInLevel(string adName, int level);
		
        [DllImport("__Internal")]
        public static extern void TjPayPurchase(string orderId, int payId, int price, string giftId, string giftType, string levelId, string tokenType, string userdata, string payPush);
        
        [DllImport("__Internal")]
        public static extern void TjPayPurchaseJson(string json);
        [DllImport("__Internal")]
        public static extern void TjPayCharge(string orderId, int payStatus, int isReplenish);
		
        [DllImport("__Internal")]
        public static extern void TjPayOnAccount(string orderId);
		
		[DllImport("__Internal")]
        public static extern void MiniGameInit(string appid, string appKey, string offerId, string cloudEnv, int payRate, string gravityEngineToken);

        [DllImport("__Internal")]
        public static extern void SetUserDataUrl(string url, int ver);

        [DllImport("__Internal")]
        public static extern void SetSubscribe(string templateId, string noticeTime);

        [DllImport("__Internal")]
        public static extern string GetOpenCode();

        [DllImport("__Internal")]
        public static extern void ShareAppMessage(string shareName, string userData);

        [DllImport("__Internal")]
        public static extern void ShareAppMessageQQ(string shareName, string userData, string shareType);

        [DllImport("__Internal")]
        public static extern void OnShareAppMessage(string shareName, string userData);

        [DllImport("__Internal")]
        public static extern void SetGameSystemUrl(string url, string version);

        [DllImport("__Internal")]
        public static extern void GameSystemLogin(int lv, int level, int gold, string itemList, string openId, string wxName, string wxHead, bool force);

        [DllImport("__Internal")]
        public static extern void GameSystemExchangeData(string loginId, int lv, int level, int gold, string itemList, string openId, string wxName, string wxHead);
        [DllImport("__Internal")]
        public static extern void GameSystemQuery(string loginId, string itemList);

        [DllImport("__Internal")]
        public static extern void GameSystemReport(string loginId, int lv, int level, int gold, string itemList);

        [DllImport("__Internal")]
        public static extern void GameSystemInviteShare(string loginId);

        [DllImport("__Internal")]
        public static extern void GameSystemInviteAward(string loginId, string posId);

        [DllImport("__Internal")]
        public static extern void GameSystemGiftPanel(string loginId);

        [DllImport("__Internal")]
        public static extern void GameSystemGiftShare(string loginId);

        [DllImport("__Internal")]
        public static extern void GameSystemGiftEnter(string loginId);

        [DllImport("__Internal")]
        public static extern void GameSystemGiftAward(string loginId, string awardType, string giftId, string shareGiftInfo);

        [DllImport("__Internal")]
		public static extern void GameSystemShareAppMessage(string info);
		
		[DllImport("__Internal")]
		public static extern void GameSystemUpdateWxInfo(string loginId, string wxName, string wxHead);
		
		[DllImport("__Internal")]
		public static extern void GameSystemGetRankConfig(string loginId);
		
		[DllImport("__Internal")]
		public static extern void GameSystemUpdateRankScore(string loginId, string rankId, int score);
		
		[DllImport("__Internal")]
		public static extern void GameSystemGetRankList(string loginId, string rankId, int pageNum);
        
        [DllImport("__Internal")]
        public static extern void GetLostOrder();

        [DllImport("__Internal")]
        public static extern void NavigateToMiniProgram(string eventId, string placement, string pushAppID, string openPath, string extraData, string envVersion, string shortLink);
        
        [DllImport("__Internal")]
        public static extern void GetMiniPushConfig();

        [DllImport("__Internal")]
        public static extern string GetLostTradeInfoList();

        [DllImport("__Internal")]
        public static extern void ClearTradeInfoList(string orderId);

        [DllImport("__Internal")]
        public static extern void OrderPay(int payId, int price, string payDesc, string giftId, string giftType, string levelId, string tokenType, string userData, string payPush, string userId, string custom);

        [DllImport("__Internal")]
        public static extern void OrderPayJson(string json);

        [DllImport("__Internal")]
        public static extern void MiniPay(int ver, string json);

        [DllImport("__Internal")]
        public static extern void CreateGameClubButton(string param);

        [DllImport("__Internal")]
        public static extern void DestroyGameClubButton();

        [DllImport("__Internal")]
        public static extern void HideGameClubButton();

        [DllImport("__Internal")]
        public static extern void ShowGameClubButton();

        [DllImport("__Internal")]
        public static extern void OffTapGameClubButton();

        [DllImport("__Internal")]
        public static extern void CreateFeedbackButton(string param);

        [DllImport("__Internal")]
        public static extern void DestroyFeedbackButton();

        [DllImport("__Internal")]
        public static extern void HideFeedbackButton();

        [DllImport("__Internal")]
        public static extern void ShowFeedbackButton();

        [DllImport("__Internal")]
        public static extern void OffTapFeedbackButton();

        [DllImport("__Internal")]
        public static extern void MsgSecCheck(string content, string scene, string openid, string title, string nickname, string signature);

        [DllImport("__Internal")]
        public static extern void OpenPrivacy(string company, string title, string color, string show);
        
        [DllImport("__Internal")]
        public static extern void ShowLoginTip();

        [DllImport("__Internal")]
        public static extern void SetLoginId(string loginId);

        [DllImport("__Internal")]
        public static extern void SetConsumeOrderSwitch(bool isAutoConsumer);
        
        [DllImport("__Internal")]
        public static extern void GetUserInfo();
        
        [DllImport("__Internal")]
        public static extern void OpenClientCenter(string title, string loginId, bool isShowQA, string pushAppID, string envVersion);
        
        [DllImport("__Internal")]
        public static extern int GetConsumeOrderSwitch();

        [DllImport("__Internal")]
        public static extern void ReplenishmentPayOrder();
        
        [DllImport("__Internal")]
        public static extern void GetLocationInfo();
        
        [DllImport("__Internal")]
        public static extern void SetTjParameter(string json);
        
        [DllImport("__Internal")]
        public static extern void GameSystemLockLogin(string loginId);

        [DllImport("__Internal")]
        public static extern void GameSystemGetServerTime();
        
        [DllImport("__Internal")]
        public static extern void ReportSubscribe(string url, string templateId);

        [DllImport("__Internal")]
        public static extern void ChooseMedia();

        [DllImport("__Internal")]
        public static extern void UpLoadFile(string path);

        [DllImport("__Internal")]
        public static extern void AddQuery(string query);

        [DllImport("__Internal")]
        public static extern void GetWxGiftInfo();

        [DllImport("__Internal")]
        public static extern bool IsSupportExit();

        [DllImport("__Internal")]
        public static extern bool IsSupportRestart();

        [DllImport("__Internal")]
        public static extern void RestartMiniProgram();

        [DllImport("__Internal")]
        public static extern void ExitMiniProgram();

        [DllImport("__Internal")]
        public static extern void GetLoginNoticeConfig();
        
        [DllImport("__Internal")]
        public static extern void GetGameNoticeConfig();

        [DllImport("__Internal")]
        public static extern string GetDataCDN();

        [DllImport("__Internal")]
        public static extern string GetItem(string key, string value);
        
        [DllImport("__Internal")]
        public static extern void GetPrivacySetting();
        
        [DllImport("__Internal")]
        public static extern void RequirePrivacyAuthorize();
        
        [DllImport("__Internal")]
        public static extern void OpenPrivacyContract();
        
        [DllImport("__Internal")]
        public static extern void OnNeedPrivacyAuthorization();
        
        [DllImport("__Internal")]
        public static extern void AgreePrivacy();
        
        [DllImport("__Internal")]
        public static extern void DisagreePrivacy();
        
        [DllImport("__Internal")]
        public static extern void CreateUserInfoButton(string param);

        [DllImport("__Internal")]
        public static extern void DestroyUserInfoButton();

        [DllImport("__Internal")]
        public static extern void HideUserInfoButton();

        [DllImport("__Internal")]
        public static extern void ShowUserInfoButton();

        [DllImport("__Internal")]
        public static extern void OffTapUserInfoButton();

        [DllImport("__Internal")]
        public static extern void GetGameClubData();
#endif
    }
}

