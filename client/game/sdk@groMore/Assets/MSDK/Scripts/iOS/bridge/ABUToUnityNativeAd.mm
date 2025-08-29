//------------------------------------------------------------------------------
// Copyright (c) 2018-2019 Beijing Bytedance Technology Co., Ltd.
// All Right Reserved.
// Unauthorized copying of this file, via any medium is strictly prohibited.
// Proprietary and confidential.
//------------------------------------------------------------------------------

#import <ABUAdSDK/ABUAdSDK.h>
#import "UnityAppController.h"

static CGFloat const margin = 15;
static CGSize const logoSize = { 15, 15 };
static UIEdgeInsets const padding = { 10, 15, 10, 15 };

extern const char* AutonomousStringCopy_native(const char* string);

const char* AutonomousStringCopy_native(const char* string) {
    if (string == NULL) {
        return NULL;
    }
    char* res = (char*)malloc(strlen(string) + 1);
    strcpy(res, string);
    return res;
}

// IRewardVideoAdListener callbacks.
typedef void(*NativeAd_OnError)(int code, const char* message, int context);
typedef void(*NativeAd_OnNativeAdLoad)(void* nativeAd, int adCount, int context);

typedef void(*NativeAd_OnAdShow)(int index, int context);
typedef void(*NativeAd_OnAdDidClick)(int index, int context);
typedef void(*NativeAd_OnAdClose)(int index, int context);
typedef void(*NativeAd_OnWaterfallRitFillFail)(const char* fillFailMessageInfo, int context);

// The BURewardedVideoAdDelegate implement.
@interface ABUToUnityNativeAd : NSObject
@end

@interface ABUToUnityNativeAd () <ABUNativeAdsManagerDelegate, ABUNativeAdViewDelegate, ABUNativeAdVideoDelegate>
@property (nonatomic, strong) ABUNativeAdsManager *nadManager;
@property (nonatomic, strong) NSMutableArray<ABUNativeAdView *> *nativeAdViews;
@property (nonatomic, assign) BOOL *isExpress;

@property (nonatomic, assign) int loadContext;
@property (nonatomic, assign) NativeAd_OnError onError;
@property (nonatomic, assign) NativeAd_OnNativeAdLoad onNativeAdLoad;

@property (nonatomic, assign) int interactionContext;
@property (nonatomic, assign) NativeAd_OnAdShow onAdShow;
@property (nonatomic, assign) NativeAd_OnAdDidClick onAdDidClick;
@property (nonatomic, assign) NativeAd_OnAdClose onAdClose;
@property (nonatomic, assign) NativeAd_OnWaterfallRitFillFail onWaterfallRitFillFail;

@property (nonatomic, assign) float adWidth;
@property (nonatomic, assign) float adHeight;

@property (nonatomic, strong) UIView *customview;
@property (nonatomic, strong) UIImageView *imageView1;
@property (nonatomic, strong) UIImageView *imageView2;

//@property (nonatomic, strong) UILabel *infoLabel;
//@property (nonatomic, strong) UILabel *titleLabel;
//@property (nonatomic, strong) UIImageView *imageView;
//@property (nonatomic, strong) UIImageView *iconView;
//@property (nonatomic, strong) UIButton *actionButton;
//@property (nonatomic, strong) UIButton *closeButton;
//@property (nonatomic, strong) UILabel *adLabel;

@property (nonatomic, assign) BOOL isNormalView;

@end

@implementation ABUToUnityNativeAd

- (void)dealloc {
    //    _relatedView = nil;
    [_customview removeFromSuperview];
    _customview = nil;
}

