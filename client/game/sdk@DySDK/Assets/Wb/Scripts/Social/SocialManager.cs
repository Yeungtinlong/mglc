
using System;
using System.Collections.Generic;
using UnityEngine;

namespace Wb
{
    // 分享
    public enum ShareType
    {
        ShareTypeBigPicture = 0, // 分享图片
        ShareTypeJumpLink = 1, // 分享链接
        ShareTypeMiniProgram = 2, // 分享小程序
        ShareTypeText = 3, // 分享文本
        ShareTypeVideo = 4, // 分享视频
        ShareTypeGIF = 5, // 分享动图
    }

    // 分享
    public enum QQShareType
    {
        qq = 0, // 转发到手q通讯录
        qqFastShare = 1, // 快速转发至来源的聊天窗口
        qqFastShareList = 2, // 快速转发列表
        qzone = 3, // 转发到空间
        wechatFriends = 4, // 转发到微信好友
        wechatMoment = 5, // 转发到微信朋友圈
    }

    //打开微信客服状态码
    public enum WxCustomerStatus
    {
        WxOk = 1000, // 打开成功
        WxNotInstall = 1001, // 未安装微信
        WxLow = 1002, // 微信版本过低，不支持打开客服
    }

    // 登录类型
    public enum LoginType
    {
        TYPE_NULL = 0,
        TYPE_WX = 1,
        TYPE_DY = 1,
        TYPE_QQ = 2,
        TYPE_FACEBOOK = 3,
        TYPE_MSDK = 4,
        TYPE_AliGame = 5,
        TYPE_Downjoy = 6,
        TYPE_Vivo = 7,
        TYPE_AliPay = 8,
        TYPE_Common = 9,
        TYPE_Huawei  = 10,
        TYPE_Xiaomi  = 11,
        TYPE_Oppo = 12,
        CopyRight = 13 // 版号包登录
    }
    /// <summary>
    /// 分享结果状态
    /// </summary>
    public enum ShareStatus
    {
        FAIL = 0,
        SUCCESS = 1,
        CANCEL = 2
    }

    [Serializable]
    public class SocialUserInfo
    {
#if UNITY_WEBGL || DY_MINI_GAME
        //小游戏返回
        public string nickName = "";
        public string gender = "";
        public string language = "";
        public string city = "";
        public string province = "";
        public string country = "";
        public string avatarUrl = "";
        public string GetNickName() { return nickName; }
        public string GetGender() { return gender; }
        public string GetLanguage() { return language; }
        public string GetCity() { return city; }

        public string GetProvince() { return province; }
        public string GetCountry() { return country; }
        public string GetHeadImgUrl() { return avatarUrl; }
#else
        public string openid = "";
        public string accesstoken = "";
        public string nickname = "";
        public string headimgUrl = "";
        public string GetOpenId() { return openid; }
        public string GetAccessToken() { return accesstoken; }
        public string GetNickName() { return nickname; }
        public string GetHeadImgUrl() { return headimgUrl; }
#endif
        public override string ToString() { return JsonUtility.ToJson(this); }
    }

    // [Extend.MonoSingletonPath("[Framework]/SocialManager")]
    public class SocialManager : Extend.MonoSingleton<SocialManager,SocialBase>, Extend.SingletonInterface<SocialManager>
    {
        private Action<bool> _loginCallFun;

        //private Action<bool,string> getUserInfoCallFun = null;

        /// <summary>
        /// 获取用户信息回调
        /// </summary>
        /// <param name="result">true成功；false失败</param>
        /// <param name="userInfo">SocialUserInfo 类型</param>
        public delegate void UserInfoCallback(bool result, SocialUserInfo userInfo);
        private UserInfoCallback _getUserInfoCallFun;

        public void init()
        {
            if (mInterface == null)
            {
#if DY_MINI_GAME
                mInterface = new SocialDy();
#elif KS_MINI_GAME
                mInterface = new SocialKs();
#elif UNITY_EDITOR
                mInterface = new SocialPc();
#elif UNITY_WEBGL
                mInterface = new SocialWeb();
#else
                mInterface = new SocialPc();
#endif
                mInterface.init();
            }
        }

