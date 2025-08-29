using System;

namespace ByteDance.Union
{
    /// <summary>
    /// 核心模块.
    /// </summary>
    public static class VGameCore
    {
        /// <summary>
        /// SDK版本号,
        /// </summary>
        public static string SDK_VERSION = "1.4.3.1";

        /// <summary>
        /// 初始化.
        /// 存在黏性事件的要通过方法来设置监听,否则用静态Action.
        /// </summary>
        /// <param name="initCallback">从前到后4个参数依次为：deviceID, installID, ssID, userUniqueID.</param>
        public static void Init(Action<VInitSuccessInfo> successCallback, Action<int, string> failCallback)
        {
            VCoreBaseService.Instance.Init(successCallback, failCallback);
        }

        /// <summary>
        /// 获取实名认证服务.
        /// </summary>
        /// <returns>实名认证服务.</returns>
        public static VRealNameService RealNameService
        {
            get { return VRealNameService.Instance; }
        }

        /// <summary>
        /// 获取coreBase服务.
        /// </summary>
        public static VCoreBaseService CoreBaseService
        {
            get { return VCoreBaseService.Instance; }
        }

        /// <summary>
        /// 触发崩溃.
        /// </summary>
        public static void TriggerCrash()
        {
            LGApmService.Instance.TriggerCrash();
        }

        /// <summary>
        /// 添加tags，在崩溃异常信息上报时会携带上传的参数
        /// </summary>
        /// <param name="key"></param>
        /// <param name="value"></param>
        public static void AddApmTags(string key, string value)
        {
            LGApmService.Instance.AddApmTags(key, value);
        }
        
        /// <summary>
        ///用户协议.
        /// </summary>
        public static void OpenUserProtocol()
        {
            VCoreBaseService.Instance.OpenUserProtocol();
        }
        /// <summary>
        ///隐私政策.
        /// </summary>
        public static void OpenPrivacyProtocol()
        {
            VCoreBaseService.Instance.OpenPrivacyProtocol();
        }

        /// <summary>
        ///实名认证协议.
        /// </summary>
        public static void OpenIdentifyProtocol()
        {
            VCoreBaseService.Instance.OpenIdentifyProtocol();
        }
    }
}