- (void)refreshNativeAd:(ABUNativeAdView *)nativeAdView loaction:(CGPoint)point {
    
    //    NSInteger index = [self.nativeAdViews indexOfObject:nativeAdView];
    
    self.imageView1 = [[UIImageView alloc] init];
    self.imageView2 = [[UIImageView alloc] init];
    _customview = [[UIView alloc] initWithFrame:CGRectMake(point.x, point.y, self.adWidth, self.adHeight)];
    _customview.backgroundColor = [UIColor grayColor];
    nativeAdView.frame = CGRectMake(0, 0, self.adWidth, self.adHeight);
    [_customview addSubview:nativeAdView];
    
    CGFloat width = CGRectGetWidth(nativeAdView.bounds);
    CGFloat contentWidth = (width - 2 * margin);
    CGFloat y = padding.top;
    
    // 确定是自渲染才会调用该方法
    //    nativeAdView.descLabel = [[UILabel alloc] initWithFrame:CGRectMake(0, y, contentWidth, 40)];
    nativeAdView.descLabel.text = nativeAdView.data.AdTitle;
    nativeAdView.descLabel.backgroundColor = [UIColor grayColor];
    y += 40;
    y += 5;
    
    CGFloat leftMargin = self.adWidth/20;
    if (nativeAdView.data.icon.imageURL) {
        CGFloat cusIconWidth = 30;
        CGFloat cusIconHeight = 30;
        
        nativeAdView.iconImageView = [[UIImageView alloc] initWithFrame:CGRectMake(0, y, cusIconWidth, cusIconHeight)];
        UIImage *imagePic = [UIImage imageWithData:[NSData dataWithContentsOfURL:nativeAdView.data.icon.imageURL]];
        [nativeAdView.iconImageView setImage:imagePic];
        
        nativeAdView.descLabel.frame = CGRectMake(CGRectGetMaxX(nativeAdView.iconImageView.frame), CGRectGetMinY(nativeAdView.iconImageView.frame), self.adWidth - leftMargin - CGRectGetMaxX(nativeAdView.iconImageView.frame), CGRectGetHeight(nativeAdView.iconImageView.frame));
    }
    
    CGFloat dislikeX = width - 24;
    // 物料信息可能不包含关闭按钮需要自己实现
    if (!nativeAdView.dislikeBtn) {
        nativeAdView.dislikeBtn = [[UIButton alloc] init];
        [nativeAdView.dislikeBtn setImage:[UIImage imageNamed:@"feedClose"] forState:UIControlStateNormal];
        nativeAdView.dislikeBtn.backgroundColor = [UIColor cyanColor];
        [nativeAdView.dislikeBtn addTarget:self action:@selector(CloseNativeAd) forControlEvents:UIControlEventTouchUpInside];
        nativeAdView.dislikeBtn.userInteractionEnabled = YES;
    } else {
        [nativeAdView.dislikeBtn addTarget:self action:@selector(CloseNativeAd) forControlEvents:UIControlEventTouchUpInside];
    }
    nativeAdView.dislikeBtn.frame = CGRectMake(dislikeX-24, 0, 24, 24);
    
    CGFloat originInfoX = padding.left;
    if (nativeAdView.adLogoView) {
        nativeAdView.adLogoView.frame = CGRectMake(originInfoX, y + 3, 26, 14);
        originInfoX += 24;
        originInfoX += 10;
    }
    
    nativeAdView.titleLabel.text = nativeAdView.data.AdDescription;
    nativeAdView.titleLabel.frame = CGRectMake(0, CGRectGetMaxY(nativeAdView.descLabel.frame), contentWidth, 40);
    nativeAdView.titleLabel.backgroundColor = [UIColor grayColor];
    ABUMaterialMeta *adMeta = nativeAdView.data;
    
    if (nativeAdView.hasSupportActionBtn) {
        CGFloat customBtnWidth = 100;
        nativeAdView.callToActionBtn.frame = CGRectMake(dislikeX - customBtnWidth - 5, CGRectGetMaxY(nativeAdView.titleLabel.frame), customBtnWidth, 20);
        NSString *btnTxt = @"Click";
        if (nativeAdView.data.buttonText.length > 0) {
            btnTxt = nativeAdView.data.buttonText;
        }
        [nativeAdView.callToActionBtn setTitle:btnTxt forState:UIControlStateNormal];
        nativeAdView.callToActionBtn.backgroundColor = [UIColor redColor];
    }
    
    // imageMode decides whether to show video or not
    if (adMeta.imageMode == ABUFeedVideoAdModeImage) {
        nativeAdView.imageView.hidden = YES;
        if (nativeAdView.mediaView) {
            ABUImage *image = nativeAdView.data.imageList.firstObject;
            const CGFloat imageHeight = contentWidth * (image.height / image.width);
            nativeAdView.mediaView.frame = CGRectMake(0, CGRectGetMaxY(nativeAdView.titleLabel.frame), contentWidth, imageHeight);
            // !!!mediaView布局后h必须调用该方法
            [nativeAdView reSizeMediaView];
        }
    } else if (adMeta.imageMode == ABUFeedADModeLargeImage) {
        nativeAdView.imageView.hidden = NO;
        if (adMeta.imageList.count > 0) {
            ABUImage *image = nativeAdView.data.imageList.firstObject;
            const CGFloat imageHeight = contentWidth * (image.height / image.width);
            if (image.imageURL.absoluteString.length > 0) {
                
                nativeAdView.imageView.frame = CGRectMake(5, CGRectGetMaxY(nativeAdView.titleLabel.frame), contentWidth, imageHeight);
                UIImage *imagePic = [UIImage imageWithData:[NSData dataWithContentsOfURL:image.imageURL]];
                [nativeAdView.imageView setImage:imagePic];
            }
        }
    } else if (adMeta.imageMode == ABUFeedADModeGroupImage) {
        nativeAdView.imageView.hidden = NO;
        CGFloat y = CGRectGetMaxY(nativeAdView.titleLabel.frame);
        if (nativeAdView.callToActionBtn.frame.origin.y != 0) {
            y = CGRectGetMaxY(nativeAdView.callToActionBtn.frame);
        }
        if (adMeta.imageList.count > 1) {
            CGFloat imageWidth = (contentWidth - 5 * 2) / 3;
            ABUImage *image = adMeta.imageList[1];
            const CGFloat imageHeight = imageWidth * (image.height / image.width);
            if (image.imageURL.absoluteString.length > 0) {
                nativeAdView.imageView.frame = CGRectMake(5, y + 5, imageWidth, imageHeight);
                UIImage *imagePic = [UIImage imageWithData:[NSData dataWithContentsOfURL:image.imageURL]];
                [nativeAdView.imageView setImage:imagePic];
            }
        }
        if (adMeta.imageList.count > 2) {
            CGFloat imageWidth = (contentWidth - 5 * 2) / 3;
            ABUImage *image = adMeta.imageList[2];
            const CGFloat imageHeight = imageWidth * (image.height / image.width);
            if (image.imageURL.absoluteString.length > 0) {
                
                self.imageView1.frame = CGRectMake(5+imageWidth+10, y + 5, imageWidth, imageHeight);
                UIImage *imagePic = [UIImage imageWithData:[NSData dataWithContentsOfURL:image.imageURL]];
                [self.imageView1 setImage:imagePic];
                [nativeAdView addSubview:self.imageView1];
            }
        }
        if (adMeta.imageList.count > 3) {
            CGFloat imageWidth = (contentWidth - 5 * 2) / 3;
            ABUImage *image = adMeta.imageList[3];
            const CGFloat imageHeight = imageWidth * (image.height / image.width);
            if (image.imageURL.absoluteString.length > 0) {
                
                self.imageView2.frame = CGRectMake(5+imageWidth*2+10+10, y + 5, imageWidth, imageHeight);
                UIImage *imagePic = [UIImage imageWithData:[NSData dataWithContentsOfURL:image.imageURL]];
                [self.imageView2 setImage:imagePic];
                [nativeAdView addSubview:self.imageView2];
            }
        }
    }
    
    [nativeAdView bringSubviewToFront:nativeAdView.dislikeBtn];
    _customview.frame = CGRectMake(point.x, point.y, self.adWidth, CGRectGetHeight(nativeAdView.titleLabel.frame)+CGRectGetHeight(nativeAdView.descLabel.frame)+CGRectGetHeight(nativeAdView.descLabel.frame)+CGRectGetHeight(nativeAdView.mediaView.frame)+CGRectGetHeight(nativeAdView.descLabel.frame)+CGRectGetHeight(nativeAdView.imageView.frame)+CGRectGetHeight(nativeAdView.descLabel.frame)+CGRectGetHeight(nativeAdView.callToActionBtn.frame)+CGRectGetHeight(nativeAdView.callToActionBtn.frame)+CGRectGetHeight(nativeAdView.dislikeBtn.frame));
    nativeAdView.frame = CGRectMake(0, 0, CGRectGetWidth(_customview.frame), CGRectGetHeight(_customview.frame));
    
    // Register UIView with the native ad; the whole UIView will be clickable.
    [nativeAdView registerClickableViews:@[nativeAdView.callToActionBtn,
                                           nativeAdView.titleLabel,
                                           nativeAdView.descLabel,
                                           nativeAdView.imageView,
                                           self.imageView1,
                                           self.imageView2]];
    
    [GetAppController().rootViewController.view addSubview:_customview];
}

