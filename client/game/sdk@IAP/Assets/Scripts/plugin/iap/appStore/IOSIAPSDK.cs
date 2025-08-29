#if UNITY_IOS && !UNITY_EDITOR

using System;
using System.Runtime.InteropServices;
using System.Text;
using AOT;
#if SHINE_SDK_APPSFLYER
using AppsFlyerSDK;
#endif
using LitJson;
using ShineEngine;
using UnityEngine;

public class IOSIAPSDK : AIAPSDK
{
    private delegate void IAPCallBack(string jsonData);

    private static Action<IAPPruductsData> onRequestProductAction;
    private static Action<ResultData> onBuyProductAction;

    private int _requestCount = 0;

    private static IOSIAPSDK _iapsdk;

    [DllImport("__Internal")]
    private static extern void initSDK(IAPCallBack refreshProducts, IAPCallBack updateTransaction,
        IAPCallBack finishTransaction);

    [DllImport("__Internal")]
    private static extern void requestProductsWithCompletion(string products);

    [DllImport("__Internal")]
    private static extern void buyProduct(string productID, IAPCallBack callback);

    [DllImport("__Internal")]
    private static extern void finishTransaction(string productID);


    [MonoPInvokeCallback(typeof(IAPCallBack))]
    static void updateTransaction(string purchass)
    {
        ThreadControl.addMainFunc((() =>
        {
            Ctrl.log("[IAP.Unity] 交易状态更新回调：" + purchass);
            TransactionResultData purchassResultData = JsonMapper.ToObject<TransactionResultData>(purchass);
            if (purchassResultData.transactionState == SKPaymentTransactionState.SKPaymentTransactionStatePurchased)
            {
                CLOrderVerifyRequestData requestData = new CLOrderVerifyRequestData()
                {
                    orderId = purchassResultData.transactionIdentifier,
                    productId = purchassResultData.productIdentifier,
                    packageName = Application.identifier,
                    platform = 2, //2 : ios
                    receipt = purchassResultData.token,
                    type = 0
                };
                Ctrl.log("[IAP.Unity] 发起认证请求 " + JsonMapper.ToJson(requestData));
                
                TransactionSucessData _transactionSucessData = new TransactionSucessData()
                {
                    productId = purchassResultData.productIdentifier,
                    transactionId = purchassResultData.transactionIdentifier,
                    transactionToken = purchassResultData.token,
                };
                CLHttpServerRequest.requestOrderVerifyData(requestData, (resultData) =>
                {
                    Ctrl.log("[IAP.Unity] 服务器校验结果 : " + JsonMapper.ToJson(resultData));
                    if (resultData.orderId == purchassResultData.transactionIdentifier && resultData.state == 0)
                    {
                        Ctrl.log("[IAP.Unity] 向AppStore确认消费，商品ID: " + purchassResultData.transactionIdentifier);
                        //确认订单完成
                        _iapsdk._finishTransaction(purchassResultData);
                    }
                    else
                    {
                        if (resultData.state == 0)
                        {
                            _transactionSucessData.code = -1;
                            _transactionSucessData.message = "请求订单与结果订单不一致";
                        }
                        else
                        {
                            _transactionSucessData.code = resultData.state;
                            _transactionSucessData.message = "订单校验失败";
                        }
                        _iapsdk.onBuyProductFinish(_transactionSucessData);
                    }
                }, (errorInfo) =>
                {
                    Ctrl.log("[IAP.Unity] 服务器校验失败: " + errorInfo);
                    _transactionSucessData.code = -1;
                    _transactionSucessData.message = errorInfo;
                    _iapsdk.onBuyProductFinish(_transactionSucessData);
                });
            }
            else
            {
                Ctrl.log("[IAP.Unity] 暂未处理订单：" + JsonMapper.ToJson(purchassResultData));
            }
        }));
    }
    
    
    protected override void onBuyProductFinish(TransactionSucessData transactionSucessData)
    {
        base.onBuyProductFinish(transactionSucessData);
#if SHINE_SDK_APPSFLYER

        string price = "";
        if (GRechargeConfigEx.rechargeByProductDict.contains(transactionSucessData.productId))
        {
            price = GRechargeConfigEx.rechargeByProductDict[transactionSucessData.productId].USD.ToString();
        }
        else if (GRechargeConfigEx.rechargeLevelProductDict.contains(transactionSucessData.productId))
        {
            price = GRechargeConfigEx.rechargeLevelProductDict[transactionSucessData.productId].price;
        }
        else if (GConstant.tokenProductName.Equals(transactionSucessData.productId))
        {
            price = GConstant.tokenPrice;
        }
        else
        {
            return;
        }

        System.Collections.Generic.Dictionary<string, string> purchaseEvent = new
            System.Collections.Generic.Dictionary<string, string>();
        purchaseEvent.Add(AFInAppEvents.CURRENCY, "USD");
        purchaseEvent.Add(AFInAppEvents.REVENUE, price);
        purchaseEvent.Add(AFInAppEvents.QUANTITY, "1");
        purchaseEvent.Add(AFInAppEvents.CONTENT_TYPE, "category_a");
        AppsFlyer.sendEvent("af_purchase", purchaseEvent);
#endif
    }

