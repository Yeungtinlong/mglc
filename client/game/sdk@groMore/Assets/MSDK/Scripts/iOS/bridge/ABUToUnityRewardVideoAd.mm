//------------------------------------------------------------------------------
// Copyright (c) 2018-2019 Beijing Bytedance Technology Co., Ltd.
// All Right Reserved.
// Unauthorized copying of this file, via any medium is strictly prohibited.
// Proprietary and confidential.
//------------------------------------------------------------------------------

#import <ABUAdSDK/ABUAdSDK.h>
#import "UnityAppController.h"

extern const char* AutonomousStringCopy(const char* string);

const char* AutonomousStringCopy(const char* string) {
    if (string == NULL) {
        return NULL;
    }
    char* res = (char*)malloc(strlen(string) + 1);
    strcpy(res, string);
    return res;
}

// IRewardVideoAdListener callbacks.
typedef void(*RewardVideoAd_OnError)(int code, const char* message, int context);
typedef void(*RewardVideoAd_OnRewardVideoAdLoad)(void* rewardVideoAd, int context);
typedef void(*RewardVideoAd_OnRewardVideoCached)(int context);

// IRewardAdInteractionListener callbacks.
typedef void(*RewardVideoAd_OnAdShow)(int context);
typedef void(*RewardVideoAd_OnAdVideoBarClick)(int context);
typedef void(*RewardVideoAd_OnAdVideoSkip)(int context);
typedef void(*RewardVideoAd_OnAdClose)(int context);
typedef void(*RewardVideoAd_OnVideoComplete)(int context);
typedef void(*RewardVideoAd_OnVideoError)(int code, const char* message, int context);
typedef void(*RewardVideoAd_OnRewardVerify)(bool rewardVerify, int context);
typedef void(*RewardVideoAd_OnWaterfallRitFillFail)(const char* fillFailMessageInfo, int context);
typedef void(*RewardVideoAd_OnAdShowFailed)(int code, const char* message, int context);

@interface ABUToUnityRewardVideoAd : NSObject
@end


@interface ABUToUnityRewardVideoAd ()<ABURewardedVideoAdDelegate>

@property (nonatomic, strong) ABURewardedVideoAd *rewardedVideoAd;

@property (nonatomic, assign) int loadContext;
@property (nonatomic, assign) RewardVideoAd_OnError onError;
@property (nonatomic, assign) RewardVideoAd_OnRewardVideoAdLoad onRewardVideoAdLoad;
@property (nonatomic, assign) RewardVideoAd_OnRewardVideoCached onRewardVideoCached;

@property (nonatomic, assign) int interactionContext;
@property (nonatomic, assign) RewardVideoAd_OnAdShow onAdShow;
@property (nonatomic, assign) RewardVideoAd_OnAdVideoBarClick onAdVideoBarClick;
@property (nonatomic, assign) RewardVideoAd_OnAdVideoSkip onAdVideoSkip;
@property (nonatomic, assign) RewardVideoAd_OnAdClose onAdClose;
@property (nonatomic, assign) RewardVideoAd_OnVideoComplete onVideoComplete;
@property (nonatomic, assign) RewardVideoAd_OnVideoError onVideoError;
@property (nonatomic, assign) RewardVideoAd_OnRewardVerify onRewardVerify;
@property (nonatomic, assign) RewardVideoAd_OnWaterfallRitFillFail onWaterfallRitFillFail;
@property (nonatomic, assign) RewardVideoAd_OnAdShowFailed onAdShowFailed;
@end


@implementation ABUToUnityRewardVideoAd

- (void)dealloc {
    
}

- (void)rewardedVideoAdDidLoad:(ABURewardedVideoAd *)rewardedVideoAd {
    
    if (self.onRewardVideoAdLoad) {
        
        self.onRewardVideoAdLoad((__bridge void*)self, self.loadContext);
    }
}

- (void)rewardedVideoAd:(ABURewardedVideoAd *)rewardedVideoAd didFailWithError:(NSError *)error {
    
    if (self.onError) {
        
        NSString *errMsg = @"";
        if (error.localizedDescription) {
            errMsg = error.localizedDescription;
        }
        
        self.onError((int)error.code, [errMsg UTF8String], self.loadContext);
    }
}

