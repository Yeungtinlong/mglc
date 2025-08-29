package com.cljd.googleplaylib;


import android.app.Activity;
import android.os.Handler;
import android.util.Log;

import androidx.annotation.NonNull;

import com.android.billingclient.api.AcknowledgePurchaseParams;
import com.android.billingclient.api.AcknowledgePurchaseResponseListener;
import com.android.billingclient.api.BillingClient;
import com.android.billingclient.api.BillingClientStateListener;
import com.android.billingclient.api.BillingFlowParams;
import com.android.billingclient.api.BillingResult;
import com.android.billingclient.api.ConsumeParams;
import com.android.billingclient.api.ConsumeResponseListener;
import com.android.billingclient.api.Purchase;
import com.android.billingclient.api.PurchasesResponseListener;
import com.android.billingclient.api.SkuDetails;
import com.android.billingclient.api.SkuDetailsParams;
import com.android.billingclient.api.SkuDetailsResponseListener;
import com.cljd.googleplaylib.data.PurchaseResultData;
import com.cljd.googleplaylib.data.ResultData;
import com.google.gson.Gson;

import org.json.JSONArray;
import org.json.JSONObject;

import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.function.BiConsumer;

public class BillingHelper {

    private static String TAG = "BillingHelper";

    //支付客户端对象
    private static BillingClient billingClient = null;
    private static Activity _activity;
    private static IBillingHelper _purchaseEvent;
    private static IBillingHelper _billingResponseEvent;

    private static Map<String, SkuDetails> skuDetailsMap = new HashMap<>();

    //是否连接google成功
    private static boolean isConnectGoogle = false;

    /**
     * 初始化sdk
     *
     * @param activity
     * @param helper
     */
    public static void initSDK(Activity activity, IBillingHelper helper, IBillingHelper purchaseEvent) {

        _activity = activity;
        _purchaseEvent = purchaseEvent;
        //开始连接谷歌服务器
        if (billingClient == null) {
            billingClient = BillingClient.newBuilder(_activity)
                    .setListener((billingResult, list) -> {

                        if (_billingResponseEvent != null) {
                            _billingResponseEvent.onStringCallBack(ResultData.createJsonWithBillingResponseCode(billingResult.getResponseCode()));
                            _billingResponseEvent = null;
                        }

                        if (list != null) {
                            for (Purchase purchase : list) {
                                _handlePurchase(purchase);
                            }
                        }
                    })
                    .enablePendingPurchases()
                    .build();
        }

        _initSDK(helper);
    }

    /**
     * 购买成功的产品处理
     *
     * @param purchase
     */
    private static void _handlePurchase(Purchase purchase) {

        //发送订单状态变化到c#端
        PurchaseResultData purchaseResultData = new PurchaseResultData(0, "OK");
        purchaseResultData.orderID = purchase.getOrderId();
        purchaseResultData.token = purchase.getPurchaseToken();
        purchaseResultData.skus = purchase.getSkus().toArray(new String[0]);
        purchaseResultData.orderState = purchase.getPurchaseState();
        _purchaseEvent.onStringCallBack(new Gson().toJson(purchaseResultData));
    }

    /**
     * 初始化sdk
     */
    private static void _initSDK(IBillingHelper helper) {
        //开始连接
        billingClient.startConnection(new BillingClientStateListener() {
            @Override
            public void onBillingServiceDisconnected() {
                isConnectGoogle = false;
                new Handler().postDelayed(() -> _initSDK(helper), 1000);
            }

            @Override
            public void onBillingSetupFinished(BillingResult billingResult) {
                isConnectGoogle = billingResult.getResponseCode() == BillingClient.BillingResponseCode.OK;
                if (billingResult.getResponseCode() == BillingClient.BillingResponseCode.OK) {
                    Log.d(TAG, "[IAP] 初始化成功！");
                    helper.onBoolCallBack(true);
                } else {
                    Log.d(TAG, "[IAP] 初始化失败，开始重试 code:" + billingResult.getResponseCode() + " msg:" + billingResult.getDebugMessage());
                    helper.onBoolCallBack(false);
                    new Handler().postDelayed(() -> _initSDK(helper), 2000);
                }

            }
        });
    }

