#import <KTMSDK/KTMSDK.h>
#import <KTMCommonKit/KTMCommonKit.h>
#import <AudioToolbox/AudioToolbox.h>
#define isIphoneX ({\
int tmp = 0;\
if (@available(iOS 11.0, *)) {\
if ([UIApplication sharedApplication].delegate.window.safeAreaInsets.top > 20) {\
tmp = 1;\
}else{\
tmp = 0;\
}\
}else{\
tmp = 0;\
}\
tmp;\
})

//Ios 的native code 处理的字符串一般是NSString，要作为plugin返回给unity的话必须要转换成char *，并且要分配内存，因为mono会释放这个内存，否则会报错。
//char* MakeStringCopy (const char* string)
//{
//    if (string == NULL)
//        return NULL;
//    char* res = (char*)malloc(strlen(string) + 1);
//    strcpy(res, string);
//    return res;
//}

NSString* CreateNSString (const char* string)
{
    if (string)
        return [NSString stringWithUTF8String: string];
    else
        return [NSString stringWithUTF8String: ""];
}

//NSString* CreateJson (const char* string){
//    NSMutableString *s = [NSMutableString stringWithString:CreateNSString(string)];
//    [s replaceOccurrencesOfString:@"\"" withString:@"\\\"" options:NSCaseInsensitiveSearch range:NSMakeRange(0, [s length])];
//    [s replaceOccurrencesOfString:@"/" withString:@"\\/" options:NSCaseInsensitiveSearch range:NSMakeRange(0, [s length])];
//    [s replaceOccurrencesOfString:@"\n" withString:@"\\n" options:NSCaseInsensitiveSearch range:NSMakeRange(0, [s length])];
//    [s replaceOccurrencesOfString:@"\b" withString:@"\\b" options:NSCaseInsensitiveSearch range:NSMakeRange(0, [s length])];
//    [s replaceOccurrencesOfString:@"\f" withString:@"\\f" options:NSCaseInsensitiveSearch range:NSMakeRange(0, [s length])];
//    [s replaceOccurrencesOfString:@"\r" withString:@"\\r" options:NSCaseInsensitiveSearch range:NSMakeRange(0, [s length])];
//    [s replaceOccurrencesOfString:@"\t" withString:@"\\t" options:NSCaseInsensitiveSearch range:NSMakeRange(0, [s length])];
//    return [NSString stringWithString:s];
//}

/////////////////////////////////////////// ADManager

void OpenAd(const char* adName)
{
    [IOSLoader openAd:CreateNSString(adName)
             callback:^(BOOL flag, KTMADType type, NSDictionary *attribute) {
        NSMutableDictionary *dic = [NSMutableDictionary dictionary];
        [dic setObject:[attribute safeObjectForKey:@"ad_network"] forKey:@"plataformName"];
        [dic setObject:[attribute safeObjectForKey:@"ad_pos"] forKey:@"adName"];
        [dic setObject:[attribute safeObjectForKey:@"ad_ecpm"] forKey:@"ecpm"];
        [dic setObject:[attribute safeObjectForKey:@"ad_sid"] forKey:@"sid"];
        [dic setObject:[attribute safeObjectForKey:@"ad_opentype"] forKey:@"openType"];
        [dic setObject:flag?@0:@1 forKey:@"adResult"];
        NSData* data  = [NSJSONSerialization dataWithJSONObject:dic options:0 error:nil];
        NSString* utf8Jsonstring = [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding];
        NSLog(@"param == %@",utf8Jsonstring);
        UnitySendMessage("ADManager", "VideoCallBack", [utf8Jsonstring UTF8String]);
    }];
}

void OpenYsAd(const char* adName,int width,int height, int x,int y) {
    [IOSLoader openYsAd:CreateNSString(adName) width:width height:height x:x y:y];
}

void CloseAd(const char* adName)
{
    [IOSLoader closeAd:CreateNSString(adName)];
}

bool IsAdReady(const char* adName)
{
    
    return [IOSLoader isAdReady:CreateNSString(adName)];
}

bool IsAdBeOpenInLevel(const char* adName, int level)
{
    return [IOSLoader isAdBeOpenInLevel:CreateNSString(adName) level:level];
}

char* GetAdPositionParam(const char* adName, const char* valueName)
{
    NSString *p = [IOSLoader getAdPositionParam:CreateNSString(adName) valueName:CreateNSString(valueName)];
    return MakeStringCopy(p.UTF8String);
}

bool IsAdTypeExist(const char* adType)
{
    return [IOSLoader isAdTypeExist:CreateNSString(adType)];
}

int GetVideoLimitOpenNum()
{
    return (int)[IOSLoader getVideoLimitOpenNum];
}

