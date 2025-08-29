#import "IAPShare.h"

#if ! __has_feature(objc_arc)
#error You need to either convert your project to ARC or add the -fobjc-arc compiler flag to IAPShare.m.
#endif

@implementation IAPShare
@synthesize iap= _iap;

+ (IAPShare *) sharedHelper {
    static IAPShare * _sharedHelper = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        _sharedHelper = [[IAPShare alloc] init];
        _sharedHelper.iap = nil;
    });
    return _sharedHelper;
}

@end
