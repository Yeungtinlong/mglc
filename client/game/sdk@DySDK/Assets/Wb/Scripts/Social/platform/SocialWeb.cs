
using System;
using UnityEngine;
using UnityEngine.UI;
#if UNITY_WEBGL
#if !DY_MINI_GAME
using WeChatWASM;
#endif
#endif
namespace Wb
{
    /// <summary>
    /// 按钮的样式
    /// 图片类型的按钮自动计算位置和大小
    /// </summary>
    [Serializable]
    public class UserInfoButtonStyle
    {
        /// <summary>
        /// 左上角横坐标
        /// </summary>
        public int left;
        /// <summary>
        /// 左上角纵坐标
        /// </summary>
        public int top;
        /// <summary>
        /// 宽度
        /// </summary>
        public int width;
        /// <summary>
        /// 高度
        /// </summary>
        public int height;
        /// <summary>
        /// 背景颜色
        /// </summary>
        public string backgroundColor;
        /// <summary>
        /// 边框颜色
        /// </summary>
        public string borderColor;
        /// <summary>
        /// 边框宽度
        /// </summary>
        public int borderWidth;
        /// <summary>
        /// 边框圆角
        /// </summary>
        public int borderRadius;
        /// <summary>
        /// 文本的颜色。格式为 6 位 16 进制数
        /// </summary>
        public string color;
        /// <summary>
        /// 文本的水平居中方式 left/center/right
        /// </summary>
        public string textAlign = "center";
        /// <summary>
        /// 字号
        /// </summary>
        public int fontSize = 16;
        /// <summary>
        /// 文本的行高
        /// </summary>
        public int lineHeight = 40;
        public override string ToString() { return JsonUtility.ToJson(this); } 
    }
    
    /// <summary>
    /// 用户信息按钮配置基类
    /// </summary>
    [Serializable]
    public class UserInfoButton
    {
        /// <summary>
        /// 按钮的样式
        /// </summary>
        public UserInfoButtonStyle style = new UserInfoButtonStyle();
        public override string ToString() { return JsonUtility.ToJson(this); } 
    }

    /// <summary>
    /// 可以设置背景色和文本的按钮
    /// </summary>
    [Serializable]
    public class UserInfoButtonText : UserInfoButton
    {
        /// <summary>
        /// 按钮的类型
        /// </summary>
        public string type = "text";
        /// <summary>
        /// 按钮上的文本，仅当 type 为 text 时有效
        /// </summary>
        public string text;
        /// <summary>
        /// 描述用户信息的语言en/zh_CN/zh_TW
        /// </summary>
        public string lang = "zh_CN";
        public override string ToString() { return JsonUtility.ToJson(this); } 
    }

    /// <summary>
    /// 只能设置背景贴图的按钮，背景贴图会直接拉伸到按钮的宽高
    /// </summary>
    [Serializable]
    public class UserInfoButtonImage : UserInfoButton
    {
        /// <summary>
        /// 按钮的类型
        /// </summary>
        public string type = "image";
        /// <summary>
        /// 按钮的背景图片，仅当 type 为 image 时有效
        /// </summary>
        public string image = "images/green.png";
        /// <summary>
        /// 描述用户信息的语言en/zh_CN/zh_TW
        /// </summary>
        public string lang = "zh_CN";
        public override string ToString() { return JsonUtility.ToJson(this); } 
    }
    
#if UNITY_WEBGL && !DY_MINI_GAME
    class SocialWeb : SocialBase
    {
        private WXUserInfoButton userBtn = null;
        public override void ShareAppMessage(string shareName, string userData) 
        { 
            MiniGameBridge.ShareAppMessage(shareName, userData);
        }

