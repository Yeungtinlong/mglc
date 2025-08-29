using System;
using System.Collections.Generic;

namespace ByteDance.Union
{
    /// <summary>
    /// 抽象账号服务.
    /// </summary>
    public abstract class VAbsAccount : IDisposable
    {
        /// <summary>
        /// 登录成功回调，两个参数依次为：用户对象、登录调用方式.
        /// </summary>
        public static Action<VUser, VLoginInvokeMode> GlobalLoginSuccessCallback;

        /// <summary>
        /// 登录失败回调，三个参数依次为：错误码、错误信息、登录调用方式.
        /// </summary>
        public static Action<int, string, VLoginInvokeMode> GlobalLoginFailCallback;

        /// <summary>
        /// 正式用户调用登录接口.
        /// </summary>
        public abstract void NormalLogin();

        /// <summary>
        /// 帐号切换.
        /// </summary>
        public abstract void SwitchAccount();

        /// <summary>
        /// 游客帐号绑定.
        /// </summary>
        public abstract void VisitorBindAccount();

        /// <summary>
        /// 是否为游客登录.
        /// </summary>
        /// <returns>是否为游客登录.</returns>
        public abstract bool IsVisitor();
        
        /// <summary>
        /// 查询用户的个人信息
        /// </summary>
        public abstract void QueryAccountInfo(Action<Dictionary<string, object>> onSuccess,Action<int,string> onFail);
        
        /// <summary>
        /// 更改个人昵称
        /// </summary>
        public abstract void UpdateNickname(Action<string> onSuccess,Action<int,string> onFail);

        /// <summary>
        /// 注销账号
        /// </summary>
        public abstract void CloseAccount(Action<string> onSuccess,Action<int,string> onFail);

        /// <summary>
        /// 解绑
        /// </summary>
        public abstract void UnBind(Action<VUser> onSuccess,Action<int,string> onFail);
        
#if UNITY_IOS
        /// <summary>
        /// only for ios
        /// 清除账号Token
        /// Clear Account Token.
        /// </summary>
        public abstract void ClearToken();
#endif
        
        /// <summary>
        /// 将Dispose变为必须要被实现的方法，各个平台都要实现此方法去释放资源，避免内存泄漏.
        /// </summary>
        public abstract void Dispose();
    }
}