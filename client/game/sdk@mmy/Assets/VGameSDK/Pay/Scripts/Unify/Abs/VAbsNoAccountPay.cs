using System;

namespace ByteDance.Union
{
    //无账号支付抽象类
    public abstract class VAbsNoAccountPay : IDisposable
    {
        /// <summary>
        /// 无账号支付结果回调.
        /// 参数：code码、支付结果message.
        /// </summary>
        public static Action<int, string> PayNoAccountResultCallback;
        

        /// <summary>
        /// 无账号支付.
        /// </summary>
        /// <param name="externalOrder">外部订单信息.</param>
        public abstract void PayNoAccount(string externalOrder);

        /// <summary>
        /// 生成订单信息.
        /// </summary>
        /// <param name="lgOrderInfoForPay">订单参数拼接类.</param>
        /// <returns>生成无账号支付所需要的订单信息 该方法只是方便CP使用 CP当然也可以自己拼.</returns>
        public abstract string GenerateNoAccountOrderInfo(VOrderInfoForNoAccountPay lgOrderInfoForPay);
        

        /// <summary>
        /// 将Dispose变为必须要被实现的方法，各个平台都要实现此方法去释放资源，避免内存泄漏.
        /// </summary>
        public abstract void Dispose();
    }
    
}