namespace ByteDance.Union
{
    /// <summary>
    /// user对象.
    /// </summary>
    public class VUser
    {
        /// <summary>
        /// 登录凭证
        /// Gets or sets the token.
        /// </summary>
        /// <value>The token.</value>
        public string Token { get; set; }

        /// <summary>
        /// 账号唯一标识 open_id
        /// Gets or sets the open identifier.
        /// </summary>
        /// <value>The open identifier.</value>
        public string OpenID { get; set; }

        /// <summary>
        /// 登录类型
        /// Gets or sets the type of the login.
        /// </summary>
        /// <value>The type of the login.</value>
        public VLoginType LoginType { get; set; }

        /// <summary>
        /// 昵称
        /// Gets or sets the name of the nick.
        /// </summary>
        /// <value>The name of the nick.</value>
        public string NickName { get; set; }

        /// <summary>
        /// 头像
        /// Gets or sets the avatar.
        /// </summary>
        /// <value>The avatar.</value>
        public string Avatar { get; set; }

        /// <summary>
        /// Gets or sets a value indicating whether this <see cref="T:ByteDance.Union.LGUser"/> is login.
        /// </summary>
        /// <value><c>true</c> if is login; otherwise, <c>false</c>.</value>
        public bool IsLogin { get; set; }

        /// <summary>
        /// 手机号
        /// Gets or sets the mobile.
        /// </summary>
        /// <value>The mobile.</value>
        public string Mobile { get; set; }

        /// <summary>
        /// 是否实名认证
        /// Gets is user realName verified or not
        /// </summary>
        /// <value>The IsRealNameVerified.</value>
        public bool IsRealNameVerified { get; set; }

        /// <summary>
        /// 是否成年
        /// Gets is user adult or not.
        /// </summary>
        /// <value>The IsAdult.</value>
        public bool IsAdult { get; set; }
        
        public override string ToString()
        {
            var user = 
                $"Token = {Token}, " +
                $"OpenID = {OpenID}," +
                $" LoginType = {LoginType}," +
                $" NickName = {NickName}," +
                $" Avatar = {Avatar}," +
                $"IsLogin = {IsLogin}, " +
                $"Mobile = {Mobile}, " +
                $"IsRealNameVerified = {IsRealNameVerified}, " +
                $"IsAdult = {IsAdult}"; 
            return user;
        }
    }
}