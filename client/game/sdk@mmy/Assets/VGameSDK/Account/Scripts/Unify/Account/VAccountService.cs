using System;
using System.Collections.Generic;

namespace ByteDance.Union
{
    /// <summary>
    /// 账号服务.
    /// </summary>
    public class VAccountService : Singeton<VAccountService>
    {
        private VAbsAccount _lgAbsAccount;

        public VAccountService()
        {
#if UNITY_EDITOR
            this._lgAbsAccount = new VEditorAccount();
#elif UNITY_ANDROID
            _lgAbsAccount = new VAndroidAccount();
#elif UNITY_IOS
            this._lgAbsAccount = new VEditorAccount();
#endif
        }
        
        /// <summary>
        /// 初始化账户模块
        /// </summary>
        /// <exception cref="NotImplementedException"></exception>
        public void Init()
        {
#if UNITY_ANDROID
            if (_lgAbsAccount != null)
            {
                ((VAndroidAccount)_lgAbsAccount).Init();
            }
#endif
        }
        

        /// <summary>
        /// 正式用户调用登录接口.
        /// </summary>
        public void NormalLogin()
        {
            if (this._lgAbsAccount != null)
            {
                this._lgAbsAccount.NormalLogin();
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// 帐号切换.
        /// </summary>
        public void SwitchAccount()
        {
            if (this._lgAbsAccount != null)
            {
                this._lgAbsAccount.SwitchAccount();
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// 游客帐号绑定.
        /// </summary>
        public void VisitorBindAccount()
        {
            if (this._lgAbsAccount != null)
            {
                this._lgAbsAccount.VisitorBindAccount();
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// 是否为游客登录.
        /// </summary>
        /// <returns>是否为游客登录.</returns>
        public bool IsVisitor()
        {
            if (this._lgAbsAccount != null)
            {
                return this._lgAbsAccount.IsVisitor();
            }
            else
            {
                throw new NotImplementedException();
            }
        }
        
        public void QueryAccountInfo(Action<Dictionary<string, object>> onSuccess, Action<int, string> onFail)
        {
            if (this._lgAbsAccount != null)
            {
                this._lgAbsAccount.QueryAccountInfo(onSuccess, onFail);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        public void UnBind(Action<VUser> onSuccess, Action<int, string> onFail)
        {
            if (this._lgAbsAccount != null)
            {
                this._lgAbsAccount.UnBind(onSuccess, onFail);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        public void CloseAccount(Action<string> onSuccess, Action<int, string> onFail)
        {
            if (this._lgAbsAccount != null)
            {
                this._lgAbsAccount.CloseAccount(onSuccess, onFail);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        public void UpdateNickname(Action<string> onSuccess, Action<int, string> onFail)
        {
            if (this._lgAbsAccount != null)
            {
                this._lgAbsAccount.UpdateNickname(onSuccess, onFail);
            }
            else
            {
                throw new NotImplementedException();
            }
        }
        
        public void Dispose()
        {
            if (this._lgAbsAccount != null)
            {
                this._lgAbsAccount.Dispose();
            }
            else
            {
                throw new NotImplementedException();
            }
        }
    }
}