        //TYPE_NULL = 0;
        //TYPE_WX = 1;
        //TYPE_QQ = 2;
        //TYPE_FACEBOOK = 3;
        //TYPE_MSDK = 4;
        //TYPE_AliGame = 5;
        //TYPE_Downjoy = 6;
        //TYPE_Vivo = 7;
        //TYPE_AliPay = 8;
        //TYPE_Common = 9;
        /// <summary>
        /// 登录
        /// </summary>
        /// <param name="loginType">登录类型</param>
        /// <param name="callFun">通知回调</param>
        public void Login(LoginType loginType = LoginType.TYPE_WX, Action<bool> callFun  = null)
        {
            _loginCallFun = callFun;
            mInterface.Login((int)loginType);
        }

        /// <summary>
        /// 获取用户信息
        /// </summary>
        /// <param name="loginType">登录类型</param>
        /// <param name="callFun">通知回调</param>
        public void GetUserInfo(LoginType loginType = LoginType.TYPE_WX, UserInfoCallback callFun = null)
        {
            _getUserInfoCallFun = callFun;
            mInterface.GetUserInfo((int)loginType);
        }

        /*
            *  platform : String       TYPE_WX = 1  TYPE_QQ = 2  TYPE_FACEBOOK = 3
            *  shareTo : String        分享到对话:0   朋友圈：1  收藏：2
            *  url : String            点击跳转地址
            *  title : String          文字标题
            *  text : String           文字内容
            *  imagePath : String      分享的图片路径
            *  imageUrl : String       分享的图片地址
            *  thumbImage : String     分享的图片路径
            *  shareType : String      分享的类型 ShareTypeBigPicture = 0   ShareTypeJumpLink = 1     ShareTypeMiniProgram = 2        ShareTypeText = 3
        */
        public void Share(Dictionary<string, string> attributes)
        {
            mInterface.Share(attributes);
        }

        public void LoginCallBack(string result)
        {
            if (_loginCallFun == null) return;
            Debug.Log("Social LoginCallBack result = " + result);
            var isSuccess = result.Equals("true");
            _loginCallFun(isSuccess);
            _loginCallFun = null;
        }

        public void GetUserInfoCallBack(string result)
        {
            if (_getUserInfoCallFun == null) return;
            Debug.Log("Social result = " + result);
            var isSuccess = result.EndsWith("#true");
            var info = isSuccess ? result.Substring(0, result.Length - 5) : null;
            var userInfo = (string.IsNullOrEmpty(info) || info.Trim().Length == 0) ? new SocialUserInfo() : JsonUtility.FromJson<SocialUserInfo>(info);

            _getUserInfoCallFun(isSuccess, userInfo);
            _getUserInfoCallFun = null;
#if UNITY_WEBGL
            UserInfoButtonDestroy();
#endif
        }

        /// <summary>
        /// 打开微信客服接口
        /// 调用该接口前需调用微信登录接口，在登录成功的回调里调用打开微信客服接口。
        /// 直接调用打开微信客服接口有几率不会直接跳转到微信客服聊天界面。
        /// 参考：https://vimedia.feishu.cn/wiki/wikcnLtqz4BGJ0fjetct0NyxJ1e#Z9MGWV
        /// 回调code和回调信息msg
        /// code 1000，msg 打开成功
        /// code 1001，msg 未安装微信
        /// code 1002，msg 微信版本过低，不支持打开客服
        /// 具体返回的msg信息，以回调为准.
        /// </summary>
        /// <param name="companyId">微信企业id</param>
        /// <param name="costumerUrl">客服跳转地址</param>
        /// <param name="callFun">回调</param>
        public void OpenWxCustomer(string companyId, string costumerUrl, Action<int, string> callFun) 
        {
            _wxConsumerCallFun = callFun;
            mInterface.OpenWxCustomer(companyId, costumerUrl);
        }

        private Action<int, string> _wxConsumerCallFun;
        public void WxConsumerCallBack(string result)
        {
            if (_wxConsumerCallFun == null) return;
            Debug.Log("Social WxConsumerCallBack result = " + result);
            if (result.IndexOf('#') <= 0) return;
            //打开微信客服回调
            var paramList = result.Split(new char[] { '#' }, 2);
            var code = paramList[0];
            var info = paramList[1];
                _wxConsumerCallFun(int.Parse(code), info);
                _wxConsumerCallFun = null;
        }
        
        private Action<ShareStatus> _shareCallback;

        /// <summary>
        /// 小游戏-主动分享接口
        /// </summary>
        /// <param name="shareName">分享策略名称</param>
        /// <param name="userData"></param>
        /// <param name="callback"></param>
        public void ShareAppMessage(string shareName, string userData = "", Action<ShareStatus> callback = null)
        {
            _shareCallback = callback;
            mInterface.ShareAppMessage(shareName, userData);
        }

