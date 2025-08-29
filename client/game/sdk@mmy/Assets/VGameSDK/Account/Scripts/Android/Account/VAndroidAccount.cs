#if UNITY_ANDROID

using System;
using System.Collections.Generic;
using ByteDance.Union;
using UnityEngine;

namespace ByteDance.Union
{
    public class VAndroidAccount : VAbsAccount
    {
        private AndroidJavaObject AccountService =
            VAndroidAccountObjectFactory.V_SDK_Account.CallStatic<AndroidJavaObject>("getAccountService");
        
        /// <summary>
        /// 初始化账户模块，注册全局监听
        /// </summary>
        public void Init()
        {
            var runnable = new AndroidJavaRunnable(() =>
            {
                try
                {
                    AccountService.Call("setGlobalLoginCallback", new GlobalLoginCallback());
                }
                catch
                {
                }
            });
            LGAndroidCoreObjectFactory.GetActivity().Call("runOnUiThread", runnable);
            
        }
        
        /// <summary>
        /// 正式用户调用登录接口
        /// </summary>
        public override void NormalLogin()
        {
            var runnable = new AndroidJavaRunnable(() =>
            {
                try
                {
                    AccountService.Call("loginNormal", LGAndroidCoreObjectFactory.GetActivity());
                }
                catch
                {
                }
            });
            LGAndroidCoreObjectFactory.GetActivity().Call("runOnUiThread", runnable);
            
        }

        /// <summary>
        /// 帐号切换
        /// </summary>
        public override void SwitchAccount()
        {
            var runnable = new AndroidJavaRunnable(() =>
            {
                try
                {
                    AccountService.Call("switchAccount", LGAndroidCoreObjectFactory.GetActivity());
                }
                catch
                {
                }
            });
            LGAndroidCoreObjectFactory.GetActivity().Call("runOnUiThread", runnable);
            
        }

        /// <summary>
        /// 游客帐号绑定
        /// </summary>
        public override void VisitorBindAccount()
        {
            var runnable = new AndroidJavaRunnable(() =>
            {
                try
                {
                    AccountService.Call("visitorBindAccount", LGAndroidCoreObjectFactory.GetActivity());
                }
                catch
                {
                }
            });
            LGAndroidCoreObjectFactory.GetActivity().Call("runOnUiThread", runnable);
        }

        /// <summary>
        /// 是否是游客身份
        /// </summary>
        /// <returns></returns>
        public override bool IsVisitor()
        {
            return AccountService.Call<bool>("isVisitor");
        }

        public override void QueryAccountInfo(Action<Dictionary<string, object>> onSuccess, Action<int, string> onFail)
        {
            var runnable = new AndroidJavaRunnable(() =>
            {
                try
                {
                    AccountService.Call("queryAccountInfo", new QueryAccountInfoCallBack(onSuccess, onFail));
                }
                catch
                {
                }
            });
            LGAndroidCoreObjectFactory.GetActivity().Call("runOnUiThread", runnable);
        }

        public override void UpdateNickname(Action<string> onSuccess, Action<int, string> onFail)
        {
            var runnable = new AndroidJavaRunnable(() =>
            {
                try
                {
                    AccountService.Call("updateNickName", new UpdateNicknameCallBack(onSuccess, onFail));
                }
                catch
                {
                }
            });
            LGAndroidCoreObjectFactory.GetActivity().Call("runOnUiThread", runnable);
        }

        public override void CloseAccount(Action<string> onSuccess, Action<int, string> onFail)
        {
            var runnable = new AndroidJavaRunnable(() =>
            {
                try
                {
                    AccountService.Call("closeAccount", new CloseAccountCallBack(onSuccess, onFail));
                }
                catch
                {
                }
            });
            LGAndroidCoreObjectFactory.GetActivity().Call("runOnUiThread", runnable);
        }

        public override void UnBind(Action<VUser> onSuccess, Action<int, string> onFail)
        {
            var runnable = new AndroidJavaRunnable(() =>
            {
                try
                {
                    AccountService.Call("unBind", new UnbindCallBack(onSuccess, onFail));
                }
                catch
                {
                }
            });
            LGAndroidCoreObjectFactory.GetActivity().Call("runOnUiThread", runnable);
        }

        public override void Dispose()
        {
           
        }

        private sealed class GlobalLoginCallback : AndroidJavaProxy
        {
            public GlobalLoginCallback() : base(VAndroidAccountObjectFactory.Interface_Global_Login_Callback)
            {
            }

