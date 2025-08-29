
using UnityEngine;
#if UNITY_WEBGL
#if !DY_MINI_GAME
using WeChatWASM;
#endif
#endif
namespace Wb
{
#if UNITY_WEBGL && !DY_MINI_GAME
    class SocialWeb : SocialBase
    {
        public override void ShareAppMessage(string shareName, string userData) 
        { 
            MiniGameBridge.ShareAppMessage(shareName, userData);
        }

        public override void OnShareAppMessage(string shareName, string userData) 
        { 
            MiniGameBridge.OnShareAppMessage(shareName, userData);
        }

        public override void GetUserInteractiveStorage(string keys) 
        { 
            MiniGameBridge.DnCallFunc("dnsdk.getUserInteractiveStorage", keys);
        }
        public override void SetUserInteractiveStorage(string kvList) 
        { 
            MiniGameBridge.DnCallFunc("dnsdk.setUserInteractiveStorage", kvList);
        }

        public override void GetUserInfo(int type)
        {
            // MiniGameBridge.GetUserInfo();
            var isAuth = false;
            WX.GetSetting(new GetSettingOption()
            {
                success = (res) => 
                {
                    res.authSetting.TryGetValue("scope.userInfo", out isAuth);
                    Debug.Log("GetSettingOption success res = " + res.errMsg);
                    OnGetSettingOfUserInfo(isAuth);
                },
                fail = (res) =>
                {
                    Debug.Log("GetSettingOption fail res = " + res.errMsg);
                    OnGetSettingOfUserInfo(false);
                }
            });
        }

        void OnGetSettingOfUserInfo(bool isAuth)
        {
            if (isAuth)
            {
                WX.GetUserInfo(new GetUserInfoOption()
                {
                    success = (res) =>
                    {
                        Debug.Log("Unity: GetUserInfo rawData = " + res.rawData);
                        SocialManager.Instance.GetUserInfoCallBack(res.rawData + "#true");
                    },
                    fail = (res) =>
                    {
                        Debug.Log("Unity: GetUerWxInfo fail isAuth = true, res = " + res.errMsg);
                        SocialManager.Instance.GetUserInfoCallBack("false");
                    }
                });
            }
            else
            {
                Debug.Log("Unity: GetUerWxInfo fail 用户未授权需创建获取信息按钮，再次点击屏幕获取。");
                var userBtn = WXBase.CreateUserInfoButton(0, 0, Screen.width, Screen.height, "zh_CN", false);
                userBtn.OnTap((res) =>
                {
                    if (res.errCode == 0)
                    {
                        Debug.Log("Unity: CreateUserInfoButton userInfoRaw = " + res.userInfoRaw);
                        SocialManager.Instance.GetUserInfoCallBack(res.userInfoRaw + "#true");
                    }
                    else
                    {
                        Debug.Log("Unity: CreateUserInfoButton fail res = " + res.errMsg);
                        SocialManager.Instance.GetUserInfoCallBack("false");
                    }
                    userBtn.Destroy();
                });
            }
        }
    }
#endif
}
