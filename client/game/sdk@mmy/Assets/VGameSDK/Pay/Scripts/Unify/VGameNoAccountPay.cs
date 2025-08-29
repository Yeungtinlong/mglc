namespace ByteDance.Union
{

    /// <summary>
    /// 无账号支付模块.
    /// </summary>
    public static class VGameNoAccountPay
    {
        /// <summary>
        /// 获取支付服务.
        /// </summary>
        public static VPayNoAccountService PayNoAccountService
        {
            get { return VPayNoAccountService.Instance; }
        }
    }
}