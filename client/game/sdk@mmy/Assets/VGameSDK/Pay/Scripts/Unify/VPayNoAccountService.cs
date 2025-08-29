using System;

namespace ByteDance.Union
{
    public class VPayNoAccountService: Singeton<VPayNoAccountService>
    {
        private VAbsNoAccountPay _lgAbsNoAccountPay;

        public VPayNoAccountService()
        {
#if UNITY_EDITOR
            this._lgAbsNoAccountPay = new VEditorPayNoAccount();
#elif UNITY_ANDROID
            _lgAbsNoAccountPay = new VAndroidNoAccountPay();
#elif UNITY_IOS
            this._lgAbsNoAccountPay = new VEditorPayNoAccount();
#endif
        }

        /// <summary>
        /// 无账号支付.
        /// </summary>
        /// <param name="externalOrder">外部订单信息.</param>
        public void PayNoAccount(string externalOrder)
        {
            if (this._lgAbsNoAccountPay != null)
            {
                this._lgAbsNoAccountPay.PayNoAccount(externalOrder);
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
        public string GenerateOrderInfoNoAccount(VOrderInfoForNoAccountPay lgOrderInfoForPay)
        {
            if (this._lgAbsNoAccountPay != null)
            {
                return this._lgAbsNoAccountPay.GenerateNoAccountOrderInfo(lgOrderInfoForPay);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        public void Dispose()
        {
            if (this._lgAbsNoAccountPay != null)
            {
                this._lgAbsNoAccountPay.Dispose();
            }
            else
            {
                throw new NotImplementedException();
            }
        }
    }
}