/////////////////////////////////////////// CoreManager
void UseCDKey(const char* dhm) {
    NSString *ret = [IOSLoader userExchangeCode:CreateNSString(dhm)];
    UnitySendMessage("CoreManager", "CDKeyCallBack",[ret UTF8String]);
}

bool CDKeyIsSupport() {
    return  [IOSLoader isSupportExchangeCode];
}
void OpenActivityPage() {
    [IOSLoader openActivityPage];
}
void OpenActivityNotice() {
    
    [IOSLoader openNoticePage];
}
void OpenRank() {
    [IOSLoader openRank];
    
}
void OpenUserAgreement() {
    [IOSLoader openNoCompanyUserAgreement];
}
void OpenUserAgreementByWeb() {
    [IOSLoader openNoCompanyUserAgreement];
}
void OpenFeedback(){
    [IOSLoader openGM];
}
void OpenFeedback(const char* userId, const char* title){
    [IOSLoader openGM];
}
void SumbitRankData(const char* userId,int level, int score,int usedCoins, int leftCoins)
{
    [IOSLoader submitRankInfoWithUserId:CreateNSString(userId) level:level score:score usedCoins:usedCoins leftCoins:leftCoins];
}

void SetGameName(const char* adName){
    
}
char* GetChannel() {
    return MakeStringCopy([[IOSLoader getChannel] UTF8String]);
}
char* GetPrjid(){
    return  MakeStringCopy([[IOSLoader getPrjId] UTF8String]);
}
char* GetAppid(){
    return  MakeStringCopy([[IOSLoader getAppID] UTF8String]);
}
char* GetLsn(){
    return  MakeStringCopy([[IOSLoader getLsn] UTF8String]);
}
char* GetCLsn(){
    return  MakeStringCopy([[IOSLoader getCLsn] UTF8String]);
}
char* GetUuid(){
    return  MakeStringCopy([[IOSLoader getUUID] UTF8String]);
}
char* GetImsi(){
    return  MakeStringCopy([[IOSLoader getImsi] UTF8String]);
    
}
char* GetImei(){
    return  MakeStringCopy([[IOSLoader getImei] UTF8String]);
}
char* GetPackageName(){
    return MakeStringCopy([[IOSLoader getPackageName] UTF8String]);
}
char* GetVerName(){
    return MakeStringCopy([[IOSLoader getAppVersion] UTF8String]);
}
bool GetAuditSwitch(){
    return [IOSLoader isAudit];
}
char* GetCustomSwitch(const char* key){
    return MakeStringCopy([IOSLoader selfDefineSwitch:CreateNSString(key)].UTF8String);
}

char* GetAppkey(){
    return MakeStringCopy([[IOSLoader getAppKey] UTF8String]);
}

int GetNetState(){
    return  [IOSLoader getNetState];
}
void Login(int type){
    
    if (![IOSLoader isSupportSocial:(KTMLoginType)type]) {
        UnitySendMessage("SocialManager", "LoginCallBack", "false");
    }
    [IOSLoader thirdLoginWithType:(KTMLoginType)type callBack:^(KTMLoginState code,NSString * _Nullable returnMsg) {
        UnitySendMessage("SocialManager", "LoginCallBack", code==KTMLoginStateSuccess?"true":"false");
    }];
}
void GetUserInfo(int type){
    [IOSLoader thirdLoginWithType:(KTMLoginType)type callBack:^(KTMLoginState code,NSString * _Nullable returnMsg) {
        [IOSLoader getUserInfoWithType:(KTMLoginType)type callBack:^(NSDictionary * _Nullable userinfo) {
            
            BOOL succed = NO;
            NSError *error;
            NSString *jsonstring ;
            if (!userinfo) {
                jsonstring = @"";
            }
            else {
                succed = YES;
                NSData *jsonData = [NSJSONSerialization dataWithJSONObject:userinfo options:NSJSONWritingPrettyPrinted error:&error];
                
                jsonstring = [[NSString alloc]initWithData:jsonData encoding:NSUTF8StringEncoding];
                
                
            }
            NSString *returnStr = [NSString   stringWithFormat:@"%@#%@",jsonstring , succed?@"true":@"false"];
            NSLog(@"returnsjon = %@   == %s",returnStr,[returnStr UTF8String] );
            UnitySendMessage("SocialManager", "GetUserInfoCallBack", [returnStr UTF8String]);
        }];
    }];
}
void OpenUserAgreementNoCompany(){
    [IOSLoader openNoCompanyUserAgreement];
}
void onPageEnd(const char* page){
    [IOSLoader tj_onPageEnd:CreateNSString(page)];
}
void onPageStart(const char* page){
    [IOSLoader tj_onPageStart:CreateNSString(page)];
    
}
void OpenPrivacyPolicy(){
    [IOSLoader openPrivacyPolicy];
}
void Share(){
    //        [IOSLoader shareWithTitle:nil imageUrl:nil url:nil completeHandler:^(BOOL succed, NSString * _Nullable reason) {
    //
    //        }];
}

