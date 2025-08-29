using UnityEngine;
#if UNITY_ANDROID

namespace ByteDance.Union
{
    public class VAndroidNoAccountPay : VAbsNoAccountPay
    {
        public override void PayNoAccount(string externalOrder)
        {
            var runnable = new AndroidJavaRunnable(() =>
            {
                try
                {
                    VAndroidPayNoAccountObjectFactory.LG_SDK_PAY_NO_ACCOUNT_SERVICE.Call("tryPayNoAccount", externalOrder, new AndroidPayCallback());
                }
                catch
                {
                }
            });
            LGAndroidCoreObjectFactory.GetActivity().Call("runOnUiThread", runnable);
        }

        public override string GenerateNoAccountOrderInfo(VOrderInfoForNoAccountPay lgOrderInfoForPay)
        {
            return VAndroidPayNoAccountObjectFactory.LG_SDK_PAY_NO_ACCOUNT_SERVICE.Call<string>("generateSignNoAccount",
                lgOrderInfoForPay.cp_user_id,
                lgOrderInfoForPay.order_no,
                lgOrderInfoForPay.subject,
                lgOrderInfoForPay.total_amount,
                lgOrderInfoForPay.notify_url,
                lgOrderInfoForPay.product_id,
                lgOrderInfoForPay.body,
                lgOrderInfoForPay.trade_time,
                lgOrderInfoForPay.valid_time,
                lgOrderInfoForPay.custom_callback_info,
                lgOrderInfoForPay.sign_type);
        }

        public override void Dispose()
        {
        }

        // 支付回调接口
        private sealed class AndroidPayCallback : AndroidJavaProxy
        {
            public AndroidPayCallback() : base(VAndroidPayNoAccountObjectFactory.Interface_Pay_No_Account_Callback)
            {
            }

            public void onPayResult(int error_code, string error_msg)
            {
                if (PayNoAccountResultCallback != null)
                {
                    UnityDispatcher.PostTask(() => { PayNoAccountResultCallback.Invoke(error_code, error_msg); });
                }
            }
        }
    }
}
#endif