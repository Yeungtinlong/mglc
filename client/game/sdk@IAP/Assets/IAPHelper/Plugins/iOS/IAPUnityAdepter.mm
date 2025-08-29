#import "IAPShare.h"
#import "JSTools.h"
#ifdef __cplusplus
extern "C" {
#endif

typedef void (*onCShapCallBack)(const char *msg);  // 定义函数指针

NSString* _productId = nil;
onCShapCallBack _paymentCallBack = nil;

/**
 * 请求可销售产品信息
 * @param callback 返回可销售产品json格式对象
 */
void requestProductsWithCompletion(const char* productCStr) {
    NSLog(@"[IOS] 获取可销售信息 productCStr:%s",productCStr);
    NSString* productStr = [NSString stringWithCString:productCStr encoding:NSASCIIStringEncoding];
    NSSet* setData = [[NSSet alloc] initWithArray:[productStr componentsSeparatedByString:@","]];
    [IAPShare.sharedHelper.iap requestProductsWithCompletion:setData];
}

/**
 发起支付
 */
void buyProduct(const char* productID, onCShapCallBack callBack){
    NSLog(@"[IOS] 开始支付 productID:%s",productID);
    NSArray* array = IAPShare.sharedHelper.iap.products;
    SKProduct * tmpProduct = NULL;
    NSString* productStr = [[NSString alloc] initWithCString:productID encoding:NSASCIIStringEncoding];
    for (int i = 0; i < array.count; ++i) {
        SKProduct * skProduct = array[i];
        if([skProduct.productIdentifier isEqualToString:productStr]){
            tmpProduct = skProduct;
            break;
        }
    }
    
    NSMutableDictionary *infoDic = [NSMutableDictionary dictionary];
    
    if(tmpProduct != nil){
        if([IAPShare.sharedHelper.iap buyProduct:tmpProduct] == nil){
            [infoDic setObject:@(-1) forKey:@"code"];
            [infoDic setObject:@"无法购买商品" forKey:@"message"];
            const char* cstring = convertToCString(infoDic);
            callBack(convertToCString(infoDic));
        }
        else{
            _productId = productStr;
            _paymentCallBack =callBack;
        }
    }
    else
    {
        [infoDic setObject:@(-1) forKey:@"code"];
        [infoDic setObject:@"没有可购买商品" forKey:@"message"];
        const char* cstring = convertToCString(infoDic);
        callBack(convertToCString(infoDic));
    }
}

/**
 序列化订单信息
 */
const char* transactionStr(SKPaymentTransaction* transcation){
    NSMutableDictionary *tmpDict = [NSMutableDictionary dictionary];
    [tmpDict setObject:transcation.payment.productIdentifier forKey:@"productIdentifier"];
    [tmpDict setObject:@(transcation.transactionState) forKey:@"transactionState"];
    if(transcation.transactionState == SKPaymentTransactionStatePurchased){
        NSString *receiptBase64 = [transcation.transactionReceipt base64EncodedStringWithOptions:NSDataBase64EncodingEndLineWithLineFeed];
        [tmpDict setObject:receiptBase64 forKey:@"token"];
    }
    if(transcation.transactionIdentifier != nil){
        [tmpDict setObject:transcation.transactionIdentifier forKey:@"transactionIdentifier"];
    }
    return convertToCString(tmpDict);
}

/**
 初始化SDK
 */
void initSDK(onCShapCallBack updateProducts,onCShapCallBack updateTransaction,onCShapCallBack finishTransaction){
    NSLog(@"[IAP] 初始化SDK");
    IAPShare.sharedHelper.iap = [[IAPHelper alloc] initHelper:^(SKProductsRequest *request, SKProductsResponse *response) {
        //生成客户端需要格式 (c# IAPPruductsData)
        NSMutableDictionary *infoDic = [NSMutableDictionary dictionary];
        for (SKProduct *skPt in response.products) {
            [infoDic setObject:[IAPShare.sharedHelper.iap getLocalePrice:skPt] forKey:[skPt productIdentifier]];
            NSLocale *nl = [skPt priceLocale];
            NSLog(@"价格-%@-%@", skPt.productIdentifier, skPt.price);
        }
        NSDictionary *dict = @{@"productDict": infoDic};
        const char* value = convertToCString(dict);
        updateProducts(value);
        
        //测试模式
        for (int i = 0; i < response.products.count; ++i) {
            SKProduct * skProduct = response.products[i];
            NSLog(@"[IOS] 获取商品信息结果：%@ -- %@",skProduct.productIdentifier,skProduct.priceLocale);
        }
    } updateTranscation:^(SKPaymentTransaction* transcation){
        NSLog(@"value %@",(transcation.transactionState != SKPaymentTransactionStatePurchasing)?@"true":@"false" );
        NSLog(@"value %@",(transcation.payment.productIdentifier == _productId)?@"true":@"false" );
        if(transcation.transactionState != SKPaymentTransactionStatePurchasing && _productId != nil && [transcation.payment.productIdentifier isEqualToString: _productId] && _paymentCallBack != nil){
            NSMutableDictionary *infoDic = [[NSMutableDictionary dictionary] init];
            [infoDic setObject:@(transcation.transactionState - 1) forKey:@"code"];
            if(transcation.transactionState == SKPaymentTransactionStateFailed){
                [infoDic setObject:@"Transaction was cancelled or failed" forKey:@"message"];
            }
            _paymentCallBack(convertToCString(infoDic));
            _paymentCallBack = nil;
            _productId = nil;
        }
        updateTransaction(transactionStr(transcation));
    } finishTransaction:^(SKPaymentTransaction* transcation){
        finishTransaction(transactionStr(transcation));
    }];
}

/**
 确认完成订单
 */
void finishTransaction(const char* transactionIdentifier){
    [IAPShare.sharedHelper.iap finishTransaction:transactionIdentifier];
}

#ifdef __cplusplus
}
#endif

#pragma clang diagnostic pop