    [MonoPInvokeCallback(typeof(IAPCallBack))]
    static void onRequestProducts(string jsonData)
    {
        ThreadControl.addMainFunc((() =>
        {
            Ctrl.log("[IAP.Unity] 获取销售列表回调 :" + jsonData);
            if (onRequestProductAction != null)
            {
                onRequestProductAction(JsonMapper.ToObject<IAPPruductsData>(jsonData));
                //返回数据
                onRequestProductAction = null;
            }
            else
            {
                Ctrl.errorLog("[IOSIAPSDK] 未设置可销售商品查询回调");
            }
        }));
    }

    [MonoPInvokeCallback(typeof(IAPCallBack))]
    static void onBuyProduct(string jsonData)
    {
        ThreadControl.addMainFunc((() =>
        {
            Ctrl.log("[IAP.Unity] 完成付费回调 :" + jsonData);
            if (onBuyProductAction != null)
            {
                onBuyProductAction(JsonMapper.ToObject<ResultData>(jsonData));
                //返回数据
                onBuyProductAction = null;
            }
            else
            {
                Ctrl.errorLog("[IOSIAPSDK] 未设置购买回调");
            }
        }));
    }

    [MonoPInvokeCallback(typeof(IAPCallBack))]
    static void onFinishTransaction(string jsonData)
    {
        ThreadControl.addMainFunc((() =>
        {
            Ctrl.log("[IAP.Unity] AppStore确认完成 :" + jsonData);
            TransactionResultData resultData = JsonMapper.ToObject<TransactionResultData>(jsonData);

            TransactionSucessData _transactionSucessData = new TransactionSucessData()
            {
                transactionId = resultData.transactionIdentifier,
                productId = resultData.productIdentifier,
                transactionToken = resultData.token
            };
            _iapsdk.onBuyProductFinish(_transactionSucessData);
        }));
    }

    public override void initSDK()
    {
        Ctrl.log("[IAP.Unity] initSDK");
        _iapsdk = this;
        initSDK(onRequestProducts, updateTransaction, onFinishTransaction);
        _requestProductsWithCompletion();
    }

    private void _requestProductsWithCompletion()
    {
        SList<string> sList = new SList<string>();
        sList.add("sprite.diamond.001");
        sList.add("sprite.diamond.002");
        sList.add("sprite.diamond.003");
        sList.add("sprite.diamond.004");
        sList.add("sprite.diamond.005");
        sList.add("sprite.diamond.006");

        sList.add("sprite.level.001");
        sList.add("sprite.level.003");
        sList.add("sprite.level.002");
        sList.add("sprite.level.004");
        sList.add("sprite.level.005");
        sList.add("sprite.level.006");
        sList.add("sprite.level.007");
        sList.add("sprite.level.008");
        sList.add("sprite.level.009");
        sList.add("sprite.level.010");
        sList.add("sprite.level.011");
        sList.add("sprite.level.012");
        sList.add("sprite.level.013");
        sList.add("sprite.level.014");
        sList.add("sprite.level.015");
        sList.add("sprite.level.016");

        sList.add("sprite.token.001");
        requestProductsWithCompletion(sList, (data =>
        {
            if (data == null || data.productDict == null || data.productDict.size() == 0)
            {
                // 没有请求到数据的情况下，请求次数越高间隔越长，最长1分钟一次
                _requestCount++;
                if (_requestCount > 20)
                {
                    _requestCount = 20;
                }

                Ctrl.log("[IAP.Unity] 无可销售商品，稍后继续请求..." + 3000 * _requestCount + "ms");
                TimeDriver.instance.setTimeOut(_requestProductsWithCompletion, 3000 * _requestCount);
            }
            else
            {
                _pruductsData = data;
                Ctrl.log("[IAP.Unity] 可销售商品信息：" + data);
            }
        }));
    }

    private void requestProductsWithCompletion(SList<string> products, Action<IAPPruductsData> callBack)
    {
        onRequestProductAction += callBack;

        StringBuilder sb = StringBuilderPool.create();

        for (int index = 0; index < products.length(); index++)
        {
            sb.Append(products[index]);
            if (index < products.length() - 1)
            {
                sb.Append(',');
            }
        }

        requestProductsWithCompletion(sb.ToString());
        StringBuilderPool.release(sb);
    }

    public override void buyProduct(string productID, Action<ResultData> callBack)
    {
        onBuyProductAction += callBack;
        buyProduct(productID, onBuyProduct);
    }

    private void _finishTransaction(TransactionResultData data)
    {
        finishTransaction(data.transactionIdentifier);
    }
}

#endif