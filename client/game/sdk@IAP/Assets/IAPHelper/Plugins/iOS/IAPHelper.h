#import <Foundation/Foundation.h>
#import "StoreKit/StoreKit.h"


typedef void (^IAPProductsResponseBlock)(SKProductsRequest* request , SKProductsResponse* response);

typedef void (^IAPUpdateTranscationBlock)(SKPaymentTransaction* transcation);

typedef void (^IAPFinishTransactionBlock)(SKPaymentTransaction* transcation);

typedef void (^resoreProductsCompleteResponseBlock) (SKPaymentQueue* payment,NSError* error);

@interface IAPHelper : NSObject <SKProductsRequestDelegate, SKPaymentTransactionObserver>

@property (nonatomic,strong) NSSet *productIdentifiers;
@property (nonatomic,strong) NSArray * products;
@property (nonatomic,strong) SKProductsRequest *request;
@property (strong) NSMutableDictionary * _Nullable waitFinishProductDict;
@property (nonatomic) BOOL production;

//初始化
- (id)initHelper:(IAPProductsResponseBlock)onUpdateProducts updateTranscation:(IAPUpdateTranscationBlock)onUpdateTranscation finishTransaction:(IAPFinishTransactionBlock)onFinishTransaction;

//获取可销售订单
- (void)requestProductsWithCompletion:(NSSet *)productIdentifiers;

//发起购买
- (SKPayment*)buyProduct:(SKProduct *)productIdentifier;

//完成交易
- (void)finishTransaction:(const char* )transactionIdentifier;

//删除交易回调
- (void)paymentQueue:(SKPaymentQueue *)queue removedTransactions:(NSArray *)transactions API_AVAILABLE(ios(3.0), macos(10.7), watchos(6.2));

//restore Products
- (void)restoreProductsWithCompletion:(resoreProductsCompleteResponseBlock)completion;

//Get The Price with local currency
- (NSString *)getLocalePrice:(SKProduct *)product;

@end
