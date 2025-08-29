#if !UNITY_EDITOR && UNITY_ANDROID

using System;
using System.Text;
#if SHINE_SDK_APPSFLYER
using AppsFlyerSDK;
#endif
using LitJson;
using ShineEngine;
using UnityEngine;


public class GPIAPSDK : AIAPSDK
{
    /// <summary>
    /// activity 上下文
    /// </summary>
    private static AndroidJavaObject currentActivity;

    /// <summary>
    /// BillingHelper 上下文
    /// </summary>
    private static AndroidJavaObject billingHelper;

    public override void initSDK()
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

        AndroidJavaClass unityPlayer = new AndroidJavaClass("com.unity3d.player.UnityPlayer");
        currentActivity = unityPlayer.GetStatic<AndroidJavaObject>("currentActivity");
        billingHelper = new AndroidJavaClass("com.cljd.googleplaylib.BillingHelper");
        billingHelper.CallStatic("initSDK", currentActivity, new AndoridInterface(((bool b) =>
        {
            Ctrl.log("[IAP.Unity] 初始化结果：" + b);
            if (_pruductsData == null || _pruductsData.productDict == null || _pruductsData.productDict.length() == 0)
            {
                requestProductsWithCompletion(sList, "inapp", data =>
                {
                    _pruductsData = data;
                    queryPurchasesAsync("inapp");
                    TimeDriver.instance.setInterval((dt) => { queryPurchasesAsync("inapp"); }, 60 * 1000);
                });
            }
        })), new AndoridInterface(((string purchass) =>
        {
            Ctrl.log("[IAP.Unity] 交易信息：" + purchass);
            PurchassResultData purchassResultData = JsonMapper.ToObject<PurchassResultData>(purchass);
            Ctrl.log("[IAP.Unity] 订单状态：(0-未指定完成状态，1-购买完成，2-代办状态)" + purchassResultData.orderState);

            TransactionSucessData _transactionSucessData = new TransactionSucessData()
            {
                productId = purchassResultData.skus[0],
                transactionId = purchassResultData.orderID,
                transactionToken = purchassResultData.token
            };

            if (purchassResultData.orderState == EnumPurchassState.PURCHASED)
            {
                CLHttpServerRequest.requestOrderVerifyData(new CLOrderVerifyRequestData()
                {
                    orderId = purchassResultData.orderID,
                    productId = purchassResultData.skus[0],
                    packageName = Application.identifier,
                    platform = 1,
                    receipt = purchassResultData.token,
                    type = 0
                }, (resultData) =>
                {
                    //0成功 1失败
                    if (resultData.orderId == purchassResultData.orderID && resultData.state == 0)
                    {
                        Ctrl.log("[IAP.Unity] 服务器校验成功，商品ID: " + purchassResultData.skus[0]);
                        //确认订单完成
                        consumePurchaseAsync(false, purchassResultData.token, (resultData) =>
                        {
                            _transactionSucessData.code = resultData.code;
                            _transactionSucessData.message = resultData.message;
                            onBuyProductFinish(_transactionSucessData);
                        });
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

                        _transactionSucessData.code = resultData.state;
                        _transactionSucessData.message = "订单校验失败";
                        onBuyProductFinish(_transactionSucessData);
                        Ctrl.log("[IAP.Unity] 校验token 服务器校验失败： " + JsonMapper.ToJson(_transactionSucessData));
                    }
                }, (errorInfo) =>
                {
                    Ctrl.log("[IAP.Unity] 校验token 服务器返回错误：" + errorInfo);
                    _transactionSucessData.code = -1;
                    _transactionSucessData.message = errorInfo;
                    onBuyProductFinish(_transactionSucessData);
                });
            }
        })));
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

    /// <summary>
    /// 请求商店可销售产品信息
    /// </summary>
    private void requestProductsWithCompletion(SList<string> productIDs, string productType,
        Action<IAPPruductsData> call)
    {
        StringBuilder sb = StringBuilderPool.create();
        for (int index = 0; index < productIDs.length(); index++)
        {
            sb.Append(productIDs[index]);
            if (index < productIDs.length() - 1)
            {
                sb.Append(',');
            }
        }

        AndoridInterface tmpAction = new AndoridInterface((jsonData) =>
        {
            IAPPruductsData pruductsData = new IAPPruductsData();
            pruductsData.productDict = JsonMapper.ToObject<SMap<string, string>>(jsonData);
            call(pruductsData);
        });

        billingHelper.CallStatic("requestProductsWithCompletion", sb.ToString(), productType, tmpAction);
        StringBuilderPool.release(sb);
    }

    public override void buyProduct(string productID, Action<ResultData> callBack)
    {
        Ctrl.log("[IAP.Unity] buyProduct：start");
        AndoridInterface _callBack = new AndoridInterface((string jsonData) =>
        {
            var resultData = JsonMapper.ToObject<ResultData>(jsonData);
            Ctrl.log("[IAP.Unity] buyProduct: callBack -code:" + resultData.code + " message: " + resultData.message);
            callBack(resultData);
        });
        billingHelper.CallStatic("buyProduct", productID, _callBack);
    }

    public void queryPurchasesAsync(string productType)
    {
        Ctrl.log("[IAP.Unity] queryPurchasesAsync: start");
        AndoridInterface _callBack = new AndoridInterface((string jsonData) =>
        {
            var resultData = JsonMapper.ToObject<ResultData>(jsonData);
            Ctrl.log("[IAP.Unity] queryPurchasesAsync: callBack -code:" + resultData.code + " message: " +
                     resultData.message);
        });
        billingHelper.CallStatic("queryPurchasesAsync", productType);
    }

    public void consumePurchaseAsync(bool isAcknowledged, string token, Action<ResultData> callBack)
    {
        Ctrl.log("[IAP.Unity] consumePurchaseAsync: start");
        AndoridInterface _callBack = new AndoridInterface((string jsonData) =>
        {
            var resultData = JsonMapper.ToObject<ResultData>(jsonData);
            Ctrl.log("[IAP.Unity] consumePurchaseAsync: callBack -code:" + resultData.code + " message: " +
                     resultData.message);
            callBack(resultData);
        });
        billingHelper.CallStatic("consumePurchaseAsync", isAcknowledged, token, _callBack);
    }
}

#endif