namespace ByteDance.Union
{
    /// <summary>
    /// 账号模块.
    /// </summary>
    public static class VGameAccount
    {
        /// <summary>
        /// 获取账号服务.
        /// </summary>
        public static VAccountService AccountService
        {
            get { return VAccountService.Instance; }
        }
    }
}