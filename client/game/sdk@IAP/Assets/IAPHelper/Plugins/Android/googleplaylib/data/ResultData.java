package com.cljd.googleplaylib.data;

import com.android.billingclient.api.BillingClient;
import com.google.gson.Gson;

/**
 * 返回结果
 */
public class ResultData {
    public int code;
    public String message;

    public ResultData(int code, String message) {
        this.code = code;
        this.message = message;
    }

    public static String createJsonWithBillingResponseCode(int code) {
        return new Gson().toJson(createWithBillingResponseCode(code));
    }

    public static ResultData createWithBillingResponseCode(int code) {

        String message = "";
        switch (code) {
            case BillingClient.BillingResponseCode.BILLING_UNAVAILABLE:
                message = "Billing API version is not supported for the type requested.";
                break;

            case BillingClient.BillingResponseCode.DEVELOPER_ERROR:
                message = "Invalid arguments provided to the API.";
                break;

            case BillingClient.BillingResponseCode.ERROR:
                message = "Fatal error during the API action.";
                break;

            case BillingClient.BillingResponseCode.FEATURE_NOT_SUPPORTED:
                message = "Requested feature is not supported by Play Store on the current device.";
                break;

            case BillingClient.BillingResponseCode.ITEM_ALREADY_OWNED:
                message = "Failure to purchase since item is already owned.";
                break;

            case BillingClient.BillingResponseCode.ITEM_NOT_OWNED:
                message = "Failure to consume since item is not owned.";
                break;

            case BillingClient.BillingResponseCode.ITEM_UNAVAILABLE:
                message = "Requested product is not available for purchase.";
                break;

            case BillingClient.BillingResponseCode.OK:
                message = "Success.";
                break;

            case BillingClient.BillingResponseCode.SERVICE_DISCONNECTED:
                message = "Play Store service is not connected now - potentially transient state.";
                break;

            case BillingClient.BillingResponseCode.SERVICE_TIMEOUT:
                message = "The request has reached the maximum timeout before Google Play responds.";
                break;

            case BillingClient.BillingResponseCode.SERVICE_UNAVAILABLE:
                message = "Network connection is down.";
                break;

            case BillingClient.BillingResponseCode.USER_CANCELED:
                message = "User pressed back or canceled a dialog.";
                break;
        }

        return new ResultData(code, message);
    }
}
