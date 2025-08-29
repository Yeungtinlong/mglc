using System;

namespace ByteDance.Union
{
    /// <summary>
    /// 实名认证服务.
    /// </summary>
    public class VRealNameService : Singeton<VRealNameService>
    {
        private VAbsRealName _lgAbsRealName;

        public VRealNameService()
        {
#if UNITY_EDITOR
            this._lgAbsRealName = new VEditorRealName();
#elif UNITY_ANDROID
            _lgAbsRealName = new VAndroidRealName();
#elif UNITY_IOS
            _lgAbsRealName = new VEditorRealName();
#endif
        }

        /// <summary>
        /// 检查设备是否实名认证.
        /// </summary>
        /// <param name="onSuccess">成功回调，两个对应参数为：用户是否成年、用户是否已经实名.</param>
        /// <param name="onFail">失败回调，两个对应参数为：错误码、错误信息.</param>
        public void CheckDeviceRealName(Action<bool, bool> onSuccess = null, Action<int, string> onFail = null)
        {
            if (this._lgAbsRealName != null)
            {
                this._lgAbsRealName.CheckDeviceRealName(onSuccess, onFail);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// 主动调用实名认证
        /// * 1.支持设备实名
        /// * 2.支持账号实名，配置使用账号的情况下 必须先登录.
        /// </summary>
        public void RealNameAuth()
        {
            if (this._lgAbsRealName != null)
            {
                this._lgAbsRealName.RealNameAuth();
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        public void Dispose()
        {
            if (this._lgAbsRealName != null)
            {
                this._lgAbsRealName.Dispose();
            }
            else
            {
                throw new NotImplementedException();
            }
        }
    }
}