void OpenInnerUrl(const char* url){
    
    [IOSLoader openInnerUrl:CreateNSString(url)];
}
void OpenDialogWeb(const char* url,const char* title){
    [IOSLoader openDialogWeb:CreateNSString(url) title:CreateNSString(title)];
}
void OpenActivityWeb(const char* url,const char* title){
    [IOSLoader openActivityWeb:  CreateNSString(url) title:  CreateNSString(title)];
    
}
void NotifyNotification(int noticeId, const char* body, long fireDate, int unitInterval, const char* userinfoMap){
    
    [IOSLoader pushLocalNotification:[NSString   stringWithCString:body encoding:NSUTF8StringEncoding] fireDate:fireDate noticeId:[NSString   stringWithFormat:@"%d",noticeId]];
    
}
void CancleNotification(int noticeId){
    [IOSLoader cancelPushWithId:[NSString stringWithFormat:@"%d",noticeId]];
}
void CancleNotificationAll(){
    [IOSLoader cancelAllPush];
}
bool Fastmark(){
    return [IOSLoader fastmark];
}
void JumpComment(){
    [IOSLoader jumpComment];
}

/////////////////////////////////////////// PayManager
void OrderPay4(int payId, int price, const char* giftId, const char* giftType, int giftNum, const char* levelId, const char *tokenType, const char *userData) {
    NSString *str = [NSString stringWithCString:userData encoding:NSUTF8StringEncoding];
    NSString *bundleid = [IOSLoader getPackageName];
    NSString *productid = [NSString   stringWithFormat:@"%@%d",bundleid, payId];
    NSMutableDictionary *dic = [NSMutableDictionary dictionary];
    [dic safeSetObject:@(payId) forKey:@"gift_id"];
    [dic safeSetObject:[IOSLoader getAppID] forKey:@"appid"];
    [dic safeSetObject:CreateNSString(levelId) forKey:@"level_id"];
    [dic safeSetObject:CreateNSString(giftType) forKey:@"gift_type"];
    [dic safeSetObject:@(price*giftNum) forKey:@"gift_price"];
    [dic safeSetObject:CreateNSString(tokenType) forKey:@"token_type"];
    [dic safeSetObject:@"30" forKey:@"pay_sdk"];
    [dic safeSetObject:kSystemManager.systemInfo.company_prjid forKey:@"pid"];
    [dic safeSetObject:CharToStr(userData) forKey:@"userData"];
    [IOSLoader event:@"pay_purchase" map:dic];
    [[NSUserDefaults standardUserDefaults] setValue:dic forKey:productid];
    [[NSUserDefaults standardUserDefaults] synchronize];
    
    NSLog(@"tradeInfo OrderPay4 %@",dic);
    
    [IOSLoader purchaseWithProductId:productid callBack:^(NSDictionary * _Nullable object) {
        NSString  *payResult = nil;
        [[NSUserDefaults standardUserDefaults] removeObjectForKey:productid];
        [dic removeObjectForKey:@"pay_sdk"];
        [dic safeSetObject:@(price) forKey:@"charge_money"];
        [dic safeSetObject:@"30" forKey:@"pay_channel"];
        [dic safeSetObject:object[@"transaction_id"]?:@"" forKey:@"order_id"];
        [dic safeSetObject:[IOSLoader getTimeStamp] forKey:@"order_timestamp"];
        [dic safeSetObject:@"0" forKey:@"is_replenish"];
        [dic safeSetObject:object[@"auto_renewal"] forKey:@"auto_renewal"];
        
        if ([object[@"payResult"] integerValue] == 0) {
            payResult = [NSString  stringWithFormat:@"%d#Paysuccess#%@#%@",payId,str,object[@"transaction_id"]];
            
            double payPrice = [[object valueForKey:@"price"] doubleValue]*100;
            //        NSString *currency = [object valueForKey:@"currency_code"];
            [dic safeSetObject:@(payPrice) forKey:@"charge_money"];
            [dic safeSetObject:@"1" forKey:@"payment_status"];
        }
        if ([object[@"payResult"] integerValue] == 1) {
            [dic safeSetObject:@"2" forKey:@"payment_status"];
            payResult = [NSString   stringWithFormat:@"%d#Payfail#%@#%@",payId,str,@""];
        }
        if ([object[@"payResult"] integerValue] == 2) {
            [dic safeSetObject:@"3" forKey:@"payment_status"];
            payResult = [NSString   stringWithFormat:@"%d#Paycancel#%@#%@",payId,str,@""];
        }
        
        [[NSUserDefaults standardUserDefaults] setValue:dic forKey:object[@"product_id"]];
        [[NSUserDefaults standardUserDefaults] synchronize];
        
        [IOSLoader event:@"pay_charge" map:dic];
        //sprintf(param, "%d_%s",object[@"reasonCode"],params.getUserdata().c_str());
        NSLog(@"tradeInfo OrderPay4 payResult %@",payResult);
        UnitySendMessage("PayManager", "PayCheckCallBack" ,[payResult UTF8String]);
    }];
}
void OrderPay3(int payId, int price, const char* userData) {
    OrderPay4(payId, price, MakeStringCopy(""), MakeStringCopy(""), 1, MakeStringCopy(""), MakeStringCopy(""), MakeStringCopy(""));
}
void OrderPay2(int payId, const char* userData) {
    OrderPay3(payId, 600, userData);
}
void OrderPay(int payId) {
    OrderPay2(payId, MakeStringCopy(""));
}

