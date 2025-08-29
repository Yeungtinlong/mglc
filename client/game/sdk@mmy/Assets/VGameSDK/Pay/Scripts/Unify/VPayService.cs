using System;

namespace ByteDance.Union
{
    public class VPayService : Singeton<VPayService>
    {
        private VAbsPay _lgAbsPay;

        public VPayService()
        {
#if UNITY_EDITOR
            this._lgAbsPay = new VEditorPay();
#elif UNITY_ANDROID
            _lgAbsPay = new VAndroidPay();
#elif UNITY_IOS
            this._lgAbsPay = new VEditorPay();
#endif
        }

        /// <summary>
        /// 支付.
        /// </summary>
        /// <param name="externalOrder">外部订单信息.</param>
        public void Pay(string externalOrder)
        {
            if (this._lgAbsPay != null)
            {
                this._lgAbsPay.Pay(externalOrder);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// 生成订单信息.
        /// </summary>
        /// <param name="lgOrderInfoForPay">订单参数拼接类.</param>
        /// <returns>生成支付所需要的订单信息 该方法只是方便CP使用 CP当然也可以自己拼.</returns>
        public string GenerateOrderInfo(VOrderInfoForPay lgOrderInfoForPay)
        {
            if (this._lgAbsPay != null)
            {
                return this._lgAbsPay.GenerateOrderInfo(lgOrderInfoForPay);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// 查询是否支持支付.
        /// </summary>
        /// <param name="totalAmount">查询给定的金额是否支持继续支付（如果给定的金额超过了可支付的限制 那么就不能继续支付.</param>
        public void QueryPaySupport(long totalAmount)
        {
            if (this._lgAbsPay != null)
            {
                this._lgAbsPay.QueryPaySupport(totalAmount);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        public void Dispose()
        {
            if (this._lgAbsPay != null)
            {
                this._lgAbsPay.Dispose();
            }
            else
            {
                throw new NotImplementedException();
            }
        }
    }
}