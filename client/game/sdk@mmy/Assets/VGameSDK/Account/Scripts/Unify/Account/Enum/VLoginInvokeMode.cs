namespace ByteDance.Union
{
    /// <summary>
    /// 登录调用方式.
    /// </summary>
    public enum VLoginInvokeMode : int
    {
        // 正常登陆
        NormalLogin = 1,

        // 账号绑定
        AccountBind = 2,

        // 切换账号
        SwitchAccount = 3,
    }
}