    /**
     * 请求所有商品信息
     * String INAPP = "inapp";
     * String SUBS = "subs";
     *
     * @param productIDs
     */
    public static void requestProductsWithCompletion(String productIDs, String productType, IBillingHelper helper) {

        if (skuDetailsMap.size() != 0) {
            Map<String, String> mapData = new HashMap<String, String>();
            for (SkuDetails sku : skuDetailsMap.values()) {
                mapData.put(sku.getSku(), sku.getPrice());
            }
            String findRessult = new Gson().toJson(mapData);
            Log.d(TAG, "[IAP] 查询可销售商品: " + findRessult);
            helper.onStringCallBack(findRessult);
            return;
        }

        if (!isConnectGoogle) {
            Log.d(TAG, "[IAP] 查询可销售商品 IAP未初始化，请稍后再试...");
            helper.onStringCallBack(("{}"));
            return;
        }

        List<String> productIDList = Arrays.asList(productIDs.split(","));
        SkuDetailsParams.Builder params = SkuDetailsParams.newBuilder();
        params.setSkusList(productIDList).setType(productType);
        Map<String, String> mapData = new HashMap<String, String>();
        billingClient.querySkuDetailsAsync(params.build(), new SkuDetailsResponseListener() {
            @Override
            public void onSkuDetailsResponse(BillingResult billingResult, List<SkuDetails> list) {
                Log.d(TAG, "[IAP] 查询可销售商品 code: " + billingResult.getResponseCode());
                Log.d(TAG, "[IAP] 查询可销售商品 msg: " + billingResult.getDebugMessage());
                if (billingResult.getResponseCode() == BillingClient.BillingResponseCode.OK && list != null) {
                    if (list != null) {
                        for (SkuDetails sku : list) {
                            mapData.put(sku.getSku(), sku.getPrice());
                            skuDetailsMap.put(sku.getSku(), sku);
                        }
                    }
                }
                String findRessult = new Gson().toJson(mapData);
                Log.d(TAG, "[IAP] 查询可销售商品: " + findRessult);
                helper.onStringCallBack(findRessult);
            }
        });
    }

    /**
     * 购买商品
     *
     * @param productID
     * @param callback
     */
    public static void buyProduct(String productID, IBillingHelper callback) {
        if (!isConnectGoogle) {
            Log.d(TAG, "[IAP] 购买商品失败 IAP未初始化，请稍后再试...");
            callback.onStringCallBack(new Gson().toJson(new ResultData(-1, "billingClient not init")));
            return;
        }
        _activity.runOnUiThread(() -> {
            Log.d(TAG, "[IAP] 开始购买 productID：" + productID);
            SkuDetails skuDetails = skuDetailsMap.get(productID);
            if (skuDetails == null) {
                Log.d(TAG, "[IAP] 找不到商品 productID：" + productID);
                callback.onStringCallBack(new Gson().toJson(new ResultData(-1, "not found productId:" + productID)));
                return;
            }

            BillingFlowParams billingFlowParams = BillingFlowParams.newBuilder()
                    .setSkuDetails(skuDetails)
                    .build();
            BillingResult billingResult = billingClient.launchBillingFlow(_activity, billingFlowParams);
            if (billingResult.getResponseCode() == BillingClient.BillingResponseCode.OK) {
                _billingResponseEvent = callback;
            }
            else{
                callback.onStringCallBack(ResultData.createJsonWithBillingResponseCode(billingResult.getResponseCode()));
            }
        });
    }

    /**
     * 开放接口 - 获取交易中订单
     * String INAPP = "inapp";
     * String SUBS = "subs";
     */
    public static void queryPurchasesAsync(String productType) {
        if (!isConnectGoogle) {
            Log.d(TAG, "[IAP] 获取交易中订单 IAP未初始化，请稍后再试...");
            return;
        }
        _activity.runOnUiThread(() -> billingClient.queryPurchasesAsync(productType, (billingResult, list) -> {
            if (list != null) {
                for (Purchase purchase : list) {
                    _handlePurchase(purchase);
                }
            }
        }));
    }

    /**
     * 开放接口 - 确认完成订单信息
     */
    public static void consumePurchaseAsync(boolean isAcknowledged, String token, IBillingHelper callBack) {
        if (!isConnectGoogle) {
            Log.d(TAG, "[IAP] 获取交易中订单 IAP未初始化，请稍后再试...");
            callBack.onStringCallBack(new Gson().toJson(new ResultData(-1, "内购未初始化")));
            return;
        }
        _activity.runOnUiThread(() -> {
            if (isAcknowledged) {
                // 非消耗型商品确认
                AcknowledgePurchaseParams acknowledgePurchaseParams = AcknowledgePurchaseParams.newBuilder()
                        .setPurchaseToken(token)
                        .build();
                billingClient.acknowledgePurchase(acknowledgePurchaseParams, new AcknowledgePurchaseResponseListener() {
                    @Override
                    public void onAcknowledgePurchaseResponse(@NonNull BillingResult billingResult) {
                        callBack.onStringCallBack(new Gson().toJson(new ResultData(billingResult.getResponseCode(), billingResult.getDebugMessage())));
                    }
                });
            } else {
                //消耗性确认
                ConsumeParams consumeParams = ConsumeParams.newBuilder()
                        .setPurchaseToken(token)
                        .build();
                billingClient.consumeAsync(consumeParams, new ConsumeResponseListener() {
                    @Override
                    public void onConsumeResponse(BillingResult billingResult, String purchaseToken) {
                        callBack.onStringCallBack(new Gson().toJson(new ResultData(billingResult.getResponseCode(), billingResult.getDebugMessage())));
                    }
                });
            }
        });
    }
}