- (void)CloseNativeAd {
    
    [_customview removeFromSuperview];
    _customview = nil;
    
    if (self.onAdClose) {
        self.onAdClose(0, self.interactionContext);
    }
    
    _nadManager.delegate = nil;
    _nadManager = nil;
}

- (NSMutableArray<ABUNativeAdView *> *)nativeAdViews {
    
    if (!_nativeAdViews) {
        _nativeAdViews = [[NSMutableArray alloc] init];
    }
    
    return _nativeAdViews;
}

# pragma mark ---<ABUNativeAdsManagerDelegate>---
- (void)nativeAdsManagerSuccessToLoad:(ABUNativeAdsManager *_Nonnull)adsManager nativeAds:(NSArray<ABUNativeAdView *> *_Nullable)nativeAdViewArray {
    
    if (nativeAdViewArray.count <= 0) {
        return;
    }
    
    for (ABUNativeAdView *model in nativeAdViewArray) {
        
        [self.nativeAdViews addObject:model];
        model.delegate = self;
        
        if (model.hasExpressAdGot) {
            [model render];
        }
        
        if (model.data.imageMode == ABUFeedVideoAdModeImage) {
            model.videoDelegate = self;
        }
    }
    
    if (self.onNativeAdLoad) {
        self.onNativeAdLoad((__bridge void*)self, (int)nativeAdViewArray.count, self.loadContext);
    }
    
    if (self.onWaterfallRitFillFail && self.nadManager.waterfallFillFailMessages.count > 0) {
        NSData *jsonData = [NSJSONSerialization dataWithJSONObject:self.nadManager.waterfallFillFailMessages options:0 error:nil];
        NSString *strJson = [[NSString alloc] initWithData:jsonData encoding:NSUTF8StringEncoding];
        
        self.onWaterfallRitFillFail([strJson UTF8String], self.interactionContext);
    }
}

