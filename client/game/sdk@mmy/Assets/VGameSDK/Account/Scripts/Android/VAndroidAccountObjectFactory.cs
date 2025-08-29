using UnityEngine;

#if UNITY_ANDROID

namespace ByteDance.Union
{
    public class VAndroidAccountObjectFactory
    {
        // 获取 Android 原生实现 Account 入口
        public static readonly AndroidJavaClass V_SDK_Account = new AndroidJavaClass("com.ss.union.game.sdk.v.account.VGameAccount");

        // 全局登录回调
        public const string Interface_Global_Login_Callback = "com.ss.union.game.sdk.account.callback.LGGlobalLoginCallback";
        //登录信息查询回调
        public const string Interface_Query_Account_Info_Callback = "com.ss.union.game.sdk.account.callback.IQueryAccountInfoCallback";
        //更新昵称回调
        public const string Interface_Update_Nickname_Callback = "com.ss.union.game.sdk.account.callback.INickNameUpdate";
        //解绑回调
        public const string Interface_Unbind_Callback = "com.ss.union.game.sdk.account.callback.IUnbindAccountCallback";
        //注销账号回调
        public const string Interface_Close_Account_Callback = "com.ss.union.game.sdk.account.callback.ICloseAccountCallback";

    }
}
#endif