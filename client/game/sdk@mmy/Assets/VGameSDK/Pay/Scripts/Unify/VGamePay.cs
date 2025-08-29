namespace ByteDance.Union
{
    /// <summary>
    /// 支付模块.
    /// </summary>
    public static class VGamePay
    {
        /// <summary>
        /// 获取支付服务.
        /// </summary>
        public static VPayService PayService
        {
            get { return VPayService.Instance; }
        }
    }
}