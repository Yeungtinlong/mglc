using UnityEngine;

#if UNITY_ANDROID
namespace ByteDance.Union
{
    public class VAndroidAccountUtil
    {
        public static VUser ParseAndroidObj(AndroidJavaObject androidJavaObject)
        {
            if (androidJavaObject == null)
            {
                return null;
            }

            VUser user = new VUser();

            user.Token = androidJavaObject.Get<string>("token");
            user.OpenID = androidJavaObject.Get<string>("open_id");
            string loginType = androidJavaObject.Get<string>("login_type");

            if (string.Equals("MOBILE_PHONE", loginType, System.StringComparison.OrdinalIgnoreCase)
                || string.Equals("APP_CLOUD_MOBILE", loginType, System.StringComparison.OrdinalIgnoreCase))
            {
                user.LoginType = VLoginType.LOGIN_TYPE_PHONE;
            } else if (string.Equals("DOUYIN_AUTH", loginType, System.StringComparison.OrdinalIgnoreCase))
            {
                user.LoginType = VLoginType.LOGIN_TYPE_DY;
            } else
            {
                user.LoginType = VLoginType.LOGIN_TYPE_VISITOR;
            }

            user.NickName = androidJavaObject.Get<string>("nick_name");
            user.Avatar = androidJavaObject.Get<string>("avatar");
            user.IsLogin = androidJavaObject.Get<bool>("mIsLogin");
            user.Mobile = androidJavaObject.Get<string>("mobile");
            user.IsRealNameVerified = androidJavaObject.Get<bool>("is_identify_validated");
            user.IsAdult = androidJavaObject.Get<bool>("is_adult");

            return user;
        }

        /// <summary>
        /// 解析 Android 传的登录模式
        /// </summary>
        /// <param name="androidLoginMode"></param>
        /// <returns></returns>
        public static VLoginInvokeMode ParseLoginMode(int androidLoginMode)
        {
            VLoginInvokeMode invokeMode;
            switch (androidLoginMode)
            {
                case 1:
                    invokeMode = VLoginInvokeMode.NormalLogin;
                    break;
                case 2:
                    invokeMode = VLoginInvokeMode.AccountBind;
                    break;
                case 3:
                    invokeMode = VLoginInvokeMode.SwitchAccount;
                    break;
                default:
                    invokeMode = VLoginInvokeMode.NormalLogin;
                    break;
            }

            return invokeMode;
        }
        
    }
}
#endif