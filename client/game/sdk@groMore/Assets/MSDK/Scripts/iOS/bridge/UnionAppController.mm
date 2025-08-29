//------------------------------------------------------------------------------
// Copyright (c) 2018-2019 Beijing Bytedance Technology Co., Ltd.
// All Right Reserved.
// Unauthorized copying of this file, via any medium is strictly prohibited.
// Proprietary and confidential.
//------------------------------------------------------------------------------

#import "UnityAppController.h"
#import <ABUAdSDK/ABUAdSDK.h>

static NSString * const MopubADUnitID = @"e1cbce0838a142ec9bc2ee48123fd470";

@interface UnionAppController : UnityAppController 
@property (nonatomic, assign) CFTimeInterval startTime;
@end

IMPL_APP_CONTROLLER_SUBCLASS (UnionAppController)

@implementation UnionAppController

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    // Override point for customization after application launch.
    
    [super application:application didFinishLaunchingWithOptions:launchOptions];

    // SDK初始化接口
    // 设置三方使用的applogID/唯一标识id/设备id等相关信息，如无必要请勿设置其他。用法见接口说明
    NSDictionary *didDic = @{ @"device_id": @"1234567" };// !!!建议在初始化时设置；如需更改后期调用updateExtraDeviceMap
    [ABUAdSDKManager setupSDKWithAppId:@"5257057" config:^ABUUserConfig *(ABUUserConfig *c) {
        
        c.logEnable = NO;
        c.extraDeviceMap = didDic;
        return c;
        
    }]; 

    return YES;
}

@end
