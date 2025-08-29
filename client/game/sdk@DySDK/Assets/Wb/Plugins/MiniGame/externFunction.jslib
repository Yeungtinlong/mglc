mergeInto(LibraryManager.library, {
    DnCallFunc:function (funcName, arg1, arg2, arg3) {
        dnsdk.callFunc(Pointer_stringify(funcName), Pointer_stringify(arg1), Pointer_stringify(arg2), Pointer_stringify(arg3));
    },
    DnCallFuncReturn:function (funcName, arg1, arg2, arg3) {
        var returnStr = dnsdk.callFunc(Pointer_stringify(funcName), Pointer_stringify(arg1), Pointer_stringify(arg2), Pointer_stringify(arg3));
        var bufferSize = lengthBytesUTF8(returnStr) + 1;
        var buffer = _malloc(bufferSize);
        stringToUTF8(returnStr, buffer, bufferSize);
        return buffer;
    },
    TJCustomEvent:function (key, val) {
        if(typeof dnsdk.tjSendCustomEvent == "function") {
            dnsdk.tjSendCustomEvent(Pointer_stringify(key), Pointer_stringify(val));
        } else {
            dnsdk.tj.reportData("custom", Pointer_stringify(key), Pointer_stringify(val));
        }
    },
    TjSendShowEvent:function (eventId, val) {
        dnsdk.tjSendShowEvent(Pointer_stringify(eventId), Pointer_stringify(val));
    },
    TjSendClickEvent:function (eventId, val) {
        dnsdk.tjSendClickEvent(Pointer_stringify(eventId), Pointer_stringify(val));
    },
    TjSendVideoShowEvent:function (val) {
        dnsdk.tjSendVideoShowEvent(Pointer_stringify(val));
    },
    TjSendLevelEvent:function (eventId, val) {
        dnsdk.tjSendLevelEvent(Pointer_stringify(eventId), Pointer_stringify(val));
    },
    TjSendAccountEvent:function (eventId, val) {
        dnsdk.tjSendAccountEvent(Pointer_stringify(eventId), Pointer_stringify(val));
    },
    TjSendShareEvent:function (eventId, val) {
        dnsdk.tjSendShareEvent(Pointer_stringify(eventId), Pointer_stringify(val));
    },
    TjSendTrackingEvent:function (eventId, val) {
        dnsdk.tjSendTrackingEvent(Pointer_stringify(eventId), Pointer_stringify(val));
    },
    ReportUserData:function (openId, json) {
        dnsdk.core.reportUserData(Pointer_stringify(openId), Pointer_stringify(json));
    },
    GetReportUserData:function (openId) {
        dnsdk.core.getUserData(Pointer_stringify(openId));
    },
    UpdateWxInfoUserData:function(openId, wxHead, nickName, dataType) {
        dnsdk.core.updateWxInfoUserData(Pointer_stringify(openId), Pointer_stringify(wxHead), Pointer_stringify(nickName), Pointer_stringify(dataType));
    },
    ShareConfigUserData:function(openId) {
        dnsdk.core.shareConfigUserData(Pointer_stringify(openId));
    },
    ReceiveAwardUserData:function(openId, posId) {
        dnsdk.core.receiveAwardUserData(Pointer_stringify(openId), Pointer_stringify(posId));
    },
    UpScoreUserData:function(openId, score) {
        dnsdk.core.upScore(Pointer_stringify(openId), Pointer_stringify(score));
    },
    RankListUserData:function(openId, pageNum) {
        dnsdk.core.rankList(Pointer_stringify(openId), Pointer_stringify(pageNum));
    },
    GetTradeOrderId:function (userId, custom, payId, payPrice, payDesc) {
        dnsdk.pay.getTradeOrder(Pointer_stringify(userId), Pointer_stringify(custom), Pointer_stringify(payId), Pointer_stringify(payPrice), Pointer_stringify(payDesc));
    },
    ConsumeOrder:function (orderId) {
        dnsdk.pay.consumeOrder(Pointer_stringify(orderId), true);
    },
    QueryOrder:function (orderId) {
        dnsdk.pay.queryOrder(Pointer_stringify(orderId));
    },
    OpenAd:function (adName) {
        dnsdk.adManager.openAd(Pointer_stringify(adName));
    },
    IsAdReady:function (adName) {
        return dnsdk.adManager.isAdReady(Pointer_stringify(adName));
    },
    CloseAd:function (adName) {
        return dnsdk.adManager.closeAd(Pointer_stringify(adName));
    },
    IsAdBeOpenInLevel:function (adName, level) {
        return dnsdk.adManager.isAdBeOpenInLevel(Pointer_stringify(adName), level);
    },
    TjPayPurchase:function (orderId, payId, giftPrice, giftId, giftType, levelId, tokenType, userData, payPush) {
        dnsdk.pay.payPurchase(Pointer_stringify(orderId), payId, giftPrice, Pointer_stringify(giftId), Pointer_stringify(giftType), Pointer_stringify(levelId), Pointer_stringify(tokenType), Pointer_stringify(userData), Pointer_stringify(payPush));
    },
    TjPayCharge:function (orderId, payStatus, isReplenish) {
        dnsdk.pay.payCharge(Pointer_stringify(orderId), payStatus, isReplenish);
    },
    TjPayOnAccount:function (orderId) {
        dnsdk.pay.payOnAccount(Pointer_stringify(orderId));
    },
    MiniGameInit:function (appid, appKey, offerId, cloudEnv, payRate, gravityEngineToken) {
        dnsdk.init(Pointer_stringify(appid), Pointer_stringify(appKey), Pointer_stringify(offerId), Pointer_stringify(cloudEnv), payRate, Pointer_stringify(gravityEngineToken));
        dnsdk.data.setItem("wbVersion", "2.1.2");
    },
    SetUserDataUrl:function (url, ver) {
        dnsdk.core.setUserDataUrl(Pointer_stringify(url), ver);
    },
    SetSubscribe:function (templateId, noticeTime) {
        dnsdk.setSubscribe(Pointer_stringify(templateId), Pointer_stringify(noticeTime));
    },
    GetOpenCode:function () {
        var returnStr = dnsdk.core.getOpenCode();
        var bufferSize = lengthBytesUTF8(returnStr) + 1;
        var buffer = _malloc(bufferSize);
        stringToUTF8(returnStr, buffer, bufferSize);
        return buffer;
    },
    ShareAppMessage:function (shareName, userData) {
        dnsdk.core.shareAppMessage(Pointer_stringify(shareName), Pointer_stringify(userData));
    },
    ShareAppMessageQQ:function (shareName, userData, shareType) {
        dnsdk.core.shareAppMessage(Pointer_stringify(shareName), Pointer_stringify(userData), Pointer_stringify(shareType));
    },
    OnShareAppMessage:function (shareName, userData) {
        dnsdk.core.onShareAppMessage(Pointer_stringify(shareName), Pointer_stringify(userData));
    },
    SetGameSystemUrl:function (url, version) {
        if(typeof dnsdk.pt.setGameSystemUrl == "function") {
            dnsdk.pt.setGameSystemUrl(Pointer_stringify(url), Pointer_stringify(version));
        } else {
            dnsdk.core.setGameSystemUrl(Pointer_stringify(url), Pointer_stringify(version));
        }
    },
    GameSystemLogin:function (lv, level, gold, itemList, openId, wxName, wxHead, force) {
        if(typeof dnsdk.pt.gameSystemLogin == "function") {
            dnsdk.pt.gameSystemLogin(lv, level, gold, Pointer_stringify(itemList), Pointer_stringify(openId), Pointer_stringify(wxName), Pointer_stringify(wxHead), force);
        } else {
            dnsdk.core.gameSystemLogin(lv, level, gold, Pointer_stringify(itemList), Pointer_stringify(openId), Pointer_stringify(wxName), Pointer_stringify(wxHead), force);
        }
    },
    GameSystemExchangeData:function (loginId, lv, level, gold, itemList, openId, wxName, wxHead) {
        if(typeof dnsdk.pt.gameSystemExchangeData == "function") {
            dnsdk.pt.gameSystemExchangeData(Pointer_stringify(loginId), lv, level, gold, Pointer_stringify(itemList), Pointer_stringify(openId), Pointer_stringify(wxName), Pointer_stringify(wxHead));
        } else {
            dnsdk.core.gameSystemExchangeData(Pointer_stringify(loginId), lv, level, gold, Pointer_stringify(itemList), Pointer_stringify(openId), Pointer_stringify(wxName), Pointer_stringify(wxHead));
        }
    },
    GameSystemQuery:function (loginId, itemList) {
        if(typeof dnsdk.pt.gameSystemQuery == "function") {
            dnsdk.pt.gameSystemQuery(Pointer_stringify(loginId), Pointer_stringify(itemList));
        } else {
            dnsdk.core.gameSystemQuery(Pointer_stringify(loginId), Pointer_stringify(itemList));
        }
    },
    GameSystemReport:function (loginId, lv, level, gold, itemList) {
        if(typeof dnsdk.pt.gameSystemReport == "function") {
            dnsdk.pt.gameSystemReport(Pointer_stringify(loginId), lv, level, gold, Pointer_stringify(itemList));
        } else {
            dnsdk.core.gameSystemReport(Pointer_stringify(loginId), lv, level, gold, Pointer_stringify(itemList));
        }
    },
    GameSystemInviteShare:function (loginId) {
        if(typeof dnsdk.pt.gameSystemInviteShare == "function") {
            dnsdk.pt.gameSystemInviteShare(Pointer_stringify(loginId));
        } else {
            dnsdk.core.gameSystemInviteShare(Pointer_stringify(loginId));
        }
    },
    GameSystemInviteAward:function (loginId, posId) {
        if(typeof dnsdk.pt.gameSystemInviteAward == "function") {
            dnsdk.pt.gameSystemInviteAward(Pointer_stringify(loginId), Pointer_stringify(posId));
        } else {
            dnsdk.core.gameSystemInviteAward(Pointer_stringify(loginId), Pointer_stringify(posId));
        }
    },
    GameSystemGiftPanel:function (loginId) {
        if(typeof dnsdk.pt.gameSystemGiftPanel == "function") {
            dnsdk.pt.gameSystemGiftPanel(Pointer_stringify(loginId));
        } else {
            dnsdk.core.gameSystemGiftPanel(Pointer_stringify(loginId));
        }
    },
    GameSystemGiftShare:function (loginId) {
        if(typeof dnsdk.pt.gameSystemGiftShare == "function") {
            dnsdk.pt.gameSystemGiftShare(Pointer_stringify(loginId));
        } else {
            dnsdk.core.gameSystemGiftShare(Pointer_stringify(loginId));
        }
    },
    GameSystemGiftEnter:function (loginId) {
        if(typeof dnsdk.pt.gameSystemGiftEnter == "function") {
            dnsdk.pt.gameSystemGiftEnter(Pointer_stringify(loginId));
        } else {
            dnsdk.core.gameSystemGiftEnter(Pointer_stringify(loginId));
        }
    },
    GameSystemGiftAward:function (loginId, awardType, giftId, shareGiftInfo) {
        if(typeof dnsdk.pt.gameSystemGiftAward == "function") {
            dnsdk.pt.gameSystemGiftAward(Pointer_stringify(loginId), Pointer_stringify(awardType), Pointer_stringify(giftId), Pointer_stringify(shareGiftInfo));
        } else {
            dnsdk.core.gameSystemGiftAward(Pointer_stringify(loginId), Pointer_stringify(awardType), Pointer_stringify(giftId), Pointer_stringify(shareGiftInfo));
        }
    },
    GameSystemShareAppMessage:function (info) {
        if(typeof dnsdk.pt.gameSystemShareAppMessage == "function") {
            dnsdk.pt.gameSystemShareAppMessage(Pointer_stringify(info));
        } else {
            dnsdk.core.gameSystemShareAppMessage(Pointer_stringify(info));
        }
    },
    GameSystemUpdateWxInfo:function (loginId, wxName, wxHead) {
        var wxId = "";
        if(typeof dnsdk.pt.gameSystemUpdateWxInfo == "function") {
            dnsdk.pt.gameSystemUpdateWxInfo(Pointer_stringify(loginId), wxId, Pointer_stringify(wxName), Pointer_stringify(wxHead));
        } else {
            dnsdk.core.gameSystemUpdateWxInfo(Pointer_stringify(loginId), wxId, Pointer_stringify(wxName), Pointer_stringify(wxHead));
        }
    },
    GameSystemGetRankConfig:function (loginId) {
        if(typeof dnsdk.pt.gameSystemGetRankConfig == "function") {
            dnsdk.pt.gameSystemGetRankConfig(Pointer_stringify(loginId));
        } else {
            dnsdk.core.gameSystemGetRankConfig(Pointer_stringify(loginId));
        }
    },
    GameSystemUpdateRankScore:function (loginId, rankId, score) {
        if(typeof dnsdk.pt.gameSystemUpdateRankScore == "function") {
            dnsdk.pt.gameSystemUpdateRankScore(Pointer_stringify(loginId), Pointer_stringify(rankId), score);
        } else {
            dnsdk.core.gameSystemUpdateRankScore(Pointer_stringify(loginId), Pointer_stringify(rankId), score);
        }
    },
    GameSystemGetRankList:function (loginId, rankId, pageNum) {
        if(typeof dnsdk.pt.gameSystemGetRankList == "function") {
            dnsdk.pt.gameSystemGetRankList(Pointer_stringify(loginId), Pointer_stringify(rankId), pageNum);
        } else {
            dnsdk.core.gameSystemGetRankList(Pointer_stringify(loginId), Pointer_stringify(rankId), pageNum);
        }
    },
    GameSystemLockLogin:function(loginId) {
        if(typeof dnsdk.pt.gameSystemLockLogin == "function") {
            dnsdk.pt.gameSystemLockLogin(Pointer_stringify(loginId));
        } else {
            dnsdk.core.gameSystemLockLogin(Pointer_stringify(loginId));
        }
    },
    GameSystemGetServerTime:function() {
        if(typeof dnsdk.pt.gameSystemGetServerTime == "function") {
            dnsdk.pt.gameSystemGetServerTime();
        } else {
            dnsdk.core.gameSystemGetServerTime();
        }
    },
    GetLostOrder:function (orderId) {
        dnsdk.pay.getLostOrder();
    },
    NavigateToMiniProgram:function (eventId, placement, pushAppID, openPath, extraData, envVersion, shortLink)
    {
        dnsdk.navigateToMiniProgram(Pointer_stringify(eventId), Pointer_stringify(placement), Pointer_stringify(pushAppID), Pointer_stringify(openPath), Pointer_stringify(extraData), Pointer_stringify(envVersion), Pointer_stringify(shortLink));
    },
    GetMiniPushConfig:function ()
    {
        dnsdk.core.getMiniPushConfig();
    },
    GetLostTradeInfoList:function () {
        var returnStr = dnsdk.pay.getLostTradeInfoList();
        var bufferSize = lengthBytesUTF8(returnStr) + 1;
        var buffer = _malloc(bufferSize);
        stringToUTF8(returnStr, buffer, bufferSize);
        return buffer;
    },
    ClearTradeInfoList:function (orderId) {
        dnsdk.pay.clearTradeInfoList(Pointer_stringify(orderId));
    },
    OrderPay:function (payId, price, payDesc, giftId, giftType, levelId, tokenType, userData, payPush, userId, custom) {
        dnsdk.pay.orderPay(payId, price, Pointer_stringify(payDesc), Pointer_stringify(giftId), Pointer_stringify(giftType), Pointer_stringify(levelId), Pointer_stringify(tokenType), Pointer_stringify(userData), Pointer_stringify(payPush), Pointer_stringify(userId), Pointer_stringify(custom));
    },
    OrderPayJson:function (json) {
        dnsdk.pay.orderPayJson(Pointer_stringify(json));
    },
    MiniPay:function (ver, json) {
        dnsdk.pay.miniPay(ver, Pointer_stringify(json));
    },
    CreateGameClubButton:function (params) {
        dnsdk.core.createGameClubButton(Pointer_stringify(params));
    },
    DestroyGameClubButton:function () {
        dnsdk.core.destroyGameClubButton();
    },
    HideGameClubButton:function () {
        dnsdk.core.hideGameClubButton();
    },
    ShowGameClubButton:function () {
        dnsdk.core.showGameClubButton();
    },
    OffTapGameClubButton:function () {
        dnsdk.core.offTapGameClubButton();
    },
    CreateFeedbackButton:function (params) {
        dnsdk.core.createFeedbackButton(Pointer_stringify(params));
    },
    DestroyFeedbackButton:function () {
        dnsdk.core.destroyFeedbackButton();
    },
    HideFeedbackButton:function () {
        dnsdk.core.hideFeedbackButton();
    },
    ShowFeedbackButton:function () {
        dnsdk.core.showFeedbackButton();
    },
    OffTapFeedbackButton:function () {
        dnsdk.core.offTapFeedbackButton();
    },
    MsgSecCheck:function (content, scene, openid, title, nickname, signature) {
        dnsdk.core.msgSecCheck(Pointer_stringify(openid), Pointer_stringify(content), Pointer_stringify(scene), Pointer_stringify(title), Pointer_stringify(nickname), Pointer_stringify(signature));
    },
    OpenPrivacy:function (company, title, color, isShowHeader) {
        dnsdk.pt.openPrivacy(Pointer_stringify(company), Pointer_stringify(title), Pointer_stringify(color), Pointer_stringify(isShowHeader));
    },
    ShowLoginTip:function (company) {
        dnsdk.pt.showLoginTip();
    },
    TjPayPurchaseJson:function (json) {
        dnsdk.pay.payPurchaseJson(Pointer_stringify(json));
    },
    SetLoginId:function(loginId) {
        dnsdk.data.setItem("loginId", Pointer_stringify(loginId));
    },
    SetConsumeOrderSwitch:function(isConsumer) {
        if(isConsumer == false) {
           dnsdk.data.setItem("autoConsumer", 0);
        } else {
            dnsdk.data.setItem("autoConsumer", 1);
        }
    },
    GetUserInfo:function(btnConfig) {
        dnsdk.pt.getUserInfo(Pointer_stringify(btnConfig));
    },
    OpenClientCenter:function(title, loginId, isShowQA, pushAppID, envVersion) {
        dnsdk.core.openClientCenter(Pointer_stringify(title), Pointer_stringify(loginId), isShowQA, Pointer_stringify(pushAppID), Pointer_stringify(envVersion));
    },
    GetConsumeOrderSwitch:function() {
         return dnsdk.data.getItem("autoConsumer", 1);
    },
    ReplenishmentPayOrder:function() {
        dnsdk.pay.checkOrderIds();
    },
    GetLocationInfo:function() {
        dnsdk.pt.getLocationInfo();
    },
    SetTjParameter:function(json) {
        dnsdk.tj.setTjParameter(Pointer_stringify(json));
    },
    ReportSubscribe:function(url, templateId) {
        dnsdk.core.reportSubscribe(Pointer_stringify(url), Pointer_stringify(templateId));
    },
    ChooseMedia:function() {
        dnsdk.core.chooseMedia();
    },
    UpLoadFile:function(path) {
        dnsdk.pt.upLoadFile(Pointer_stringify(path));
    },
    GetWxGiftInfo:function() {
        dnsdk.core.getWxGiftInfo();
    },
    AddQuery:function(query) {
        dnsdk.core.addQuery(Pointer_stringify(query));
    },
    IsSupportExit:function() {
       if(typeof dnsdk.pt.exitMiniProgram == "function"){
            return true;
       } else {
            return false;
       }
    },
    IsSupportRestart:function() {
       if(typeof dnsdk.pt.restartMiniProgram == "function"){
            return true;
       } else {
            return false;
       }
    },
    RestartMiniProgram:function() {
        dnsdk.pt.restartMiniProgram();
    },
    ExitMiniProgram:function() {
        dnsdk.pt.exitMiniProgram();
    },
    GetLoginNoticeConfig:function() {
        dnsdk.core._getLoginNoticeConfig();
    },
    GetGameNoticeConfig:function() {
        dnsdk.core._getGameNoticeConfig();
    },
    GetDataCDN:function() {
        var returnStr = dnsdk.core.getDataCDN();
        var bufferSize = lengthBytesUTF8(returnStr) + 1;
        var buffer = _malloc(bufferSize);
        stringToUTF8(returnStr, buffer, bufferSize);
        return buffer; 
    },
    GetItem:function(key, value) {
       var returnStr = dnsdk.data.getItem(Pointer_stringify(key), Pointer_stringify(value));
       var bufferSize = lengthBytesUTF8(returnStr) + 1;
       var buffer = _malloc(bufferSize);
       stringToUTF8(returnStr, buffer, bufferSize);
       return buffer; 
    },
    GetPrivacySetting:function() {
        dnsdk.pt.getPrivacySetting();
    },
    RequirePrivacyAuthorize:function() {
        dnsdk.pt.requirePrivacyAuthorize();
    },
    OpenPrivacyContract:function() {
        dnsdk.pt.openPrivacyContract();
    },
    OnNeedPrivacyAuthorization:function() {
        dnsdk.pt.onNeedPrivacyAuthorization();
    },
    AgreePrivacy:function() {
        dnsdk.pt.agreePrivacy();
    },
    DisagreePrivacy:function() {
        dnsdk.pt.disagreePrivacy();
    },
    CreateUserInfoButton:function (params) {
        dnsdk.core.createUserInfoButton(Pointer_stringify(params));
    },
    DestroyUserInfoButton:function () {
        dnsdk.core.destroyUserInfoButton();
    },
    HideUserInfoButton:function () {
        dnsdk.core.hideUserInfoButton();
    },
    ShowUserInfoButton:function () {
        dnsdk.core.showUserInfoButton();
    },
    OffTapUserInfoButton:function () {
        dnsdk.core.offTapUserInfoButton();
    },
    GetGameClubData:function () {
        dnsdk.pt.getGameClubData();
    }
});