- (void)nativeAdsManager:(ABUNativeAdsManager *_Nonnull)adsManager didFailWithError:(NSError *_Nullable)error {
    
    if (self.onError) {
        
        NSString *errMsg = @"";
        if (error.localizedDescription) {
            errMsg = error.localizedDescription;
        }
        
        self.onError((int)error.code, [errMsg UTF8String], self.loadContext);
    }
}


# pragma mark ---<ABUNativeAdViewDelegate>---
- (void)nativeAdExpressViewRenderSuccess:(ABUNativeAdView *_Nonnull)nativeExpressAdView {
    
}

/**
 * This method is called when a nativeExpressAdView failed to render
 */
- (void)nativeAdExpressViewRenderFail:(ABUNativeAdView *_Nonnull)nativeExpressAdView error:(NSError *_Nullable)error {
    
    
}

/**
 This method is called when native ad slot has been shown.
 */
- (void)nativeAdDidBecomeVisible:(ABUNativeAdView *_Nonnull)nativeAdView {
    
    if (self.onAdShow) {
        
        NSInteger index = [self.nativeAdViews indexOfObject:nativeAdView];
        self.onAdShow((int)index, self.interactionContext);
    }
}


/**
 This method is called when native ad is clicked.
 */
- (void)nativeAdDidClick:(ABUNativeAdView *_Nonnull)nativeAdView withView:(UIView *_Nullable)view {
    
    if (self.onAdDidClick) {
        
        NSInteger index = [self.nativeAdViews indexOfObject:nativeAdView];
        self.onAdDidClick((int)index, self.interactionContext);
    }
}

/**
 * Sent after an ad view is clicked, a ad landscape view will present modal content
 */
- (void)nativeAdViewWillPresentFullScreenModal:(ABUNativeAdView *_Nonnull)nativeAdView {
    
}

- (void)nativeAdExpressViewDidClosed:(ABUNativeAdView *)nativeAdView closeReason:(NSArray<ABUDislikeWords *> *)filterWords {
    
    if (nativeAdView.hasExpressAdGot) {
        [nativeAdView removeFromSuperview];
    } else if (_customview.superview) {
        [_customview removeFromSuperview];
    }
    
    if (self.onAdClose) {
        
        NSInteger index = [self.nativeAdViews indexOfObject:nativeAdView];
        self.onAdClose((int)index, self.interactionContext);
    }
}


