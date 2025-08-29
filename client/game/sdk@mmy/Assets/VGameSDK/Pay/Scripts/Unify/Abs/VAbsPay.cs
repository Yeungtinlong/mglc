using System;

namespace ByteDance.Union
{
    /// <summary>
    /// 抽象支付类.
    /// </summary>
    public abstract class VAbsPay : IDisposable
    {
        /// <summary>
        /// 支付结果回调.
        /// 参数：code码、支付结果message.
        /// </summary>
        public static Action<int, string> PayResultCallback;

        /// <summary>
        /// 查询是否支持支付的回调.
        /// 参数：是否能支付、core码、message信息.
        /// </summary>
        public static Action<bool, int, string> QueryPaySupportCallback;

        /// <summary>
        /// 支付.
        /// </summary>
        /// <param name="externalOrder">外部订单信息.</param>
        public abstract void Pay(string externalOrder);

        /// <summary>
        /// 生成订单信息.
        /// </summary>
        /// <param name="lgOrderInfoForPay">订单参数拼接类.</param>
        /// <returns>生成支付所需要的订单信息 该方法只是方便CP使用 CP当然也可以自己拼.</returns>
        public abstract string GenerateOrderInfo(VOrderInfoForPay lgOrderInfoForPay);

        /// <summary>
        /// 查询是否支持支付.
        /// </summary>
        /// <param name="totalAmount">查询给定的金额是否支持继续支付（如果给定的金额超过了可支付的限制 那么就不能继续支付.</param>
        public abstract void QueryPaySupport(long totalAmount);

        /// <summary>
        /// 将Dispose变为必须要被实现的方法，各个平台都要实现此方法去释放资源，避免内存泄漏.
        /// </summary>
        public abstract void Dispose();
    }
}