        public override void ShareAppMessage(string shareName, string userData, string shareType) 
        { 
            MiniGameBridge.ShareAppMessageQQ(shareName, userData, shareType);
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
        public override void GetGameClubData() 
        { 
            MiniGameBridge.GetGameClubData();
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
                userBtn = WXBase.CreateUserInfoButton(0, 0, Screen.width, Screen.height, "zh_CN", false);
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
                    if (userBtn != null)
                    {
                        userBtn.Destroy();
                        userBtn = null;
                    }
                });
            }
        }

        public override void UserInfoButtonCreate(RectTransform trans, UserInfoButton param)
        {
            WX.GetSetting(new GetSettingOption()
            {
                success = (res) => 
                {
                    res.authSetting.TryGetValue("scope.userInfo", out bool isAuth);
                    if (isAuth)
                    {
                        Extend.Log.Debug("获取用户信息已授权 res = " + res.errMsg);
                        WX.GetUserInfo(new GetUserInfoOption()
                        {
                            success = (r) =>
                            {
                                Extend.Log.Debug("用户信息获取成功 rawData = " + r.rawData);
                                SocialManager.Instance.GetUserInfoCallBack(r.rawData + "#true");
                            },
                            fail = (r) =>
                            {
                                Extend.Log.Debug("用户信息获取失败 res = " + r.errMsg);
                                SocialManager.Instance.GetUserInfoCallBack("false");
                            }
                        });
                    }
                    else
                    {
                        Debug.Log("获取用户信息未授权，创建按钮点击获取");
                        //计算按钮位置和大小
                        var canvasScaler = trans.GetComponentInParent<CanvasScaler>();
                        var canvasTrans = canvasScaler.GetComponent<RectTransform>();
                        var fullSize = canvasTrans.sizeDelta;
                        var bs = RectTransformUtility.CalculateRelativeRectTransformBounds(canvasTrans, trans);
                        var center = new Vector2(fullSize.x / 2 + bs.center.x, fullSize.y / 2 - bs.center.y);
                        var size = bs.size;
                        var sys = WX.GetSystemInfoSync();
                        var width = (float)sys.screenWidth;
                        var height = (float)sys.screenHeight;
                        param.style.left = Mathf.RoundToInt(width * (center.x - size.x / 2) / fullSize.x);
                        param.style.top = Mathf.RoundToInt(height * (center.y - size.y / 2) / fullSize.y);
                        param.style.width = Mathf.RoundToInt(width * size.x / fullSize.x);
                        param.style.height = Mathf.RoundToInt(param.style.width * size.y / size.x);
                        Debug.Log("创建用户信息按钮配置 : " + param.ToString());
                        MiniGameBridge.CreateUserInfoButton(param.ToString());
                    }
                },
                fail = (res) =>
                {
                    Debug.Log("获取授权信息失败，创建按钮点击获取");
                    //计算按钮位置和大小
                    var canvasScaler = trans.GetComponentInParent<CanvasScaler>();
                    var canvasTrans = canvasScaler.GetComponent<RectTransform>();
                    var fullSize = canvasTrans.sizeDelta;
                    var bs = RectTransformUtility.CalculateRelativeRectTransformBounds(canvasTrans, trans);
                    var center = new Vector2(fullSize.x / 2 + bs.center.x, fullSize.y / 2 - bs.center.y);
                    var size = bs.size;
                    var sys = WX.GetSystemInfoSync();
                    var width = (float)sys.screenWidth;
                    var height = (float)sys.screenHeight;
                    param.style.left = Mathf.RoundToInt(width * (center.x - size.x / 2) / fullSize.x);
                    param.style.top = Mathf.RoundToInt(height * (center.y - size.y / 2) / fullSize.y);
                    param.style.width = Mathf.RoundToInt(width * size.x / fullSize.x);
                    param.style.height = Mathf.RoundToInt(param.style.width * size.y / size.x);
                    Debug.Log("创建用户信息按钮配置 : " + param.ToString());
                    MiniGameBridge.CreateUserInfoButton(param.ToString());
                }
            });
        }

        public override void UserInfoButtonDestroy()
        {
            MiniGameBridge.DestroyUserInfoButton();
        }

        public override void UserInfoButtonHide()
        {
            MiniGameBridge.HideUserInfoButton();
        }

        public override void UserInfoButtonShow()
        {
            MiniGameBridge.ShowUserInfoButton();
        }

        public override void UserInfoButtonOffTap()
        {
            MiniGameBridge.OffTapUserInfoButton();
        }
    }
#endif
}
