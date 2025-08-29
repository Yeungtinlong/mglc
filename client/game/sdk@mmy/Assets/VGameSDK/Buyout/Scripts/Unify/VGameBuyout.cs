namespace ByteDance.Union
{
    /// <summary>
    /// 防破解模块
    /// </summary>
    public class VGameBuyout
    {
        /// <summary>
        /// 获取防破解服务
        /// </summary>
        /// <returns></returns>
        public static VBuyoutService BuyoutService()
        {
            return VBuyoutService.Instance;
        }
    }
}