- (void)rewardedVideoAdDidDownLoadVideo:(ABURewardedVideoAd *)rewardedVideoAd {
    
    if (self.onRewardVideoCached) {
        
        self.onRewardVideoCached(self.loadContext);
    }
}

- (void)rewardedVideoAdDidVisible:(ABURewardedVideoAd *)rewardedVideoAd {
    
    if (self.onAdShow) {
        self.onAdShow(self.interactionContext);
    }
    
    if (self.onWaterfallRitFillFail && self.rewardedVideoAd.waterfallFillFailMessages.count > 0) {
        NSData *jsonData = [NSJSONSerialization dataWithJSONObject:self.rewardedVideoAd.waterfallFillFailMessages options:0 error:nil];
        NSString *strJson = [[NSString alloc] initWithData:jsonData encoding:NSUTF8StringEncoding];
        
        self.onWaterfallRitFillFail([strJson UTF8String], self.interactionContext);
    }
}

- (void)rewardedVideoAdViewRenderFail:(ABURewardedVideoAd *)rewardedVideoAd error:(NSError *)error {
    
}

- (void)rewardedVideoAdDidClose:(ABURewardedVideoAd *)rewardedVideoAd {
    
    if (self.onAdClose) {
        
        self.onAdClose(self.interactionContext);
    }
}

- (void)rewardedVideoAdDidClick:(ABURewardedVideoAd *)rewardedVideoAd {
    if (self.onAdVideoBarClick) {
        
        self.onAdVideoBarClick(self.interactionContext);
    }
}

- (void)rewardedVideoAdDidSkip:(ABURewardedVideoAd *)rewardedVideoAd {
    if (self.onAdVideoSkip) {
        self.onAdVideoSkip(self.interactionContext);
    }
}

- (void)rewardedVideoAdServerRewardDidSucceed:(ABURewardedVideoAd *)rewardedVideoAd verify:(BOOL)verify {
    
    if (self.onRewardVerify) {
        self.onRewardVerify(verify, self.interactionContext);
    }
}

- (void)rewardedVideoAdDidPlayFinish:(ABURewardedVideoAd *)rewardedVideoAd didFailWithError:(NSError *)error {
    
    if (error && self.onVideoError) {
        NSString *errMsg = @"";
        if (error.localizedDescription) {
            errMsg = error.localizedDescription;
        }
        
        self.onVideoError((int)error.code, [errMsg UTF8String], self.interactionContext);
    } else if (self.onVideoComplete) {
        self.onVideoComplete(self.interactionContext);
    }
}

- (void)rewardedVideoAdDidShowFailed:(ABURewardedVideoAd *)rewardedVideoAd error:(NSError *)error {
    if (self.onAdShowFailed) {
        
        NSString *errMsg = @"";
        if (error.localizedDescription) {
            errMsg = error.localizedDescription;
        }
        
        self.onAdShowFailed((int)error.code, [errMsg UTF8String], self.loadContext);
    }
}


@end

