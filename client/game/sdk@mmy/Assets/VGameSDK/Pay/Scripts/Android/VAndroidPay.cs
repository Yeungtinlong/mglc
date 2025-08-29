using UnityEngine;

#if UNITY_ANDROID

namespace ByteDance.Union
{
    public class VAndroidPay : VAbsPay
    {
        public override void Pay(string externalOrder)
        {
            var runnable = new AndroidJavaRunnable(() =>
            {
                try
                {
                    VAndroidPayObjectFactory.LG_SDK_PAY_SERVICE.Call("tryPay", externalOrder, new AndroidPayCallback());
                }
                catch
                {
                }
            });
            LGAndroidCoreObjectFactory.GetActivity().Call("runOnUiThread", runnable);
        }

        public override string GenerateOrderInfo(VOrderInfoForPay lgOrderInfoForPay)
        {
            return VAndroidPayObjectFactory.LG_SDK_PAY_SERVICE.Call<string>("generateSign", 
                lgOrderInfoForPay.open_id,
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
        
        public override void QueryPaySupport(long totalAmount)
        {
            var runnable = new AndroidJavaRunnable(() =>
            {
                try
                {
                    VAndroidPayObjectFactory.LG_SDK_PAY_SERVICE.Call("queryPaySupport", totalAmount, new AndroidPaySupportCallback());
                }
                catch
                {
                }
            });
            LGAndroidCoreObjectFactory.GetActivity().Call("runOnUiThread", runnable);
        }

        public override void Dispose()
        {
            
        }
        
        // 支付回调接口
        private sealed class AndroidPayCallback : AndroidJavaProxy
        {
            public AndroidPayCallback() : base(VAndroidPayObjectFactory.Interface_Pay_Callback)
            {
            }

            public void onPayResult(int error_code, string error_msg)
            {
                if (PayResultCallback != null)
                {
                    UnityDispatcher.PostTask(() =>
                    {
                        PayResultCallback.Invoke(error_code, error_msg);
                    });
                }
            }
            
        }
        
        // 查询是否支持支付回调
        private sealed class AndroidPaySupportCallback : AndroidJavaProxy
        {
            public AndroidPaySupportCallback() : base(VAndroidPayObjectFactory.Interface_Pay_Support_Callback)
            {
            }

            public void onResponse(int error_code, string error_msg)
            {
                if (QueryPaySupportCallback != null)
                {
                    UnityDispatcher.PostTask(() =>
                    {
                        QueryPaySupportCallback.Invoke(error_code == 0, error_code, error_msg);
                    });
                }
            }
            
        }
    }
}
#endif