namespace Wb.MiniDY
{
    public static class Common
    {
        public static bool isActiveTrigger = false;
        public static int adStatus = 1; //广告配置加载状态
        public static int trackStatus = 2; //深度事件配置加载状态
    }
    
    /// <summary>
    /// url 协议类
    /// </summary>
    public static class Url
    {
        public const string DyLogin = "https://p.vigame.cn/tt/codeToken/v1";
        public const string KsLogin = "https://p.vigame.cn/p/ks/micgame/codeToken/v1";
        public const string Share = "https://p.vigame.cn/wx/share/v1/push";
        public const string Mail = "https://u.vigame.cn/mail/v1/get";
        public const string Black = "https://u.vigame.cn/forbidden/v1/get";
        public const string OnLine = "https://p.vigame.cn/game_config/v4";
        public const string CdKey = "https://p.vigame.cn/code/v1/exchange";
        public const string AdConfig = "https://c.vigame.cn/v3/littleGameExtend";
        public const string Generate = "https://p.vigame.cn/pay/order/v8/generate";
        public const string Consume = "https://p.vigame.cn/pay/order/v3/consume";
        public const string Query = "https://p.vigame.cn/pay/order/v3/query";
        public const string Shipped = "https://p.vigame.cn/pay/order/v3/shipped";
        public const string Tj = "https://x.vigame.cn/v1/postLittleGameData";
        public const string ReYun = "https://c.vigame.cn/v3/littleReyunCfg";
        public const string Location = "https://u.vigame.cn/getClientParam";
        public const string Account = "https://r.vigame.cn/xyx/account/query/v1";
    }
}