using System;

namespace ByteDance.Union
{
    /// <summary>
    /// Core模块中的基础服务.
    /// </summary>
    public class VCoreBaseService : Singeton<VCoreBaseService>
    {
        private VAbsCoreBase _lgAbsCoreBase;

        public VCoreBaseService()
        {
#if UNITY_EDITOR
            this._lgAbsCoreBase = new VEditorCoreBase();
#elif UNITY_ANDROID
            this._lgAbsCoreBase = new VAndroidCoreBase();
#elif UNITY_IOS
            this._lgAbsCoreBase = new VEditorCoreBase();
#endif
        }

        /// <summary>
        /// 初始化回调.
        /// 存在黏性事件的要通过方法来设置监听,否则用静态Action.
        /// </summary>
        /// <param name="initCallback">初始化成功信息封装到一个实体类中.</param>
        public void Init(Action<VInitSuccessInfo> successCallback, Action<int, string> failCallback)
        {
            if (this._lgAbsCoreBase != null)
            {

                this._lgAbsCoreBase.Init(successCallback, failCallback);

                // 初始化其他组件.
                InitComponent();
            }
            else
            {
                throw new NotImplementedException();
            }
        }
        

#if UNITY_ANDROID
        /// <summary>
        /// Android端特有，浏览特定社区网页.
        /// </summary>
        /// <param name="url">链接地址.</param>
        public void Android_StartBrowser(string url)
        {
            if (this._lgAbsCoreBase != null)
            {
                this._lgAbsCoreBase.Android_StartBrowser(url);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// 注册H5与游戏交互，跳转到游戏界面
        /// </summary>
        /// <param name="deeplinkFromInnerCallback">回调.</param>
        public void Android_RegisterDeepLinkInnerCallBack(Action<string> deeplinkFromInnerCallback)
        {
            if (this._lgAbsCoreBase != null)
            {
                this._lgAbsCoreBase.Android_RegisterDeepLinkInnerCallBack(deeplinkFromInnerCallback);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

#endif

        //打开用户协议
        public  void OpenUserProtocol()
        {
            if (this._lgAbsCoreBase != null)
            {
                this._lgAbsCoreBase.OpenUserProtocol();
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        //打开隐私政策
        public  void OpenPrivacyProtocol()
        {
            if (this._lgAbsCoreBase != null)
            {
                this._lgAbsCoreBase.OpenPrivacyProtocol();
            }
            else
            {
                throw new NotImplementedException();
            }
        }
        
        //打开实名认证协议
        public  void OpenIdentifyProtocol()
        {
            if (this._lgAbsCoreBase != null)
            {
                this._lgAbsCoreBase.OpenIdentifyProtocol();
            }
            else
            {
                throw new NotImplementedException();
            }
        }
        
        /// <summary>
        /// 将Dispose变为必须要被实现的方法，各个平台都要实现此方法去释放资源，避免内存泄漏.
        /// </summary>
        public void Dispose()
        {
            if (this._lgAbsCoreBase != null)
            {
                this._lgAbsCoreBase.Dispose();
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// 初始化各个组件.
        /// </summary>
        /// <param name="initCallback"></param>
        private static void InitComponent()
        {
            // 检查调用账号系统模块.
            ReflectionHelper.InvokeSingletonMethod("ByteDance.Union.VAccountService", "Init", "Instance",
                delegate(bool invoke) { Log.D("Account component invoke result :" + invoke); });

            // // 检查调用Push组件.
            // ReflectionHelper.InvokeSingletonMethod("ByteDance.Union.LGPushService", "Init", "Instance",
            //     delegate(bool invoke) { Log.D("Push component invoke result :" + invoke); });
            //
            // // 检查调用Pay组件.
            // ReflectionHelper.InvokeSingletonMethod("ByteDance.Union.LGPayService", "Init", "Instance",
            //     delegate(bool invoke) { Log.D("Pay component invoke result :" + invoke); });
        }
    }
}