        /// <summary>
        /// 小游戏-主动分享接口
        /// </summary>
        /// <param name="shareName">分享策略名称</param>
        /// <param name="userData"></param>
        /// <param name="shareType">分享类型 qq qqFastShare qqFastShareList qzone wechatFriends wechatMoment</param>
        public void ShareAppMessage(string shareName, string userData, QQShareType shareType)
        {   
            mInterface.ShareAppMessage(shareName, userData, shareType.ToString());
        }

        /// <summary>
        /// 小游戏-右上角分享接口
        /// </summary>
        /// <param name="shareName">分享策略名称</param>
        /// <param name="userData"></param>
        /// <param name="callback"></param>
        public void OnShareAppMessage(string shareName, string userData = "", Action<ShareStatus> callback = null)
        {
            _shareCallback = callback;
            mInterface.OnShareAppMessage(shareName, userData);
        }

        public void ShareAppMessageCallBack(ShareStatus status)
        {
            _shareCallback?.Invoke(status);
        }

#if UNITY_WEBGL
        /// <summary>
        /// 小游戏-获取关系链互动数据
        /// </summary>
        /// <param name="keys">"[\"1\", \"2\"]" json格式数组字符串key必须为1-50的数字</param>
        /// <param name="func">int状态码1成功、0失败、-1由于网络或其他原因导致，string返回的信息</param>
        public void GetUserInteractiveStorage(string keys, Action<int, string> func) 
        { 
            _interactiveCallFun = func;
            mInterface.GetUserInteractiveStorage(keys);
        }

        /// <summary>
        /// 小游戏-设置关系链互动数据
        /// </summary>
        /// <param name="kvList">:"[{\"key\":\"1\",\"value\":\"100\"}]" key必须为1-50的数字</param>
        /// <param name="func">int状态码1成功、0失败、-1由于网络或其他原因导致，string返回的信息</param>
        public void SetUserInteractiveStorage(string kvList, Action<int, string> func) 
        { 
            _interactiveCallFun = func;
            mInterface.SetUserInteractiveStorage(kvList);
        }

        /// <summary>
        /// 守护球球新增获取游戏圈信息
        /// </summary>
        public void GetGameClubData(Action<int, string> func)
        {
            _interactiveCallFun = func;
            mInterface.GetGameClubData();
        }

        // 获取关系链互动数据
        private Action<int, string> _interactiveCallFun;
        public void InteractiveCallBack(string result)
        {
            // 1成功、0失败、-1由于网络或其他原因导致
            if (_interactiveCallFun == null) return;
            Debug.Log("Social InteractiveCallBack result = " + result);
            if (result.IndexOf('#') <= 0) return;
            var paramList = result.Split(new char[] { '#' }, 3);
            var action = paramList[0];
            var code = paramList[1];
            var info = paramList[2];
            switch (code)
            {
                case "0":
                    break;
                case "1":
                    break;
                case "-1":
                    break;
            }
            _interactiveCallFun(int.Parse(code), info);
            _interactiveCallFun = null;
        }

        /// <summary>
        /// 创建用户信息按钮
        /// </summary>
        /// <param name="rect">按钮显示区域</param>
        /// <param name="param">按钮对象</param>
        /// <param name="callFun">回调</param>
        public void UserInfoButtonCreate(RectTransform rect, UserInfoButton param, UserInfoCallback callFun = null)
        {
            _getUserInfoCallFun = callFun;
            mInterface.UserInfoButtonCreate(rect, param);
        }

        /// <summary>
        /// 销毁用户信息按钮
        /// </summary>
        public void UserInfoButtonDestroy()
        {
            mInterface.UserInfoButtonDestroy();
        }

        /// <summary>
        /// 隐藏用户信息按钮
        /// </summary>
        public void UserInfoButtonHide()
        {
            mInterface.UserInfoButtonHide();
        }

        /// <summary>
        /// 显示用户信息按钮
        /// </summary>
        public void UserInfoButtonShow()
        {
            mInterface.UserInfoButtonShow();
        }

        /// <summary>
        /// 移除用户信息按钮的点击事件的监听函数
        /// </summary>
        public void UserInfoButtonOffTap()
        {
            mInterface.UserInfoButtonOffTap();
        }
#endif
    }
}