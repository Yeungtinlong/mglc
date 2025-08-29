using System;

namespace ByteDance.Union
{
    /// <summary>
    /// 抽象核心广告服务.
    /// </summary>
    public abstract class VAbsCoreBase : IDisposable
    {
        /// <summary>
        /// 初始化，同时设置初始化回调，必须要设置初始化回调，因为sdk所有功能都需要在初始化成功之后调用。
        /// 存在黏性事件的要通过方法来设置监听,否则用静态Action.
        /// </summary>
        /// <param name="initCallback">初始化成功信息封装到一个实体类中.</param>
        public abstract void Init(Action<VInitSuccessInfo> successCallback, Action<int, string> failCallback);

#if UNITY_ANDROID
        /// <summary>
        /// Android端特有，浏览特定社区网页.
        /// </summary>
        /// <param name="url">链接地址.</param>
        public abstract void Android_StartBrowser(string url);

        /// <summary>
        /// 注册H5与游戏交互，跳转到游戏界面
        /// </summary>
        /// <param name="deeplinkFromInnerCallback">回调.</param>
        public abstract void Android_RegisterDeepLinkInnerCallBack(Action<string> deeplinkFromInnerCallback);
#endif

        /// <summary>
        /// 用户协议
        /// </summary>
        public abstract void OpenUserProtocol();

        /// <summary>
        /// 隐私政策
        /// </summary>
        public abstract void OpenPrivacyProtocol();        
        
        /// <summary>
        /// 打开实名认证协议
        /// </summary>
        public abstract void OpenIdentifyProtocol();
        
        /// <summary>
        /// 将Dispose变为必须要被实现的方法，各个平台都要实现此方法去释放资源，避免内存泄漏.
        /// </summary>
        public abstract void Dispose();
    }
}