            public void onSuccess(AndroidJavaObject user, int apiLoginType)
            {
                if (GlobalLoginSuccessCallback != null)
                {
                    UnityDispatcher.PostTask(() =>
                    {
                        VUser lgUser = VAndroidAccountUtil.ParseAndroidObj(user);
                        GlobalLoginSuccessCallback.Invoke(lgUser, VAndroidAccountUtil.ParseLoginMode(apiLoginType));
                    });
                }
            }

            public void onFail(AndroidJavaObject result, int apiLoginType)
            {
                if (GlobalLoginFailCallback != null)
                {
                    UnityDispatcher.PostTask(() =>
                    {
                        int code = result.Call<int>("getCode");
                        string msg = result.Call<string>("getMsg");
                        GlobalLoginFailCallback.Invoke(code, msg, VAndroidAccountUtil.ParseLoginMode(apiLoginType));
                    });
                    
                }
            }

        }

        private sealed class QueryAccountInfoCallBack : AndroidJavaProxy
        {
            private Action<Dictionary<string, object>> _onSuccess;
            private Action<int, string> _onFail;

            public QueryAccountInfoCallBack(Action<Dictionary<string, object>> onSuccess, Action<int, string> onFail) :
                base(VAndroidAccountObjectFactory.Interface_Query_Account_Info_Callback)
            {
                _onSuccess = onSuccess;
                _onFail = onFail;
            }

            public void onQuerySuccess(string json)
            {
                if (_onSuccess != null)
                {
                    UnityDispatcher.PostTask(() =>
                    {
                        var dic = Json.Deserialize(json) as Dictionary<string, object>;
                        _onSuccess.Invoke(dic);
                    });
                }
            }

            public void onFail(int code, string message)
            {
                if (_onFail != null)
                {
                    UnityDispatcher.PostTask(() => { _onFail.Invoke(code, message); });
                }
            }
        }

        private sealed class UpdateNicknameCallBack : AndroidJavaProxy
        {
            private Action<string> _onSuccess;
            private Action<int, string> _onFail;

            public UpdateNicknameCallBack(Action<string> onSuccess, Action<int, string> onFail) : base(
                VAndroidAccountObjectFactory.Interface_Update_Nickname_Callback)
            {
                _onSuccess = onSuccess;
                _onFail = onFail;
            }

            public void onSuccess(string nickName)
            {
                if (_onSuccess != null)
                {
                    UnityDispatcher.PostTask(() => { _onSuccess.Invoke(nickName); });
                }
            }

            public void onFail(int code, string message)
            {
                if (_onFail != null)
                {
                    UnityDispatcher.PostTask(() => { _onFail.Invoke(code, message); });
                }
            }
        }

        private sealed class CloseAccountCallBack : AndroidJavaProxy
        {
            private Action<string> _onSuccess;
            private Action<int, string> _onFail;

            public CloseAccountCallBack(Action<string> onSuccess, Action<int, string> onFail) : base(
                VAndroidAccountObjectFactory.Interface_Close_Account_Callback)
            {
                _onSuccess = onSuccess;
                _onFail = onFail;
            }

            public void onSuccess(string message)
            {
                if (_onSuccess != null)
                {
                    UnityDispatcher.PostTask(() => { _onSuccess.Invoke(message); });
                }
            }

            public void onFail(int code, string message)
            {
                if (_onFail != null)
                {
                    UnityDispatcher.PostTask(() => { _onFail.Invoke(code, message); });
                }
            }
        }

        private sealed class UnbindCallBack : AndroidJavaProxy
        {
            private Action<VUser> _onSuccess;
            private Action<int, string> _onFail;

            public UnbindCallBack(Action<VUser> onSuccess, Action<int, string> onFail) : base(
                VAndroidAccountObjectFactory
                    .Interface_Unbind_Callback)
            {
                _onSuccess = onSuccess;
                _onFail = onFail;
            }

            public void onUnbindSuccess(AndroidJavaObject user)
            {
                if (_onSuccess != null)
                {
                    UnityDispatcher.PostTask(() =>
                    {
                        var lgUser = VAndroidAccountUtil.ParseAndroidObj(user);
                        _onSuccess.Invoke(lgUser);
                    });
                }
            }

            public void onFail(int code, string message)
            {
                if (_onFail != null)
                {
                    UnityDispatcher.PostTask(() => { _onFail.Invoke(code, message); });
                }
            }
        }
    }
}
#endif