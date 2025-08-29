//
//  KTMUnityAppController.m
//  Unity-iPhone
//
//  Created by 动能无限 on 2020/11/2.
//

#import "KTMUnityAppController.h"
#import <KTMExtensionKit/iOSGameLoader.h>
#import <KTMSDK/KTMSDK.h>
#import <KTMCommonKit/KTMCommonKit.h>

@implementation KTMUnityAppController

+ (void)load {
    [iOSGameLoader shareManager].iOSUnitySendMessage = ^(const char *obj, const char *method, const char *msg) {
        UnitySendMessage(obj, method, msg);
    };
}

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary<UIApplicationLaunchOptionsKey,id> *)launchOptions {
    [super application:application didFinishLaunchingWithOptions:launchOptions];
    [MXRuntimeUtils callMethodWithTarget:iOSGameLoader.class selector:@selector(test_unified_operation_unity_game)];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(ohayooABTestFinished:) name:@"KTM_OHAYOO_ABTEST_FINISHED" object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(ohayooInitFinished:) name:@"KTM_OHAYOO_INIT_FINISHED" object:nil];
    [iOSGameLoader application:application DidFinishLaunchingWithOptions:launchOptions];
    return YES;
}
- (void)ohayooInitFinished:(NSNotification *)notif {
    UnitySendMessage("CoreManager", "OhayooInitCallBack", [[notif.userInfo objectForKey:@"ktm_ohayoo_init"] UTF8String]);
}
- (void)ohayooABTestFinished:(NSNotification *)notif {
    NSLog(@"ohayooABTestFinished == %@ ",notif.userInfo);
    NSString *key = [[NSUserDefaults standardUserDefaults] objectForKey:@"KTM_Ohayoo_AbTest_Key"];
    if (key) {
        id manager = NSClassFromString(@"KTMAdOhayooManager");
        if (manager) {
            SEL s = NSSelectorFromString(@"ABTestConfigValueForKey:defaultValue:");
            IMP imp = [manager methodForSelector:s];
            
            id  (*func)(Class, SEL,NSString * ,id ) = (id (*)(Class,SEL,NSString *,id))imp;
            if (manager && [manager respondsToSelector:s]) {
                id obj = func(manager,s,key,nil);
                NSLog(@" KTMAdOhayooManager == %@ ",obj);
                NSString *str = [NSString stringWithFormat:@"%@",obj];
                UnitySendMessage("CoreManager", "AbConfigCallBack", str?[str UTF8String]:"");
            }
        }
    }
    
    
}
///Unity会中途切换控制器,所以需要在切换控制器之后再打开开屏广告
- (void)startUnity:(UIApplication *)application {
    [super startUnity:application];
    [iOSGameLoader startUnity:application];
}

- (void)applicationDidBecomeActive:(UIApplication *)application {
    [super applicationDidBecomeActive:application];
    [iOSGameLoader applicationDidBecomeActive:application];
}

- (void)applicationDidEnterBackground:(UIApplication *)application {
    [super applicationDidEnterBackground:application];
    [iOSGameLoader applicationDidEnterBackground:application];
}

- (void)applicationWillEnterForeground:(UIApplication *)application {
    [super applicationWillEnterForeground:application];
    [iOSGameLoader applicationWillEnterForeground:application];
}

- (void)applicationWillTerminate:(UIApplication *)application {
    [super applicationWillTerminate:application];
    [iOSGameLoader applicationWillTerminate:application];
}

- (BOOL)application:(UIApplication*)app openURL:(NSURL*)url options:(NSDictionary<NSString*, id>*)options {
    [super application:app openURL:url options:options];
    [iOSGameLoader application:app openURL:url options:options];
    return  YES;
}

- (BOOL)application:(UIApplication*)application willFinishLaunchingWithOptions:(NSDictionary*)launchOptions {
    [super application:application willFinishLaunchingWithOptions:launchOptions];
    [iOSGameLoader application:application willFinishLaunchingWithOptions:launchOptions];
    return YES;
}

- (BOOL)application:(UIApplication *)application continueUserActivity:(NSUserActivity *)userActivity restorationHandler:(void (^)(NSArray<id<UIUserActivityRestoring>> * _Nullable))restorationHandler {
    [super application:application continueUserActivity:userActivity restorationHandler:restorationHandler];
    return [iOSGameLoader application:application continueUserActivity:userActivity restorationHandler:restorationHandler];
}

@end
