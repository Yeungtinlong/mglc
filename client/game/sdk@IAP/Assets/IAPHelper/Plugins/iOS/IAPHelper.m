#import "IAPHelper.h"
#import "NSString+Base64.h"
#import "SFHFKeychainUtils.h"

#if ! __has_feature(objc_arc)
#error You need to either convert your project to ARC or add the -fobjc-arc compiler flag to IAPHelper.m.
#endif


@interface IAPHelper()
@property (nonatomic,copy) IAPProductsResponseBlock requestProductsBlock;
@property (nonatomic,copy) IAPUpdateTranscationBlock updateTranscationBlock;
@property (nonatomic,copy) IAPFinishTransactionBlock onFinishTransaction;
@property (nonatomic,copy) resoreProductsCompleteResponseBlock restoreCompletedBlock;

@end

@implementation IAPHelper

- (id)initHelper:(IAPProductsResponseBlock)onUpdateProducts updateTranscation:(IAPUpdateTranscationBlock)onUpdateTranscation finishTransaction:(IAPFinishTransactionBlock)onFinishTransaction {
    if ((self = [super init])) {
        self.waitFinishProductDict = [[NSMutableDictionary alloc] initWithCapacity:0];
        self.updateTranscationBlock = onUpdateTranscation;
        self.onFinishTransaction = onFinishTransaction;
        self.requestProductsBlock = onUpdateProducts;
        if ([SKPaymentQueue defaultQueue]) {
            [[SKPaymentQueue defaultQueue] addTransactionObserver:self];
        }
    }
    return self;
}

- (void)dealloc
{
    if ([SKPaymentQueue defaultQueue]) {
        [[SKPaymentQueue defaultQueue] removeTransactionObserver:self];
    }
}

- (void)requestProductsWithCompletion:(NSSet *)productIdentifiers {
    
    _productIdentifiers = productIdentifiers;
    self.request = [[SKProductsRequest alloc] initWithProductIdentifiers:_productIdentifiers];
    _request.delegate = self;
    [_request start];
    
}

- (void)productsRequest:(SKProductsRequest *)request didReceiveResponse:(SKProductsResponse *)response {
    
    self.products = response.products;
    self.request = nil;

    if(_requestProductsBlock) {
        _requestProductsBlock (request,response);
    }

}

- (void)paymentQueue:(SKPaymentQueue *)queue updatedTransactions:(NSArray *)transactions
{
    
    
    for (SKPaymentTransaction *transaction in transactions)
    {
        switch (transaction.transactionState)
        {
            case SKPaymentTransactionStatePurchased:
                [self.waitFinishProductDict setValue:transaction forKey:transaction.transactionIdentifier];
                break;
            case SKPaymentTransactionStateFailed:

                break;
            case SKPaymentTransactionStateRestored:
                [self.waitFinishProductDict setValue:transaction forKey:transaction.transactionIdentifier];
            default:
                break;
        }
        _updateTranscationBlock(transaction);
    }
}

- (SKPayment*)buyProduct:(SKProduct *)productIdentifier {
    SKPayment *payment = [SKPayment paymentWithProduct:productIdentifier];
    if ([SKPaymentQueue defaultQueue]) {
        [[SKPaymentQueue defaultQueue] addPayment:payment];
        return payment;
    }
    return nil;
}

- (void)finishTransaction:(const char* )transactionIdentifier {
    if ([SKPaymentQueue defaultQueue]) {
        NSString *string = [[NSString alloc] initWithUTF8String:transactionIdentifier];
        SKPaymentTransaction* transaction = [self.waitFinishProductDict valueForKey:string];
        if(transaction != nil){
            [[SKPaymentQueue defaultQueue] finishTransaction: transaction];
        }
        else{
            NSLog(@"找不到需要完成的订单");
        }
    }
}

/**
    删除一个交易回调
 */
- (void)paymentQueue:(SKPaymentQueue *)queue removedTransactions:(NSArray *)transactions API_AVAILABLE(ios(3.0), macos(10.7), watchos(6.2)) {
    
    for (SKPaymentTransaction *transaction in transactions) {
        self.onFinishTransaction(transaction);
        [self.waitFinishProductDict removeObjectForKey:transaction.transactionIdentifier];
    }
}

-(void)restoreProductsWithCompletion:(resoreProductsCompleteResponseBlock)completion {
    
    self.restoreCompletedBlock = completion;
    if ([SKPaymentQueue defaultQueue]) {
        [[SKPaymentQueue defaultQueue] restoreCompletedTransactions];
    }
    else {
        NSLog(@"Cannot get the default Queue");
    }
}

- (void)paymentQueue:(SKPaymentQueue *)queue restoreCompletedTransactionsFailedWithError:(NSError *)error {
    
    NSLog(@"Transaction error: %@ %ld", error.localizedDescription,(long)error.code);
    if(_restoreCompletedBlock) {
        _restoreCompletedBlock(queue,error);
    }
}

- (void)paymentQueueRestoreCompletedTransactionsFinished:(SKPaymentQueue *)queue {
    
    for (SKPaymentTransaction *transaction in queue.transactions)
    {
        switch (transaction.transactionState)
        {
            case SKPaymentTransactionStateRestored:
            {
                 
            }
            default:
                break;
        }
    }
    
    if(_restoreCompletedBlock) {
        _restoreCompletedBlock(queue,nil);
    }

}

- (NSString *)getLocalePrice:(SKProduct *)product {
    if (product) {
        NSNumberFormatter *formatter = [[NSNumberFormatter alloc] init];
        [formatter setFormatterBehavior:NSNumberFormatterBehavior10_4];
        [formatter setNumberStyle:NSNumberFormatterCurrencyStyle];
        [formatter setLocale:product.priceLocale];
        
        return [formatter stringFromNumber:product.price];
    }
    return @"";
    
    
}
@end