const char* GetLostTradeInfoList(){
    NSDictionary *restore = [[NSUserDefaults standardUserDefaults] objectForKey:@"KTMRESTOREPURCHASE"];
    if (restore && restore[@"product_id"]) {
        NSString  *payResult = nil;
        NSArray *product = [restore[@"product_id"] componentsSeparatedByString:@"."];
        NSInteger payId = 0;
        if (product.count > 0) {
            payId = [product.lastObject integerValue];
        }
        NSDictionary *dic = [[NSUserDefaults standardUserDefaults] objectForKey:restore[@"product_id"]];
        NSMutableDictionary *attr = [NSMutableDictionary dictionaryWithDictionary:dic];
        payResult = [NSString stringWithFormat:@"%@#%ld#%@",restore[@"transaction_id"],payId,attr[@"userData"]?:@""];
        [attr removeObjectForKey:@"pay_sdk"];
        [attr safeSetObject:@"30" forKey:@"pay_channel"];
        [attr safeSetObject:restore[@"transaction_id"] forKey:@"order_id"];
        [attr safeSetObject:[IOSLoader getTimeStamp] forKey:@"order_timestamp"];
        [attr safeSetObject:@"1" forKey:@"is_replenish"];
        [[NSUserDefaults standardUserDefaults] setValue:attr forKey:restore[@"transaction_id"]];
        [[NSUserDefaults standardUserDefaults] removeObjectForKey:dic[@"gift_id"]];
        [[NSUserDefaults standardUserDefaults] removeObjectForKey:@"KTMRESTOREPURCHASE"];
        [[NSUserDefaults standardUserDefaults] synchronize];
        
        NSLog(@"tradeInfo GetLostTradeInfoList payResult %@",payResult);
        return MakeStringCopy(payResult.UTF8String);
    }
    return MakeStringCopy("");
}

void ClearTradeIdList(){
    
}
void TJChargeResult(const char *order_id) {
    NSDictionary *dic = [[NSUserDefaults standardUserDefaults] objectForKey:CreateNSString(order_id)];
    [IOSLoader event:@"pay_on_account" map:dic];
    [[NSUserDefaults standardUserDefaults] removeObjectForKey:CreateNSString(order_id)];
    [[NSUserDefaults standardUserDefaults] synchronize];
}

const char* GetLostTradeIdList(){
    NSDictionary *restore = [[NSUserDefaults standardUserDefaults] objectForKey:@"KTMRESTOREPURCHASE"];
    if (restore && restore[@"product_id"]) {
        NSString  *payResult = nil;
        
        NSArray *product = [restore[@"product_id"] componentsSeparatedByString:@"."];
        NSInteger payId = 0;
        if (product.count > 0) {
            payId = [product.lastObject integerValue];
        }
        payResult = [NSString stringWithFormat:@"%@#%ld",restore[@"transaction_id"],payId ];
        
        NSDictionary *dic = [[NSUserDefaults standardUserDefaults] objectForKey:restore[@"transaction_id"]];
        NSMutableDictionary *attr = [NSMutableDictionary dictionaryWithDictionary:dic];
        [attr removeObjectForKey:@"pay_sdk"];
        [attr safeSetObject:@"30" forKey:@"pay_channel"];
        [attr safeSetObject:restore[@"transaction_id"] forKey:@"order_id"];
        [attr safeSetObject:[IOSLoader getTimeStamp] forKey:@"order_timestamp"];
        [attr safeSetObject:@"1" forKey:@"is_replenish"];
        [[NSUserDefaults standardUserDefaults] setValue:attr forKey:restore[@"transaction_id"]];
        [[NSUserDefaults standardUserDefaults] removeObjectForKey:dic[@"gift_id"]];
        [[NSUserDefaults standardUserDefaults] removeObjectForKey:@"KTMRESTOREPURCHASE"];
        [[NSUserDefaults standardUserDefaults] synchronize];
        
        NSLog(@"MXLog ## tradeInfo ----- %s", MakeStringCopy(payResult.UTF8String));
        return MakeStringCopy(payResult.UTF8String);
    }
    NSLog(@"MXLog ## tradeInfo ----- 空");
    return MakeStringCopy("");
}

