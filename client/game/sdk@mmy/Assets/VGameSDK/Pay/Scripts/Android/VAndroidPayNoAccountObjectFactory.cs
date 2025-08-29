#if UNITY_ANDROID

using UnityEngine;

namespace ByteDance.Union
{
    public class VAndroidPayNoAccountObjectFactory
    {
        // 支付服务实现
        public static readonly AndroidJavaObject LG_SDK_PAY_NO_ACCOUNT_SERVICE = new AndroidJavaClass("com.ss.union.game.sdk.v.pay.VGamePay")
            .CallStatic<AndroidJavaObject>("getPayNoAccountService");

        // 支付回调
        public const string Interface_Pay_No_Account_Callback = "com.ss.union.game.sdk.pay.callback.LGPayCallback";

        // 查询是否支持支付回调
        //public const string Interface_Pay_Support_Callback = "com.ss.union.game.sdk.pay.callback.LGPaySupportCallback";

    }
}
#endif