# pragma mark ---<ABUNativeAdVideoDelegate>---
/**
 This method is called when videoadview playback status changed.
 @param playerState : player state after changed
 */
- (void)nativeAdVideo:(ABUNativeAdView *_Nullable)nativeAdView stateDidChanged:(ABUPlayerPlayState)playerState {
    
}

/**
 This method is called when videoadview's finish view is clicked.
 */
- (void)nativeAdVideoDidClick:(ABUNativeAdView *_Nullable)nativeAdView {
    if (self.onAdDidClick) {
        NSInteger index = [self.nativeAdViews indexOfObject:nativeAdView];
        self.onAdDidClick((int)index, self.interactionContext);
    }
}


/**
 This method is called when videoadview end of play.
 */
- (void)nativeAdVideoDidPlayFinish:(ABUNativeAdView *_Nullable)nativeAdView {
    
}

@end

#if defined (__cplusplus)
extern "C" {
#endif

void UnionPlatform_NativeAd_Load(NativeAd_OnError onError,
                                 NativeAd_OnNativeAdLoad onNativeAdLoad,
                                 NativeAd_OnWaterfallRitFillFail onWaterfallRitFillFail,
                                 int context,
                                 const char* unitID,
                                 int adCount,
                                 float width,
                                 float height,
                                 bool getExpress,
                                 bool useExpress2IfCanForGDT,
                                 bool muted) {
    ABUToUnityNativeAd* instance = [[ABUToUnityNativeAd alloc] init];
    instance.onError = onError;
    instance.onNativeAdLoad = onNativeAdLoad;
    instance.onWaterfallRitFillFail = onWaterfallRitFillFail;
    instance.loadContext = context;
    
    CGFloat xWidth = width/[UIScreen mainScreen].scale;
    CGFloat xHeight = height/[UIScreen mainScreen].scale;
    
    // ABUAdUnit相当于穿山甲的BUAdSlot类。聚合sdk为了和平台统一口径，统一对外主rit描述有slotID-->unitID  add in 2200 by wangchao
    ABUAdUnit *slot1 = [[ABUAdUnit alloc] init];
    ABUSize *imgSize1 = [[ABUSize alloc] init];
    imgSize1.width = 1080;
    imgSize1.height = 1920;
    //    slot1.AdType = ABUAdSlotAdTypeFeed;
    //    slot1.position = ABUAdSlotPositionFeed;
    slot1.imgSize = imgSize1;
    slot1.isSupportDeepLink = YES;
    slot1.ID = [NSString stringWithUTF8String:unitID? :""];
    slot1.adSize = CGSizeMake(xWidth, xHeight);
    slot1.getExpressAdIfCan = getExpress;
    
    instance.nadManager= [[ABUNativeAdsManager alloc] initWithSlot:slot1];
    instance.nadManager.rootViewController = GetAppController().rootViewController;
    instance.nadManager.startMutedIfCan = muted;
    instance.nadManager.useExpress2IfCanForGDT = useExpress2IfCanForGDT;
    instance.nadManager.delegate = instance;
    instance.adWidth = xWidth;
    instance.adHeight = xHeight;
    if ([ABUAdSDKManager configDidLoad]) {
        [instance.nadManager loadAdDataWithCount:adCount];
    } else {
        __weak ABUNativeAdsManager *wNadManager = instance.nadManager;
        [ABUAdSDKManager addConfigLoadSuccessObserver:instance withAction:^(id  _Nonnull observer) {
            __strong ABUNativeAdsManager *sNadManager = wNadManager;
            [sNadManager loadAdDataWithCount:adCount];
        }];
    }
    //    [instance buildNativeAdViewAtIndex:0];
    (__bridge_retained void*)instance;
}

void UnionPlatform_NativeAd_SetInteractionListener(void* nativeAdPtr,
                                                   NativeAd_OnAdShow onAdShow,
                                                   NativeAd_OnAdDidClick onAdDidClick,
                                                   NativeAd_OnAdClose onAdClose,
                                                   int context) {
    ABUToUnityNativeAd *nativeAd = (__bridge ABUToUnityNativeAd*)nativeAdPtr;
    nativeAd.onAdShow = onAdShow;
    nativeAd.onAdDidClick = onAdDidClick;
    nativeAd.onAdClose = onAdClose;
    nativeAd.interactionContext = context;
}

void UnionPlatform_NativeAd_ShowNativeAd(void* nativeAdPtr,
                                         int index,
                                         float x,
                                         float y) {
    ABUToUnityNativeAd *nativeAd = (__bridge ABUToUnityNativeAd*)nativeAdPtr;
    CGFloat originX = x/[UIScreen mainScreen].scale;
    CGFloat originY = y/[UIScreen mainScreen].scale;
    index = 0;
    if (index < nativeAd.nativeAdViews.count) {
        ABUNativeAdView *adView = (ABUNativeAdView *)[nativeAd.nativeAdViews objectAtIndex:index];
        // 模板直接添加
        if (adView.hasExpressAdGot) {
            adView.frame = CGRectMake(originX,
                                      originY,
                                      CGRectGetWidth(adView.frame),
                                      CGRectGetHeight(adView.frame));
            [nativeAd.customview removeFromSuperview];
            [GetAppController().rootViewController.view addSubview:adView];
        } else {
            // 自渲染的更新物料
            [nativeAd refreshNativeAd:adView loaction:CGPointMake(originX, originY)];
        }
    }
    (__bridge_retained void*)nativeAd;
}

int UnionPlatform_NativeAd_GetAdNetworkPlaformId(void* nativeAdPtr,
                                                 int index) {
    ABUToUnityNativeAd *nativeAd = (__bridge ABUToUnityNativeAd*)nativeAdPtr;
    if (index < nativeAd.nativeAdViews.count) {
        ABUNativeAdView *nativeAdView = [nativeAd.nativeAdViews objectAtIndex:index];
        //        return (int)[nativeAdView getAdNetworkPlaformId];
        return -3;
    }
    (__bridge_retained void*)nativeAd;
    return -10;
}

const char* UnionPlatform_NativeAd_GetAdNetworkRitId(void* nativeAdPtr,
                                                     int index) {
    ABUToUnityNativeAd *nativeAd = (__bridge ABUToUnityNativeAd*)nativeAdPtr;
    if (index < nativeAd.nativeAdViews.count) {
        ABUNativeAdView *nativeAdView = [nativeAd.nativeAdViews objectAtIndex:index];
        NSString *adNetworkRitId = [nativeAdView getAdNetworkRitId];
        return AutonomousStringCopy_native([adNetworkRitId UTF8String]);
    }
    (__bridge_retained void*)nativeAd;
    return "-10";
}

const char* UnionPlatform_NativeAd_GetAdRitInfoAdnName(void* nativeAdPtr,
                                                       int index) {
    ABUToUnityNativeAd *nativeAd = (__bridge ABUToUnityNativeAd*)nativeAdPtr;
    if (index < nativeAd.nativeAdViews.count) {
        ABUNativeAdView *nativeAdView = [nativeAd.nativeAdViews objectAtIndex:index];
        NSString *adnName = nativeAdView.getShowEcpmInfo.adnName;
        return AutonomousStringCopy_native([adnName UTF8String]);
    }
    (__bridge_retained void*)nativeAd;
    return "";
}

const char* UnionPlatform_NativeAd_GetPreEcpm(void* nativeAdPtr,
                                              int index) {
    ABUToUnityNativeAd *nativeAd = (__bridge ABUToUnityNativeAd*)nativeAdPtr;
    if (index < nativeAd.nativeAdViews.count) {
        ABUNativeAdView *nativeAdView = [nativeAd.nativeAdViews objectAtIndex:index];
        NSString *preEcpm = [nativeAdView getPreEcpm];
        return AutonomousStringCopy_native([preEcpm UTF8String]);
    }
    (__bridge_retained void*)nativeAd;
    return "-10";
}

void  UnionPlatform_NativeAd_Dispose(void* nativeAdPtr) {
    if (nativeAdPtr) {
        dispatch_async(dispatch_get_main_queue(), ^{
            ABUToUnityNativeAd *nativeAd = (__bridge ABUToUnityNativeAd*)nativeAdPtr;
            nativeAd.nadManager.delegate = nil;
            [nativeAd.nativeAdViews removeAllObjects];
        });
    }
}

#if defined (__cplusplus)
}
#endif
