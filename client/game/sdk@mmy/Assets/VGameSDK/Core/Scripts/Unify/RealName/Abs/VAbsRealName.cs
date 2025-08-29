using System;

namespace ByteDance.Union
{
    /// <summary>
    /// 抽象的实名认证接口.
    /// </summary>
    public abstract class VAbsRealName : IDisposable
    {
        /// <summary>
        /// 防沉迷回调接口，参数描述详见LGAntiAddictionResult.
        /// </summary>
        public static Action<VAntiAddictionResult> GlobalAntiAddictionCallback;

        /// <summary>
        /// 成功回调，对应参数为：用户是否成年
        /// </summary>
        public static Action<bool> GlobalRealNameSuccessCallback;

        /// <summary>
        /// 失败回调，两个对应参数为：错误码、错误信息.
        /// </summary>
        public static Action<int, string> GlobalRealNameFailCallback;

        /// <summary>
        /// 检查设备是否实名认证.
        /// </summary>
        /// <param name="onSuccess">成功回调，两个对应参数为：用户是否成年、用户是否已经实名.</param>
        /// <param name="onFail">失败回调，两个对应参数为：错误码、错误信息.</param>
        public abstract void CheckDeviceRealName(
            Action<bool, bool> onSuccess = null,
            Action<int, string> onFail = null);

        /// <summary>
        /// 主动调用实名认证
        /// * 1.支持设备实名
        /// * 2.支持账号实名，配置使用账号的情况下 必须先登录.
        /// </summary>
        public abstract void RealNameAuth();

        /// <summary>
        /// 将Dispose变为必须要被实现的方法，各个平台都要实现此方法去释放资源，避免内存泄漏.
        /// </summary>
        public abstract void Dispose();
    }
}