#if defined (__cplusplus)
extern "C" {
#endif

void UnionPlatform_RewardVideoAd_Load(const char* unitID,
                                      bool getExpress,
                                      const char* userID,
                                      const char* rewardName,
                                      int rewardAmount,
                                      const char* extraInfo,
                                      RewardVideoAd_OnError onError,
                                      RewardVideoAd_OnRewardVideoAdLoad onRewardVideoAdLoad,
                                      RewardVideoAd_OnRewardVideoCached onRewardVideoCached,
                                      int context) {
    
    ABUToUnityRewardVideoAd *toUnityAd = [[ABUToUnityRewardVideoAd alloc] init];
    toUnityAd.onRewardVideoAdLoad = onRewardVideoAdLoad;
    toUnityAd.onRewardVideoCached = onRewardVideoCached;
    toUnityAd.onError = onError;
    toUnityAd.loadContext = context;
    ABURewardedVideoModel *model = [[ABURewardedVideoModel alloc] init];
    if (userID != NULL) {
        NSString *userIDStr = [[NSString alloc] initWithUTF8String:userID];
        if (userIDStr.length > 0) {
            model.userId = userIDStr;
        }
    }
    //0x2814e3400  0x2814b7280
    if (rewardName != NULL) {
        NSString *rewardNameStr = [[NSString alloc] initWithUTF8String:rewardName];
        if (rewardNameStr.length > 0) {
            model.rewardName = rewardNameStr;
        }
    }
    if (extraInfo != NULL) {
        NSString *extraInfoStr = [[NSString alloc] initWithUTF8String:extraInfo];
        if (extraInfoStr.length > 0) {
            model.extra = extraInfoStr;
        }
    }
    model.rewardAmount = rewardAmount;
    if (unitID == NULL) {
        return;
    }
    NSString *unitIDStr = [[NSString alloc] initWithUTF8String:unitID];
    if (unitIDStr.length > 0) {
        toUnityAd.rewardedVideoAd = [[ABURewardedVideoAd alloc] initWithAdUnitID:unitIDStr rewardedVideoModel:model];
        toUnityAd.rewardedVideoAd.getExpressAdIfCan = getExpress;
        toUnityAd.rewardedVideoAd.delegate = toUnityAd;
    }
    if ([ABUAdSDKManager configDidLoad]) {
        [toUnityAd.rewardedVideoAd loadAdData];
    } else {
        __weak ABURewardedVideoAd *wRewardedVideoAd = toUnityAd.rewardedVideoAd;
        [ABUAdSDKManager addConfigLoadSuccessObserver:toUnityAd withAction:^(id  _Nonnull observer) {
            __strong ABURewardedVideoAd *sRewardedVideoAd = wRewardedVideoAd;
            [sRewardedVideoAd loadAdData];
        }];
    }
    (__bridge_retained void*)toUnityAd;
}

void UnionPlatform_RewardVideoAd_SetInteractionListener(void* rewardedVideoAdPtr,
                                                        RewardVideoAd_OnAdShow onAdShow,
                                                        RewardVideoAd_OnAdVideoBarClick onAdVideoBarClick,
                                                        RewardVideoAd_OnAdClose onAdClose,
                                                        RewardVideoAd_OnVideoComplete onVideoComplete,
                                                        RewardVideoAd_OnAdVideoSkip onAdVideoSkip,
                                                        RewardVideoAd_OnVideoError onVideoError,
                                                        RewardVideoAd_OnRewardVerify onRewardVerify,
                                                        RewardVideoAd_OnWaterfallRitFillFail onWaterfallRitFillFail,
                                                        RewardVideoAd_OnAdShowFailed onAdShowFailed,
                                                        int context) {
    ABUToUnityRewardVideoAd* rewardedVideoAd = (__bridge ABUToUnityRewardVideoAd*)rewardedVideoAdPtr;
    rewardedVideoAd.onAdShow = onAdShow;
    rewardedVideoAd.onAdVideoBarClick = onAdVideoBarClick;
    rewardedVideoAd.onAdClose = onAdClose;
    rewardedVideoAd.onVideoComplete = onVideoComplete;
    rewardedVideoAd.onAdVideoSkip = onAdVideoSkip;
    rewardedVideoAd.onVideoError = onVideoError;
    rewardedVideoAd.onRewardVerify = onRewardVerify;
    rewardedVideoAd.onWaterfallRitFillFail = onWaterfallRitFillFail;
    rewardedVideoAd.onAdShowFailed = onAdShowFailed;
    rewardedVideoAd.interactionContext = context;
    (__bridge_retained void*)rewardedVideoAd;
}

void UnionPlatform_RewardVideoAd_ShowRewardVideoAd(void* rewardedVideoAdPtr,
                                                   const char* extroRitInfo,
                                                   RewardVideoAd_OnAdShow onAdShow,
                                                   RewardVideoAd_OnAdVideoBarClick onAdVideoBarClick,
                                                   RewardVideoAd_OnAdClose onAdClose,
                                                   RewardVideoAd_OnVideoComplete onVideoComplete,
                                                   RewardVideoAd_OnAdVideoSkip onAdVideoSkip,
                                                   RewardVideoAd_OnVideoError onVideoError,
                                                   RewardVideoAd_OnRewardVerify onRewardVerify,
                                                   RewardVideoAd_OnWaterfallRitFillFail onWaterfallRitFillFail,
                                                   RewardVideoAd_OnAdShowFailed onAdShowFailed,
                                                   int context) {
    ABUToUnityRewardVideoAd* rewardedVideoAd = (__bridge ABUToUnityRewardVideoAd*)rewardedVideoAdPtr;
    rewardedVideoAd.onAdShow = onAdShow;
    rewardedVideoAd.onAdVideoBarClick = onAdVideoBarClick;
    rewardedVideoAd.onAdClose = onAdClose;
    rewardedVideoAd.onVideoComplete = onVideoComplete;
    rewardedVideoAd.onAdVideoSkip = onAdVideoSkip;
    rewardedVideoAd.onVideoError = onVideoError;
    rewardedVideoAd.onRewardVerify = onRewardVerify;
    rewardedVideoAd.onWaterfallRitFillFail = onWaterfallRitFillFail;
    rewardedVideoAd.onAdShowFailed = onAdShowFailed;
    rewardedVideoAd.interactionContext = context;
    NSDictionary *extroRitMap = nil;
    if (extroRitInfo) {
        NSString *extroRitStr = [NSString stringWithUTF8String:extroRitInfo];
        NSData *jsonData = [extroRitStr dataUsingEncoding:NSUTF8StringEncoding];
        NSError *error = nil;
        extroRitMap = [NSJSONSerialization JSONObjectWithData:jsonData options:NSJSONReadingMutableContainers error:&error];
    }
    [rewardedVideoAd.rewardedVideoAd showAdFromRootViewController:GetAppController().rootViewController extroInfos:extroRitMap];
    (__bridge_retained void*)rewardedVideoAd;
}

int UnionPlatform_RewardVideoAd_GetAdNetworkPlaformId(void* rewardedVideoAdPtr) {
    ABUToUnityRewardVideoAd* rewardedVideoAd = (__bridge ABUToUnityRewardVideoAd*)rewardedVideoAdPtr;
    (__bridge_retained void*)rewardedVideoAd;
    //        return (int)[rewardedVideoAd.rewardedVideoAd getAdNetworkPlaformId];
    return -3;
}

const char* UnionPlatform_RewardVideoAd_GetAdRitInfoAdnName(void* rewardedVideoAdPtr) {
    ABUToUnityRewardVideoAd *rewardedVideoAd = (__bridge_transfer ABUToUnityRewardVideoAd*)rewardedVideoAdPtr;
    (__bridge_retained void*)rewardedVideoAd;
    NSString *adnName = rewardedVideoAd.rewardedVideoAd.getShowEcpmInfo.adnName;
    return AutonomousStringCopy([adnName UTF8String]);
}

const char* UnionPlatform_RewardVideoAd_GetAdNetworkRitId(void* rewardedVideoAdPtr) {
    ABUToUnityRewardVideoAd* rewardedVideoAd = (__bridge ABUToUnityRewardVideoAd*)rewardedVideoAdPtr;
    (__bridge_retained void*)rewardedVideoAd;
    return AutonomousStringCopy([[rewardedVideoAd.rewardedVideoAd getAdNetworkRitId] UTF8String]);
}

const char* UnionPlatform_RewardVideoAd_GetPreEcpm( void* rewardedVideoAdPtr) {
    ABUToUnityRewardVideoAd* rewardedVideoAd = (__bridge ABUToUnityRewardVideoAd*)rewardedVideoAdPtr;
    (__bridge_retained void*)rewardedVideoAd;
    return AutonomousStringCopy([[rewardedVideoAd.rewardedVideoAd getPreEcpm] UTF8String]);
}

bool UnionPlatform_RewardVideoAd_isReady(void* rewardedVideoAdPtr) {
    ABUToUnityRewardVideoAd *rewardedVideoAd = (__bridge_transfer ABUToUnityRewardVideoAd*)rewardedVideoAdPtr;
    (__bridge_retained void*)rewardedVideoAd;
    return rewardedVideoAd.rewardedVideoAd.isReady;
}

void UnionPlatform_RewardVideoAd_ShowRewardVideoAdWithScene() {
    
}

void UnionPlatform_RewardVideoAd_Dispose(void* rewardedVideoAdPtr) {
    if (rewardedVideoAdPtr) {
        ABUToUnityRewardVideoAd* rewardedVideoAd = (__bridge ABUToUnityRewardVideoAd*)rewardedVideoAdPtr;
        rewardedVideoAd.rewardedVideoAd.delegate = nil;
        rewardedVideoAd.rewardedVideoAd = nil;
        rewardedVideoAd = nil;
    }
}

#if defined (__cplusplus)
}
#endif
