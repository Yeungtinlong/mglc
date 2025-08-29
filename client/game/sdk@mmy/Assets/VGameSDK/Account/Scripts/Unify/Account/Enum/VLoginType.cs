namespace ByteDance.Union
{
    /// <summary>
    /// 账号登录方式
    /// Login type.
    /// </summary>
    public enum VLoginType
    {
        /// <summary>
        /// 通过游客方式登录
        /// The login type VISITOR.
        /// </summary>
        LOGIN_TYPE_VISITOR = 1,

        /// <summary>
        /// 通过抖音授权登录
        /// The login type douyin.
        /// </summary>
        LOGIN_TYPE_DY = 3,

        /// <summary>
        /// 通过手机号登录
        /// The login type phone.
        /// </summary>
        LOGIN_TYPE_PHONE = 4,

        /// <summary>
        /// 通过苹果方式登录
        /// The login type APPLE.
        /// </summary>
        LOGIN_TYPE_APPLE = 5
    }
}