int GetGiftCtrlFlagUse(int giftId) {
    return 1;
}
bool IsSupportExit(){
    return false;
}
void OpenExitGame() {
    
}
bool IsMoreGameBtn() {
    return [IOSLoader isMoreGame];
}
void OpenMoreGame() {
    
}
bool IsPayReady()
{
    return true;
    
}
int GetButtonType(int id){
    return  1;
}
int GetDefaultPayType(){
    return 1;
}
int GetMarketType(){
    return 1;
}
bool IsBillingPointExist(const char* bp){
    return [IOSLoader existPayPoint:[NSString stringWithCString:bp encoding:NSUTF8StringEncoding]];
    
}
void OpenAppraise(){
    [IOSLoader openAppDetail];
}
void OpenMarket(const char* packageName){
    [IOSLoader jumpSomeApp:CreateNSString(packageName)];
}
void OrderPayWithType(int payId, int price, int payType, const char* userData){
    OrderPay(payId);
}

/////////////////////////////////////////// TjManager
void TJCustomEvent(const char* eventId) {
    [IOSLoader tj_name:  CreateNSString(eventId)];
}
void TJCustomEvent2(const char* eventId,const char* label) {
    [IOSLoader tj_name:  CreateNSString(eventId) value:  CreateNSString(label)];
}
void TJCustomEvent3(const char* eventId,const char* map)
{
    
    NSString *json =  CreateNSString(map);
    NSArray *array = [json componentsSeparatedByString:@"#"];
    NSMutableDictionary *dic = [NSMutableDictionary dictionary];
    for (NSString *tmp in array) {
        if (tmp) {
            NSArray *arr = [tmp componentsSeparatedByString:@","];
            if (array) {
                [dic setObject:arr[1] forKey:arr[0]];
            }
        }
    }
    NSData* data  = [NSJSONSerialization dataWithJSONObject:dic options:0 error:nil];
    NSString* utf8Jsonstring = [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding];
    const char * map_json = [utf8Jsonstring UTF8String];
    [IOSLoader tj_name:eventId map:map_json];
}
void StartLevel(const char* level) {
    [IOSLoader tj_startLevel:  CreateNSString(level)];
}
void FinishLevel(const char* level, const char* score) {
    
    [IOSLoader tj_finishLevel:  CreateNSString(level)];
}
void FailLevel(const char* level, const char* score) {
    [IOSLoader tj_failLevel:  CreateNSString(level)];
}
void TJEventValue(const char* eventId, const char* attributesMap, int duration){
}
void TJPay(double money, double coin, int source){
    [IOSLoader tj_payWithMoney:money coin:coin source:source currency:"CNY"];
}
void TJPayAndBuy(double money, const char* item, int number, double price, int source){
    
    [IOSLoader tj_payWithMoney:money productId:  CreateNSString(item) number:number price:price score:source currency:"CNY"];
}
void SetCommonParameter(const char* json) {}
void SetTjParameter(const char* json) {} 
void SetTjArtifact(const char* json) {}
/////////////////////////////////////////// ToolManger
void ShockPhone() {
    if (isIphoneX) {
        UIImpactFeedbackGenerator *r = [[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleLight];
        [r prepare];
        [r impactOccurred];
    }
    else {
        AudioServicesPlaySystemSound(1520);
    }
}
void ShockPhoneTime(long time){
    [IOSLoader shockPhoneTime:time];
}
void ApplicationExit() {
    
}
void SetKeyEnable() {
    
}
void ShowToast(const char* str) {
    
}

/////////////////////////////////////////// XyxManger
void OnIconClicked(int id)
{
    
}
char* GetIconURL(int id) { return "";
    
}
char* GetGameList() {
    return   MakeStringCopy([IOSLoader getGameListWithName:"xxtk" timeString:""].UTF8String);
}
int GetIconCount(){
    return -1;
    
}
void OpenUrl(const char* str) {
    [IOSLoader openInnerUrl:CreateNSString(str)];
}
char* GetAppName() {
    return   MakeStringCopy([IOSLoader getAppName].UTF8String);
}
void InitGameConfig(int version){
    [IOSLoader getGameParamWithVersion:version callback:^(NSString * _Nullable response, NSInteger code) {
        NSString *param = [NSString   stringWithFormat:@"%ld", code];
        NSLog(@"param == %@",param);
        UnitySendMessage("CoreManager", "GetGameConfigCallBack" ,[param UTF8String]);
    }];
}
char* GetConfigValue(const char* key) {
    return    MakeStringCopy([[IOSLoader getConfigValue:CreateNSString(key)] UTF8String]);
    //return "";
}


#pragma mark - NetCash
void setNetCashCallBack() {
    [IOSLoader setNetCashCallBack:^(NSInteger code, NSString * _Nullable actionStr, NSString *descStr) {
        NSString *message = [NSString stringWithFormat:@"%ld#%@#%@",code, actionStr, descStr];
        UnitySendMessage("NetCashManager", "GetNetCashInfoCallBack" ,[message UTF8String]);
    }];
}
void NetCashLogin( ) {
    setNetCashCallBack();
    [IOSLoader NetCashLogin];
}


void NetCashGetUserInfo(const char* userId,   const char* apiToken){
    setNetCashCallBack();
    [IOSLoader NetCashGetUserInfo:userId apiToken:apiToken];
}


void NetCashEnterWallet() {
    setNetCashCallBack();
    [IOSLoader NetCashEnterWallet];
}


void NetCashBindWX(const char* openId, const char* accessToken, const char* nickName, const char* head) {
    setNetCashCallBack();
    [IOSLoader NetCashBindWX:openId accesToken:accessToken nickName:nickName head:head];
}


void NetCashQuickAward(int ecpm,   const char* scene, bool isVideo) {
    setNetCashCallBack();
    [IOSLoader NetCashQuickAward:ecpm scene:scene isVideo:isVideo];
}


void NetCashWithdraw(int drawType, float amount){
    setNetCashCallBack();
    [IOSLoader NetCashWithdraw:drawType amount:amount];
}


void NetCashWXLogin(const char* openId, const char* accessToken, const char* nickName, const char* head) {
    setNetCashCallBack();
    [IOSLoader NetCashWXLogin:openId accesToken:accessToken nickName:nickName head:head];
}


void NetCashGetPigglyInfo() {
    setNetCashCallBack();
    [IOSLoader NetCashGetPigglyInfo];
}


void NetCashGetPiggly(){
    setNetCashCallBack();
    [IOSLoader NetCashGetPiggly];
}


void NetCashRecordRequire(const char* requireType) {
    setNetCashCallBack();
    [IOSLoader NetCashRecordRequire:requireType];
}


void NetCashWithDrawConfig() {
    setNetCashCallBack();
    [IOSLoader NetCashWithDrawConfig];
}


void NetCashRequireWithDraw(const char* drawId,   const char* userType, float amount){
    setNetCashCallBack();
    [IOSLoader NetCashRequireWithDraw:drawId userType:userType amount:amount];
}
void NetCashLimitWithdraw(int type, float amount){
    setNetCashCallBack();
}
void NetCashNewWithDraw(const char* drawId,   const char* userType, float amount){
    setNetCashCallBack();
    [IOSLoader NetCashNewWithDraw:drawId userType:userType amount:amount];
}
#pragma mark - HbGroup
void setHbGroupCallBack(){
    [IOSLoader setHbGroupCallBack:^(NSInteger code, NSString * _Nullable actionStr, NSString * descStr) {
        NSString *message = [NSString stringWithFormat:@"%ld#%@#%@",code, actionStr, descStr];
        UnitySendMessage("HbGroupManager", "GetHbGroupInfoCallBack" ,[message UTF8String]);
    }];
}
void GetChatList(){
    setHbGroupCallBack();
    [IOSLoader GetChatList];
}


void GetWeChatInfo(int numWx){
    setHbGroupCallBack();
    [IOSLoader GetWeChatInfo:numWx];
}


void GetHbGroupMsg(int queueNum,   const char* sessionId){
    setHbGroupCallBack();
    [IOSLoader GetHbGroupMsg:queueNum sessionId:sessionId];
}


void GetUserSysInfo(  const char* userId){
    setHbGroupCallBack();
    [IOSLoader GetUserSysInfo:userId];
}
#pragma mark - Invite
void setInviteResponseCallback() {
    [IOSLoader setInviteResponseCallback:^(NSInteger code, NSString * _Nullable action, NSString *desc) {
        NSString *message = [NSString stringWithFormat:@"%ld#%@#%@",code, action, desc];
        UnitySendMessage("InviteManager", "GetInviteInfoCallBack" ,[message UTF8String]);
    }];
    
}

void InviteShare(){
    setInviteResponseCallback();
    [IOSLoader InviteShare];
}


void InviteVisit(){
    setInviteResponseCallback();
    [IOSLoader InviteVisit];
}


void InviteLogin(){
    setInviteResponseCallback();
    [IOSLoader InviteLogin];
}


void GetInviteInfo(){
    setInviteResponseCallback();
    [IOSLoader GetInviteInfo];
}


void GetInviteDevoteList(int page, int offset){
    setInviteResponseCallback();
    [IOSLoader GetInviteDevoteList:page offset:offset];
}


void GetInviteDrawList(int page, int offset){
    setInviteResponseCallback();
    [IOSLoader GetInviteDrawList:page offset:offset];
}


void InviteDevoteReport(int adType){
    setInviteResponseCallback();
    [IOSLoader InviteDevoteReport:adType];
}


void InviteBindWX( const char* openId,   const char* accessToken,   const char* nickName,   const char* head) {
    setInviteResponseCallback();
    [IOSLoader InviteBindWX:openId accesToken:accessToken nickName:nickName head:head];
}


void InviteWithDraw(int drawType, float amount) {
    setInviteResponseCallback();
    [IOSLoader NetCashWithdraw:drawType amount:amount];
}
void InvitePassReport(int level){
    setInviteResponseCallback();
    [IOSLoader InvitePassReport:level];
}
void InviteGetRankInfo(){
    setInviteResponseCallback();
    [IOSLoader InviteGetRankInfo];
}
void InviteADReport(int ecpm){
    setInviteResponseCallback();
    [IOSLoader InviteADReport:ecpm];
}

#pragma mark - 对战

void setPvpResponseCallback() {
    
    [IOSLoader setPvpCallBack:^(NSInteger code, NSString * _Nullable actionStr, NSString * _Nullable descStr) {
        NSString *message = [NSString stringWithFormat:@"%ld#%@#%@",code, actionStr, descStr];
        UnitySendMessage("PvpManager", "GetPvpInfoCallBack" ,[message UTF8String]);
    }];
}

void PvpLogin(){
    setPvpResponseCallback();
    [IOSLoader PvpLogin];
}
void PvpWXLogin(const char*  openId, const char*  nickName, const char*  head){
    setPvpResponseCallback();
    [IOSLoader PvpWXLogin:openId nickName:nickName head:head];
}
void PvpGameStart(const char*  matchId){
    setPvpResponseCallback();
    [IOSLoader PvpGameStart:matchId];
}
void PvpReceiveAward(const char*  transId){
    setPvpResponseCallback();
    [IOSLoader PvpReceiveAward:transId];
}
void PvpWithDraw(const char*  awardId){
    setPvpResponseCallback();
    [IOSLoader PvpWithDraw:awardId];
}
void PvpAdReport(int ecpm){
    setPvpResponseCallback();
    [IOSLoader InviteADReport:ecpm];
}

void PvpWithDrawList(int page, int offset){
    setPvpResponseCallback();
    [IOSLoader PvpWithDrawList:page offset:offset];
}

void PvpBindWX(const char*  openid, const char*  nickName, const char*  head){
    setPvpResponseCallback();
    [IOSLoader PvpBindWX:openid nickName:nickName head:head];
}
void PvpTicketReport(int ticketNum, int type){
    setPvpResponseCallback();
    [IOSLoader PvpTicketReport:ticketNum type:type];
}
#pragma mark - wordFilter
void wordFilterUpdate(){
    [IOSLoader wordFilterUpdate];
}


char * wordFilter(const char * sentence){
    NSLog(@"wordFilter  == %@",[IOSLoader wordFilter:sentence]);
    return MakeStringCopy([IOSLoader wordFilter:sentence].UTF8String);
}

void GetIntegralData() {}
void ReportIntegral(const char * json){}
void OpenIntegralActivity(){}
void getOrderData(const char * outOrderId){}
void getProductData(){}
void getLostOrderData(){}
void updateOrderState(const char * orderList){}
void openNewIntegralActivity(const char * actJson){}

void OpenWxCustomer() {
    [KTMSocialManager.shareManager.weChatSocial openCustomerService_block:^(KTMSocialResult *result) {
        UnitySendMessage("SocialManager", "WxConsumerCallBack", [result msg_open_customer_service]);
    }];
}

void OpenAutoPos(const char * adname){
    [IOSLoader openAutoPos:CreateNSString(adname)];
}

void CloseAutoPos(const char * adname){
    [IOSLoader closeAutoPos:CreateNSString(adname)];
}

void SetLoginId(const char * loginId) {
    [KTMCommonUtils setLoginId:CreateNSString(loginId)];
}
void CloseAutoAlertUserAuth() {
    [IOSLoader closeAutoAlertUserAuth];
}
void RealNameAuthStart(){
    [IOSLoader realNameAuthStart];
}
void GameSystemReport(const char * loginId, int lv, int level, int gold, const char * itemList, const char * goldLog, const char * toolLog){
    [IOSLoader gameReport:CreateNSString(loginId) lv:lv level:level gold:gold itemList:CreateJson(itemList) goldLog:@"" toolLog:@"" callback:^(NSString * _Nullable response, NSInteger code) {
        UnitySendMessage("CoreManager", "ReportUserDataCallBack", MakeStringCopy(response.UTF8String));
    }];
}

void gameSystemQuery(const char * loginId, const char * pwd, const char * email, const char * userName, int lv, int level, int gold, int accountType, const char * itemList, const char * wxId, const char * wxName, const char * wxHead){
    [IOSLoader gameQuery:CreateNSString(loginId) callback:^(NSString * _Nullable response, NSInteger code) {
        UnitySendMessage("CoreManager", "ReportUserDataCallBack", MakeStringCopy(response.UTF8String));
    }];
}
void GameSystemBind(const char * loginId, const char * accountId, const char * verifyCode, const char * accountHead, const char * accountName, int accountType){
    [IOSLoader gameBind:CreateNSString(loginId) accountId:CreateNSString(accountId) verifyCode:CreateNSString(verifyCode) accountHead:CreateNSString(accountHead) acountName:CreateNSString(accountName) type:accountType callback:^(NSString * _Nullable response, NSInteger code) {
        UnitySendMessage("CoreManager", "ReportUserDataCallBack", MakeStringCopy(response.UTF8String));
    }];
}
void GameSystemLogin(const char * pwd, const char * email, const char * userName, int lv, int level, int gold, int accountType, const char * itemList, const char * wxId, const char * wxName, const char * wxHead){
    if (accountType == 0) {
        [IOSLoader gameLoginWithcallback:^(NSString * _Nullable response, NSInteger code) {
            UnitySendMessage("CoreManager", "ReportUserDataCallBack", MakeStringCopy(response.UTF8String));
        }];
    }
    else if (accountType == 1) {
        [IOSLoader gameLoginWithWechatId:CreateNSString(wxId) name:CreateNSString(wxName) head:CreateNSString(wxHead) callback:^(NSString * _Nullable response, NSInteger code) {
            UnitySendMessage("CoreManager", "ReportUserDataCallBack", MakeStringCopy(response.UTF8String));
        }];
    }
}

void SetGameSystemUrl(const char * url) {
    [IOSLoader setGameSystemUrl:CreateNSString(url)];
}

void SetGameSystemUrl2(const char * url, const char * version) {
    [IOSLoader setGameSystemUrl:CreateNSString(url, version)];
}
bool Ipad(){
    return [KTMCommonUtils isIPad];
}


void openPrivacySettings(){}
void identifierForAdvertising(){}
void getAvailableBytes(){}
void FBAdSettingsBridgeSetAdvertiserTrackingEnabled(){}
void trackingAuthorizationStatus(){}
void requestTrackingAuthorization(){}

void BuglyReportException(){}
void BuglySetExtraConfig(){}
void BuglySetKeyValue(){}
void BuglyConfigCrashReporterType(){}
void BuglyDefaultConfig(){}
void BuglySetTag(){}
void BuglySetUserId(){}
void BuglyLogMessage(){}
void BuglyInit(){}


/*
 Undefined symbols for architecture arm64:
 "_ClearTradeInfoList", referenced from:
 _IosBridge_ClearTradeInfoList_mBF5E8494D879708FE3C905F0C2AF714AF3AD1566 in Wb.o
 _PayIos_ClearTradeInfoList_m052508E26245820B9DC58A73D96BA6EE15EA9522 in Wb.o
 (maybe you meant: _PayIos_ClearTradeInfoList_m052508E26245820B9DC58A73D96BA6EE15EA9522, __ClearTradeInfoList ,
 方法不需要_
 */
void ClearTradeInfoList(){}
void AuthCertify() {}
void GameHolidays() {}
void GetAuthState() {}
void SetAuthForceClose() {}
void GetBlackConfig(const char *userId) {}
void GetMailConfig(const char *userId) {}
char * GetLaunchOption() {}
void OpenWebGLGame(const char *url) {}
void ReportAbTestAction(const char *action) {}
void PullLaunchAppList(const char *url) {}
void OpenQuestionnaire(const char *url) {}
void OpenClientCenter(const char *title, const char *loginId) {}
char * getHostUrl(const char *host, const char *pro) { return NULL; }
void ShowToast(const char *msg) {}
void GetGameNoticeConfig() {}
void OhayooGetAbConfig(string key) { return "{}"; }