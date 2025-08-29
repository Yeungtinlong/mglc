using System;
using System.Xml;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.Events;
using UnityEngine.SceneManagement;
using UnityEngine.UI;

#if DY_MINI_GAME
using StarkSDKSpace;
#endif

namespace Wb
{
    //全局参数
    public static class Data
    {
        public static string openid = "";
        public static string ptOpenid = "";
        public static string unionid = "";
        public static string usercode = "";  
        public static string opencode = "";
        public static string provider = "";
        public static string appid = "";
        public static string appKey = "";
        public static string offerId = "";
        public static string cloudEnv = "";
        public static string channel = "";
        public static string dnsdkVersion = "v2.2.6";
        public static int payRate = 10;
        public static bool isRelax = false;
        public static Dictionary<string, string> mQuery = new Dictionary<string, string>();
        public static bool isAdLoading = false; //广告加载状态
    }
    // 敏感词
    public enum SensitiveWordType
    {
        Pass = 0, // 无
        Risky = 1, // 敏感词
        Review = 2, // 非法词
        Fail = 3 // 接口调用失败
    }
    // 移动兑换积分
    public enum CallBackType
    {
        Notice = 0, // 通知用户请求 回调
        Points = 1, // 获取积分数据 回调
        Report = 2, //上报 回调
        ProductData = 3, // 积分v2获取商品列表 回调
        OrderData = 4, // 积分v2获取订单列表 回调
        LostOrderData = 5, // 积分v2获取未发货订单列表 回调
        UpdateOrderState = 6, // 积分v2更新订单列表状态 回调
    }
    // 问卷调查资源加载状态
    public enum SurveyResState
    {
        UnLoad = 0, // 未开始加载
        Loading = 1, // 加载中
        Loaded = 2, // 加载完毕
        LoadFail = 3, // 加载失败
    }

    // 新版使用状态code
    // Success = 200, // 成功
    // ParamError = 401, // param is error 参数验证不通过
    // UnOperate = 402, // 无效操作
    // Invalid = 403, // 兑换码无效
    // NetError = 404, // 网络错误
    // Used = 405, // 兑换失败，当前兑换码已经被使用过了
    // UnUse = 406, // 当前兑换码已经失效
    // Repeat = 407, // 不能重复使用
    // UnExist = 408, // 兑换码不存在
    // Busy = 505, // 系统繁忙
    // 旧版使用状态code
    // UnUse = -1, // -1 异常，未使用
    // UnExist = 0, // 0兑换码不存在
    // Success = 1, // 1成功
    // Repeat = 2, // 2不能重复使用
    // ParamError = 3, // 3参数错误
    // NetError = 4, // 4网络错误
    // 兑换码状态
    public enum CDKeyState
    {
        Success = 200, // 成功
        ParamError = 401, // param is error 参数验证不通过
        UnOperate = 402, // 无效操作
        Invalid = 403, // 兑换码无效
        NetError = 404, // 网络错误
        Used = 405, // 兑换失败，当前兑换码已经被使用过了
        UnUse = 406, // 当前兑换码已经失效
        Repeat = 407, // 不能重复使用
        UnExist = 408, // 兑换码不存在
        Busy = 505, // 系统繁忙
    }

    //中度游戏用户系统
    //0：游客；1：微信；2：QQ；3：邮箱；4、手机号
    public enum AccountType
    {
        Travel = 0, // 0游客
        WeChat = 1, // 1微信
        DouYin = 1, // 1抖音
        QQ = 2, // 2QQ
        Email = 3, // 3邮箱
        Phone = 4, // 4手机号
        Mini = 5, // 5小游戏
        Downjoy = 6, // 
        Vivo = 7,
        AliPay = 8,
        Common = 9,
        Huawei  = 10,
        Xiaomi  = 11,
        Oppo = 12,
        CopyRight = 13 //版号包登录
    }
    
    public class OrdertListItem
    {
        public string kbOrderId { get; set; }
        public string orderId { get; set; }
        public string productId { get; set; }
        public int quantity { get; set; }
    }
    public class Order
    {
        public List<OrdertListItem> ordertList { get; set; }
    }

    public class ReportInfo
    {
        public string msg { get; set; }
        public string ret { get; set; }
    }

    [Serializable]
    public class UpdateInfo
    {
        public enum UpdateFlags { None, Force, Optional }
        public string server = "";
        /// <summary>
        /// 0-弹框刷新进度，1-通知栏刷新进度
        /// </summary>
        public string progressType = "";
        /// <summary>
        /// 更新标记，0不用更新，1强制更新，2选择更新
        /// </summary>
        public string flag = "";
        /// <summary>
        /// 更新地址
        /// </summary>
        public string downurl = "";
        public string domain = "";
        public string resultCode = "";
        public string notifyIcon = "";
        /// <summary>
        /// 更新版本
        /// </summary>
        public string version = "";
        /// <summary>
        /// 更新说明
        /// </summary>
        public string tips = "";
        /// <summary>
        /// 服务器地址
        /// </summary>
        /// <returns></returns>
        public string GetServer() { return server; }
        public string GetProgressType() { return progressType; }
        public bool CanUpdate() { return !(UpdateFlag() == UpdateFlags.None || string.IsNullOrEmpty(version) || version.Trim().Length == 0 || string.IsNullOrEmpty(downurl) || downurl.Trim().Length == 0); }
        public UpdateFlags UpdateFlag() { return flag == "2" ? UpdateFlags.Optional : flag == "1" ? UpdateFlags.Force : UpdateFlags.None; }
        /// <summary>
        /// 下载地址链接
        /// </summary>
        /// <returns></returns>
        public string GetDownurl() { return UpdateFlag() != UpdateFlags.None ? downurl : ""; }
        public string GetDomain() { return domain; }
        public string GetResultCode() { return resultCode; }
        /// <summary>
        /// app icon
        /// </summary>
        /// <returns></returns>
        public string GetNotifyIcon() { return notifyIcon; }
        /// <summary>
        /// app 版本
        /// </summary>
        /// <returns></returns>
        public string GetVersion() { return UpdateFlag() != UpdateFlags.None ? version : ""; }
        /// <summary>
        /// 更新提示
        /// </summary>
        /// <returns></returns>
        public string GetTips() { return tips; }

        public override string ToString() { return JsonUtility.ToJson(this); }
    }

    [Serializable]
    public class GameConfig
    {
        /// <summary>
        /// true-打开 其他-关闭
        /// </summary>
        public string vigame_ad_flag;
        /// <summary>
        /// 游戏设置
        /// </summary>
        public string config;
        /// <summary>
        /// 提现开关
        /// </summary>
        public string cash;
        /// <summary>
        /// 误点控制
        /// </summary>
        public string late_config;
        /// <summary>
        /// 关卡广告自动弹出控制
        /// </summary>
        public string level_config;
    }

    [Serializable]
    public class PushListItem
    {
        /// <summary>
        /// 推广游戏介绍
        /// </summary>
        public string gameIntroduce;
        /// <summary>
        /// 推广的小游戏ID（oppo平台为打开的小游戏包名
        /// </summary>
        public string pushAppID;
        /// <summary>
        /// 
        /// </summary>
        public string extraData;
        /// <summary>
        /// 打开小程序的路径
        /// </summary>
        public string openPath;
        /// <summary>
        /// 图片地址
        /// </summary>
        public string icon;
        /// <summary>
        /// 游戏星级指数
        /// </summary>
        public string gameStar;
        /// <summary>
        /// 
        /// </summary>
        public string plist;
        /// <summary>
        /// 推广游戏名称
        /// </summary>
        public string gameName;
        /// <summary>
        /// 保留参数
        /// </summary>
        public string param;
        /// <summary>
        /// 打开的小游戏推广图
        /// </summary>
        public string pushImage;
        /// <summary>
        /// 额外的参数
        /// </summary>
        public string extra;
        /// <summary>
        /// 广告推广区分唯一id （统计可以使用）
        /// </summary>
        public string id;
        /// <summary>
        /// 1、image 2、url 3、miniprogram 4、none 5、miniprogram2 6、contact 7、banner 8、account
        /// </summary>
        public string open;
        /// <summary>
        /// 位置
        /// </summary>
        public string placement;
    }

    [Serializable]
    public class PushConfig
    {
        /// <summary>
        /// 游戏自定义配置开关等(vigame_ad_flag【广告开关】/config【游戏设置】/late_config【误点控制】/cash【提现开关】/level_config【关卡广告自动弹出控制】)
        /// </summary>
        public GameConfig gameConfig;
        /// <summary>
        /// splash广告互推列表
        /// </summary>
        public List<PushListItem> splashList;
        /// <summary>
        /// 主页的更多游戏广告图
        /// </summary>
        public List<PushListItem> moregameList;
        /// <summary>
        /// 
        /// </summary>
        public List<PushListItem> plaquetimesList;
        /// <summary>
        /// 滚动icon栏广告图
        /// </summary>
        public List<PushListItem> fungameList;
        /// <summary>
        /// 分发页的更多游戏广告图
        /// </summary>
        public List<PushListItem> moregroupList;
        /// <summary>
        /// 分发页的大图滚动列表
        /// </summary>
        public List<PushListItem> hotgameList;
        /// <summary>
        /// 该项目的状态 development(开发) auditing(审核中) running(上线运作中)
        /// </summary>
        public string projectStatus;
        /// <summary>
        /// 概率
        /// </summary>
        public string plaqueRate;
        /// <summary>
        /// banner广告互推列表
        /// </summary>
        public List<PushListItem> bannerList;
        /// <summary>
        /// plaque广告互推列表
        /// </summary>
        public List<PushListItem> plaqueList;
        /// <summary>
        /// icon广告互推列表
        /// </summary>
        public List<PushListItem> iconList;
        /// <summary>
        /// 页面顶部广告图、大图类型
        /// </summary>
        public List<PushListItem> topList;
        /// <summary>
        /// 首页侧边栏热门推荐位置
        /// </summary>
        public List<PushListItem> grouppageList;
        /// <summary>
        /// 主页底部的滚动互推列表
        /// </summary>
        public List<PushListItem> bottomList;
        /// <summary>
        /// video广告互推列表
        /// </summary>
        public List<PushListItem> videoList;
        /// <summary>
        /// 版本
        /// </summary>
        public string projectVer;
    }

    //场景枚举值（1 资料；2 评论；3 论坛；4 社交日志）
    public enum SceneType {
        Material = 1,
        Comment = 2,
        Forum = 3,
        SocialLog= 4
    }

    //用户系统分享数据
    [Serializable]
    public class GameSystemShareInfo {
        public string sharePos = ""; //分享位 posId
        public string shareLoginId = ""; // 分享邀请人loginId
        public string imageUrl = ""; //
        public string title = ""; //
        public string imageUrlId = ""; //
        public string shareGiftInfo = ""; //分享加密参数
        public override string ToString() { return JsonUtility.ToJson(this); }
    }
    
    [Serializable]
    public class AppInfo
    {
        private static string _appId;
        public static string AppId
        {
            get => _appId ?? "";
            set => _appId = value;
        }

        private static string _appKey;
        public static string AppKey
        {
            get => _appKey ?? "";
            set => _appKey = value;
        }
    }

    [Serializable]
    public class PrivacyConfig
    {
        // <param name="company">公司主体名称</param>
        public string company = "";
        // <param name="title">标题；isShowHeader为true时有效</param>
        public string title = "隐私政策";
        // <param name="headerBgColor">header背景颜色 #FFFFFFF；isShowHeader为true时有效</param>
        public string headerBgColor = "#1E90FF";
        // <param name="isShowHeader">是否显示Header；isShowHeader为true时有效</param>
        public bool isShowHeader = true;
    };
    
    [Serializable]
    public class PermissionItem
    {
        /// <summary>
        /// 权限名称
        /// </summary>
        public string permission = "";

        /// <summary>
        /// 权限状态
        /// 0申请成功
        /// 非0失败
        /// </summary>
        public int grantResult = -1;
    }
    [Serializable]
    public class Permission
    {
        /// <summary>
        /// 申请code
        /// </summary>
        public int requestCode = 0;

        /// <summary>
        /// 状态
        /// 0 授予权限
        /// 1 如果拒绝授予权限,且勾选了再也不提醒
        /// 2 去设置页面
        /// 3 requestCode非1
        /// </summary>
        public int status = -1;

        /// <summary>
        /// 权限列表
        /// </summary>
        public List<PermissionItem> list;
    }
    
    [Serializable]
    public class Location
    {
        public string city = "";
        public string country_code = "";
        public string country_name = "";
        public string latitude = "";
        public string longitude = "";
        public string province = "";
    }
    
    [Serializable]
    public class LocationInfo
    {
        public string ip = "";
        public Location location;
    }
    
    [Serializable]
    public class SafeArea
    {
        public int left = 0;
        public int top = 0;
        public int right = 0;
        public int bottom = 0;
        public override string ToString() { return JsonUtility.ToJson(this); }
    }
    
    
    // [Extend.MonoSingletonPath("[Framework]/CoreManager")]
    public class CoreManager : Extend.MonoSingleton<CoreManager, CoreBase>, Extend.SingletonInterface<CoreManager>
    {
        private Order order = null;
        public void init()
        {
            if (mInterface == null)
            {
#if DY_MINI_GAME
                mInterface = new CoreDy();
#elif KS_MINI_GAME
                mInterface = new CoreKs();
#elif UNITY_EDITOR
                mInterface = new CorePc();
#elif UNITY_WEBGL
                mInterface = new CoreWeb();
#else
                mInterface = new CorePc();
#endif
                mInterface.init();
            }
        }
        
        //小游戏开启定时器
        public float timer = 1.0f; //定时1s
        public void Update()
        {
            // Wb.Extend.Log.Debug("小游戏开启定时器");
            timer -= Time.deltaTime;
            if (timer <= 0)
            {
                //初始化定时器
                Extend.TimerTask.InitTimer();
                timer = 1.0f;
            }
        }

        /// <summary>
        /// 使用兑换码
        /// </summary>
        /// <param name="dhm">兑换码id</param>
        /// <param name="callFun">回调</param>
        public void UseCDKey(string dhm, Action<CDKeyState, string, string> callFun) { cdKeyCallFun = callFun; mInterface.UseCDKey(dhm); }

        /// <summary>
        /// 获取兑换码信息
        /// </summary>
        /// <param name="dhm">兑换码</param>
        /// <param name="callFun"></param>
        public void GetCDKeyInfo(string dhm, Action<CDKeyState, string, string> callFun)
        {
            cdKeyCallFun = callFun;
            mInterface.GetCDKeyInfo(dhm);
        }

        /// <summary>
        /// 打开web
        /// </summary>
        public void OpenActivityPage() { mInterface.OpenActivityPage(); }

        /// <summary>
        /// 打开公告
        /// </summary>
        public void OpenActivityNotice() { mInterface.OpenActivityNotice(); }

        /// <summary>
        /// 打开排行
        /// </summary>
        public void OpenRank() { mInterface.OpenRank(); }

        /// <summary>
        /// 打开用户协议
        /// </summary>
        public void OpenUserAgreement() { mInterface.OpenUserAgreement(); }

        /// <summary>
        /// 打开隐私政策
        /// </summary>
        public void OpenPrivacyPolicy() { mInterface.OpenPrivacyPolicy(); }

        /// <summary>
        /// 打开用户协议Web界面
        /// </summary>
        public void OpenUserAgreementByWeb() { mInterface.OpenUserAgreementByWeb(); }

        /// <summary>
        /// 打开不带公司名称的用户协议Web界面
        /// </summary>
        public void OpenUserAgreementNoCompany() { mInterface.OpenUserAgreementNoCompany(); }

        /// <summary>
        /// 打开反馈界面
        /// </summary>
        public void OpenFeedback() { mInterface.OpenFeedback(); }

        /// <summary>
        /// 打开反馈界面
        /// </summary>
        /// <param name="loginId">用户系统id</param>
        /// <param name="title">标题默认【用户反馈】</param>
        public void OpenFeedback(string loginId, string title = "") { mInterface.OpenFeedback(loginId, title); }
        public void OpenMarketPlus(string url, string param) { mInterface.OpenMarketPlus(url, param); }
        public void SumbitRankData(string userId, int level, int score, int usedCoins, int leftCoins) { mInterface.SumbitRankData(userId, level, score, usedCoins, leftCoins); }
        public void SetGameName(string gameName) { mInterface.SetGameName(gameName); }

        /// <summary>
        /// 获取app名称
        /// </summary>
        public string GetAppName() { return mInterface.GetAppName(); }

        /// <summary>
        /// 获取渠道
        /// </summary>
        public string GetChannel() { return mInterface.GetChannel(); }

        /// <summary>
        /// 获取项目id
        /// </summary>
        public string GetPrjid() { return mInterface.GetPrjid(); }

        /// <summary>
        /// 获取App id
        /// </summary>
        public string GetAppid() { return mInterface.GetAppid(); }

        /// <summary>
        /// 获取Lsn
        /// </summary>
        public string GetLsn() { return mInterface.GetLsn(); }

        /// <summary>
        /// 获取CLsn
        /// </summary>
        public string GetCLsn() { return mInterface.GetCLsn(); }

        /// <summary>
        /// 获取uuid
        /// </summary>
        public string GetUuid() { return mInterface.GetUuid(); }

        /// <summary>
        /// 获取imsi
        /// </summary>
        public string GetImsi() { return mInterface.GetImsi(); }

        /// <summary>
        /// 获取imei
        /// </summary>
        public string GetImei() { return mInterface.GetImei(); }

        /// <summary>
        /// 获取oaid
        /// </summary>
        public string GetOaid() { return mInterface.GetOaid(); }

        /// <summary>
        /// 获取androidId 或 iOS的idfv
        /// </summary>
        public string GetAndroidId() { return mInterface.GetAndroidId(); }

        /// <summary>
        /// 获取网络状态
        /// </summary>
        /// <returns>0 未知、1 网络为连接状态、2 TYPE_WIFI、3 TYPE_ETHERNET、4 TYPE_BLUETOOTH</returns>
        public int GetNetState() { return mInterface.GetNetState(); }

        /// <summary>
        /// 获取app key
        /// </summary>
        public string GetAppKey() { return mInterface.GetAppKey(); }

        /// <summary>
        /// 获取包名
        /// </summary>
        public string GetPackageName() { return mInterface.GetPackageName(); }

        /// <summary>
        /// 获取版本号
        /// </summary>
        public string GetVerName() { return mInterface.GetVerName(); }

        /// <summary>
        /// 审核开关
        /// </summary>
        /// <returns>bool true-非审核状态 false-审核中</returns>
        public bool GetAuditSwitch() { return mInterface.GetAuditSwitch(); }

        /// <summary>
        /// 根据key获取开关
        /// 0关；1开；为空则表示还未获取到开关配置，需延时获取
        /// </summary>
        /// <returns>0关；1开；为空则表示还未获取到开关配置，需延时获取</returns>
        public string GetCustomSwitch(string key) { return mInterface.GetCustomSwitch(key); }

        public void OpenUrl(string url) { mInterface.OpenUrl(url); }

        public void OpenInnerUrl(string url) { mInterface.OpenInnerUrl(url); }

        public void OpenDialogWeb(string url, string title) { mInterface.OpenDialogWeb(url, title); }

        public void OpenActivityWeb(string url, string title) { mInterface.OpenActivityWeb(url, title); }

        public void NotifyNotification(int id, string body, long fireDate, int unitInterval, Dictionary<string, string> userinfo) { mInterface.NotifyNotification(id, body, fireDate, unitInterval, userinfo); }

        public void CancleNotification(int id) { mInterface.CancleNotification(id); }

        public void CancleNotificationAll() { mInterface.CancleNotificationAll(); }

        public bool Fastmark() { return mInterface.Fastmark(); }

        public void JumpComment() { mInterface.JumpComment(); }

        /// <summary>
        /// 红包开关
        /// 0关；1开；为空则表示还未获取到开关配置，需延时获取
        /// </summary>
        /// <returns>0关；1开；为空则表示还未获取到开关配置，需延时获取</returns>
        public string GetRedPacketSwitch() { return GetCustomSwitch("redpacket"); }

        public void CloseAccount() { mInterface.CloseAccount(); }

        /// <summary>
        /// 获取游戏在线参数
        /// </summary>
        /// <param name="version">配置版本</param>
        /// <param name="callFun">回调</param>
        public void InitGameConfig(int version, GameConfigCallback callFun)
        {
            getGameConfigCallFun = callFun;
            mInterface.InitGameConfig(version);
        }

        /// <summary>
        /// 根据key获取参数
        /// </summary>
        /// <param name="key">关键字</param>
        /// <returns>参数值</returns>
        public string GetConfigValue(string key)
        {
            return mInterface.GetConfigValue(key);
        }
        public delegate void GameConfigCallback(bool result);
        GameConfigCallback getGameConfigCallFun = null;

        /// <summary>
        /// 设置获取游戏在线参数回调
        /// </summary>
        /// <param name="callFun">通知回调</param>
        [System.Obsolete("可直接在InitGameConfig接口中设置回调", true)]
        public void SetOnNewConfigFectched(GameConfigCallback callFun)
        {
            getGameConfigCallFun = callFun;
        }
        public void GetGameConfigCallBack(string result)
        {
            bool isSuccess = result.Equals("0");
            if(getGameConfigCallFun != null)
            {
                getGameConfigCallFun(isSuccess);
            }
            getGameConfigCallFun = null;
        }

        // 移动积分兑换 获取积分数据
        public void GetIntegralData(MobliePointsCallback callFun)
        {
            SetMobliePointsCallback(callFun);
            mInterface.GetIntegralData();
        }
        // 移动积分兑换 上报接口
        public void ReportIntegral(String json) { mInterface.ReportIntegral(json); }
        // 移动积分兑换 打开h5界面
        public void OpenIntegralActivity(IntegralCallback callFun)
        {
            SetIntegralCallback(callFun);
            mInterface.OpenIntegralActivity();
        }
        // 上报全部数据
        public void ReportIntegralAll(IntegralReportCallback callFun)
        {
            String json = "[";
            if (order != null)
            {
                foreach (var item in order.ordertList)
                {
                    json += "{\"orderId\":\"" + item.orderId + "\",\"status\":\"2\"},";
                }
                json = json.Substring(0, json.Length - 1);
                json += "]";

                Debug.Log("Integral Report = " + json);

                SetIntegralReportCallback(callFun);
                ReportIntegral(json);
            }
        }

        // 上报回调
        public delegate void IntegralReportCallback(int code, string msg, List<OrdertListItem> ordertList);
        IntegralReportCallback getIntegralReportCallFun = null;
        public void SetIntegralReportCallback(IntegralReportCallback callFun)
        {
            getIntegralReportCallFun = callFun;
        }

        // 积分回调
        public delegate void MobliePointsCallback(List<OrdertListItem> ordertList);
        MobliePointsCallback getMobliePointsCallFun = null;
        public void SetMobliePointsCallback(MobliePointsCallback callFun)
        {
            getMobliePointsCallFun = callFun;
        }

        // 通知 回调
        public delegate void IntegralCallback(string result);
        IntegralCallback getIntegralCallFun = null;
        public void SetIntegralCallback(IntegralCallback callFun)
        {
            getIntegralCallFun = callFun;
        }
        public void GetIntegralDataCallBack(string result)
        {
#if UNITY_WEBGL
#else
            string[] paramList = result.Split(new char[] { '#' }, 2);
            string callBackType = paramList[0];
            string info = paramList[1];

            Debug.Log("Integral callType = " + callBackType);
            Debug.Log("Integral info = " + info);

            int value = -1;
            bool ret = int.TryParse(callBackType, out value);
            if (!ret)
            {
                return;
            }

            switch (value)
            {
                case (int)CallBackType.Notice:
                    if (info.Length > 0 && getIntegralCallFun != null)
                    {
                        getIntegralCallFun(info);
                        getIntegralCallFun = null;
                    }
                    break;

                case (int)CallBackType.Points:
                    if (info.Length > 0 && getMobliePointsCallFun != null)
                    {
                        order = Wb.LitJson.JsonMapper.ToObject<Order>(info);
                        getMobliePointsCallFun(order.ordertList);
                        getMobliePointsCallFun = null;
                    }
                    break;

                case (int)CallBackType.Report:
                    if (info.Length > 0 && getIntegralReportCallFun != null)
                    {
                        ReportInfo reportData = Wb.LitJson.JsonMapper.ToObject<ReportInfo>(info);
                        int code = -1;
                        ret = int.TryParse(reportData.ret, out code);
                        if (ret)
                        {
                            getIntegralReportCallFun(code, reportData.msg, order.ordertList);
                        }
                        getIntegralReportCallFun = null;
                    }
                    break;

                default:
                    var action = "" + value;
                    if (dicFunc.ContainsKey(action))
                    {
                        var cb = dicFunc[action].Dequeue();
                        if (cb != null) cb(info);
                    }
                    break;
            }
#endif
        }

        // 设置当前scene的名称
        public void GetSceneNameCallBack()
        {
            Scene scene = SceneManager.GetActiveScene();
            mInterface.setSceneName(scene.name);
            Debug.Log("scene name = " + scene.name);
        }

        /// <summary>
        /// 更新敏感词配置
        /// </summary>
        public void wordFilterUpdate()
        {
            mInterface.wordFilterUpdate();
        }

        /// <summary>
        /// 处理敏感词
        /// </summary>
        /// <param name="sentence">要处理的字符串</param>
        /// <returns>处理后的结果</returns>
        public string wordFilter(string sentence)
        {
            return mInterface.wordFilter(sentence);
        }

        // 积分模块是否打开
        public bool isRedeemEnable()
        {
            return mInterface.isRedeemEnable();
        }

        // 积分v2回调
        private Dictionary<string, Queue<IntegralV2Callback>> dicFunc = new Dictionary<string, Queue<IntegralV2Callback>>();

        public delegate void IntegralV2Callback(string result);

        public void SetIntegralV2Callback(string action, IntegralV2Callback callFun)
        {
            if (!dicFunc.ContainsKey(action))
            {
                dicFunc[action] = new Queue<IntegralV2Callback>();
            }
            dicFunc[action].Enqueue(callFun);
        }

        // 积分v2获取订单列表
        public void getOrderData(string outOrderId, IntegralV2Callback callFun)
        {
            SetIntegralV2Callback("" + (int)CallBackType.OrderData, callFun);
            mInterface.getOrderData(outOrderId);
        }

        // 积分v2获取商品列表
        public void getProductData(IntegralV2Callback callFun)
        {
            SetIntegralV2Callback("" + (int)CallBackType.ProductData, callFun);
            mInterface.getProductData();
        }

        // 积分v2获取未发货订单列表
        public void getLostOrderData(IntegralV2Callback callFun)
        {
            SetIntegralV2Callback("" + (int)CallBackType.LostOrderData, callFun);
            mInterface.getLostOrderData();
        }

        // 积分v2更新订单列表状态
        public void updateOrderState(string orderList, IntegralV2Callback callFun)
        {
            SetIntegralV2Callback("" + (int)CallBackType.UpdateOrderState, callFun);
            mInterface.updateOrderState(orderList);
        }

        // 积分v2打开h5页
        public void openNewIntegralActivity(string actJson)
        {
            mInterface.openNewIntegralActivity(actJson);
        }

        // 积分v2下单成功后回调
        public delegate void IntegralOutOrderIdCallback(string result);
        IntegralOutOrderIdCallback integralOutOrderIdCallFun = null;
        public void SetIntegralOutOrderIdCallback(IntegralOutOrderIdCallback callFun)
        {
            integralOutOrderIdCallFun = callFun;
        }
        public void IntegralOutOrderIdCallBack(string outOrderId)
        {
            if (outOrderId.Length > 0 && integralOutOrderIdCallFun != null)
            {
                integralOutOrderIdCallFun(outOrderId);
            }
        }

        /// <summary>
        /// 判断系统是否为鸿蒙系统
        /// </summary>
        /// <returns>true是；false否</returns>
        public bool GetIsHarmonyOs()
        {
            return mInterface.GetIsHarmonyOs();
        }

        /// <summary>
        /// 获取投放渠道
        /// </summary>
        /// <returns>notMatch和default，没匹配成功，为自然量用户</returns>
        public string GetBuyChannel() { return mInterface.getBuyChannel(); }

        /// <summary>
        /// 获取投放用户
        /// </summary>
        /// <returns>notMatch和default，没匹配成功，为自然量用户</returns>
        public string GetBuyUserId() { return mInterface.getBuyUserId(); }

        // 问卷调查 打开h5页
        public void openQuestionH5(string winId, QuestionCallback func)
        {
            SetQuestionCallBack("close", func);
            mInterface.openQuestionH5(winId);
        }

        public void getQuestionWinConfig(QuestionCallback func)
        {
            SetQuestionCallBack("queryPopList", func);
            mInterface.getQuestionWinConfig();
        }

        public SurveyResState getQuestionResState()
        {
            return (SurveyResState)mInterface.getQuestionResState();
        }

        public void getVerForNet(QuestionCallback func = null)
        {
            SetQuestionCallBack("downComplete", func);
            mInterface.getVerForNet();
        }

        private Dictionary<string, Queue<QuestionCallback>> dicQuestionFunc = new Dictionary<string, Queue<QuestionCallback>>();
        public void SetQuestionCallBack(string action, QuestionCallback callFun)
        {
            if (!dicQuestionFunc.ContainsKey(action))
            {
                dicQuestionFunc[action] = new Queue<QuestionCallback>();
            }
            dicQuestionFunc[action].Enqueue(callFun);
        }
        // 通知 回调
        public delegate void QuestionCallback(bool isSuc, string info);
        public void GetQuestionDataCallBack(string result)
        {
            Debug.Log("Question = " + result);
            string[] paramList = result.Split(new char[] { '#' }, 2);
            string action = paramList[0];
            string info = paramList[1];
            bool isSuc = false;
            if (dicQuestionFunc.ContainsKey(action))
            {
                if (action == "close")
                {
                    if (info == "0")
                    {
                        isSuc = false;
                    }
                    else
                    {
                        isSuc = true;
                    }
                }
                else
                {
                    if (info.Length > 1)
                    {
                        isSuc = true;
                    }
                }
                var cb = dicQuestionFunc[action].Dequeue();
                if (cb != null) cb(isSuc, info);
            }
        }

        // 兑换码回调
        private Action<CDKeyState, string, string> cdKeyCallFun = null;
        public void CDKeyCallBack(string param)
        {
            Debug.Log("CoreManager CDKey param = " + param);
            if (cdKeyCallFun == null) return;
            string[] paramList = param.Split(new char[] { '#' }, 3);
            string price = paramList[0];
            Debug.Log("CoreManager CDKey before code = " + paramList[1]);
            // 兼容老版本兑换码状态
            if (paramList[1].Equals("-1"))
            {
                // 当前兑换码已经失效
                paramList[1] = "406";
            }
            if (paramList[1].Equals("0"))
            {
                // 兑换码不存在
                paramList[1] = "408";
            }
            if (paramList[1].Equals("1"))
            {
                // 成功
                paramList[1] = "200";
            }
            if (paramList[1].Equals("2"))
            {
                // 不能重复使用
                paramList[1] = "407";
            }
            if (paramList[1].Equals("3"))
            {
                //参数验证不通过
                paramList[1] = "401";
            }
            if (paramList[1].Equals("4"))
            {
                // 网络错误
                paramList[1] = "404";
            }
            Debug.Log("CoreManager CDKey after code = " + paramList[1]);
            CDKeyState status = (CDKeyState)Convert.ToInt32(paramList[1]);
            string msg = paramList[2];

            cdKeyCallFun(status, price, msg);
            cdKeyCallFun = null;
        }

        // 产品-问卷调查
        public void openSurveyH5(string winId, SurveyCallback func)
        {
            SetSurveyCallBack("close", func);
            mInterface.openSurveyH5(winId);
        }

        public void getSurveyWinConfig(SurveyCallback func)
        {
            SetSurveyCallBack("queryPopList", func);
            mInterface.getSurveyWinConfig();
        }

        public SurveyResState getSurveyResState()
        {
            return (SurveyResState)mInterface.getSurveyResState();
        }

        public void getSurveyVerForNet(SurveyCallback func = null)
        {
            SetSurveyCallBack("downComplete", func);
            mInterface.getSurveyVerForNet();
        }

        private Dictionary<string, Queue<SurveyCallback>> dicSurveyFunc = new Dictionary<string, Queue<SurveyCallback>>();
        public void SetSurveyCallBack(string action, SurveyCallback callFun)
        {
            if (!dicSurveyFunc.ContainsKey(action))
            {
                dicSurveyFunc[action] = new Queue<SurveyCallback>();
            }
            dicSurveyFunc[action].Enqueue(callFun);
        }
        // 通知 回调
        public delegate void SurveyCallback(bool isSuc, string info);
        public void GetSurveyDataCallBack(string result)
        {
            Debug.Log("Survey = " + result);
            string[] paramList = result.Split(new char[] { '#' }, 2);
            string action = paramList[0];
            string info = paramList[1];
            bool isSuc = false;
            if (dicSurveyFunc.ContainsKey(action))
            {
                if (action == "close")
                {
                    if (info == "0")
                    {
                        isSuc = false;
                    }
                    else
                    {
                        isSuc = true;
                    }
                }
                else
                {
                    if (info.Length > 1)
                    {
                        isSuc = true;
                    }
                }
                var cb = dicSurveyFunc[action].Dequeue();
                if(cb != null) cb(isSuc, info);
            }
        }

        // 积分v3获取订单列表
        public void getOrderDataV3(string outOrderId, IntegralV2Callback callFun)
        {
            SetIntegralV2Callback("" + (int)CallBackType.OrderData, callFun);
            mInterface.getOrderDataV3(outOrderId);
        }

        // 积分v3获取商品列表
        public void getProductDataV3(IntegralV2Callback callFun)
        {
            SetIntegralV2Callback("" + (int)CallBackType.ProductData, callFun);
            mInterface.getProductDataV3();
        }

        // 积分v3获取未发货订单列表
        public void getLostOrderDataV3(IntegralV2Callback callFun)
        {
            SetIntegralV2Callback("" + (int)CallBackType.LostOrderData, callFun);
            mInterface.getLostOrderDataV3();
        }

        // 积分v3更新订单列表状态
        public void updateOrderStateV3(string orderList, IntegralV2Callback callFun)
        {
            SetIntegralV2Callback("" + (int)CallBackType.UpdateOrderState, callFun);
            mInterface.updateOrderStateV3(orderList);
        }

        // 积分v3打开h5页
        public void openNewIntegralActivityV3(string actJson)
        {
            mInterface.openNewIntegralActivityV3(actJson);
        }

        /// <summary>
        /// 获取Assets下文件内容
        /// </summary>
        /// <param name="fileName">Assets下文件名称</param>
        /// <returns>文件内容</returns>
        public string getAssetsFileData(string fileName)
        {
            return mInterface.getAssetsFileData(fileName);
        }

        /// <summary>
        /// 根据key获取GameConfig.xml的数据
        /// </summary>
        /// <param name="key">关键字</param>
        /// <returns>数据值</returns>
        public string getGameConfigXmlByKey(string key)
        {
            // get config
            string xml = getAssetsFileData("GameConfig.xml");
            if (xml.Length > 0)
            {
                XmlDocument xmlDoc = new XmlDocument();
                xmlDoc.LoadXml(xml);
                XmlNodeList node = xmlDoc.SelectSingleNode("root").ChildNodes;
                //遍历节点
                foreach (XmlElement config in node)
                {
                    string channel = GetChannel();
                    if (config.Name == channel)
                    {
                        foreach (XmlElement data in config.ChildNodes)
                        {
                            if (key == data.Name)
                            {
                                return data.InnerText;
                            }
                        }
                    }
                }
                return "";
            }
            return "";
        }

        // 通知 回调
        public delegate void ApkUpdateCallback(UpdateInfo updateInfo);
        private ApkUpdateCallback apkUpdateCallback = null;
        /// <summary>
        /// 设置apk更新回调，该回调须在游戏初始化时设置，以防回调不到。
        /// </summary>
        /// <param name="callFun"></param>
        public void SetApkUpdateInfoCallBack(ApkUpdateCallback callFun)
        {
            apkUpdateCallback = callFun;
        }

        /// <summary>
        /// apk更新回调接口
        /// </summary>
        /// <param name="info"></param>
        public void ApkUpdateCallBack(string info)
        {
            Debug.Log("CoreManager ApkUpdateCallBack info = " + info);
            var updateInfo = (string.IsNullOrEmpty(info) || info.Trim().Length == 0) ? new UpdateInfo() : JsonUtility.FromJson<UpdateInfo>(info);
            if(apkUpdateCallback != null) apkUpdateCallback(updateInfo);

            apkUpdateCallback = null;
        }

        /// <summary>
        /// 获取apk更新弹窗信息
        /// </summary>
        /// <returns></returns>
        public UpdateInfo GetUpdateInfo()
        {
            string info = mInterface.getUpdateInfo();
            Debug.Log("ApkUpdate coremanager info = " + info);
            UpdateInfo updateInfo = (string.IsNullOrEmpty(info) || info.Trim().Length == 0) ? new UpdateInfo() : JsonUtility.FromJson<UpdateInfo>(info);
            Debug.Log("ApkUpdate UpdateInfo info = " + updateInfo.GetServer());
            return updateInfo;
        }

        /// <summary>
        /// 根据key获取ConfigVigame.xml中的值
        /// 
        /// </summary>
        /// <param name="key">关键字</param>
        /// <returns></returns>
        public string getConfigVigameValue(string key)
        {
            return mInterface.getConfigVigameValue(key);
        }

        /// <summary>
        /// 获取签名验证MD5
        /// </summary>
        /// <returns></returns>
        public string getSignMd5()
        {
            string ret = mInterface.getSignMd5();
            return ret;
        }

        /// <summary>
        /// 获取opengl版本
        /// </summary>
        /// <returns></returns>
        public string getOpenGLVersion()
        {
            return mInterface.getOpenGLVersion();
        }

        /// <summary>
        /// 打开deepLink
        /// </summary>
        /// <param name="openUrl">deepLink链接</param>
        /// <returns>false失败；true成功</returns>
        public bool openDeepLink(string openUrl)
        {
            int ret = mInterface.openDeepLink(openUrl);
            return ret == 1 ? true : false;
        }

        /// <summary>
        /// 打开支付宝DeepLink链接
        /// </summary>
        /// <returns>false失败；true成功</returns>
        public bool openZfbDp()
        {
            int ret = mInterface.openZfbDp();
            return ret == 1 ? true : false;
        }

        /// <summary>
        /// 获取动能id
        /// </summary>
        /// <returns>动能id</returns>
        public string GetDnid()
        {
            return mInterface.getDnid();
        }

        /// <summary>
        /// 设置c++日志开关
        /// </summary>
        /// <param name="flag">false不打印；true打印</param>
        public void setIsShowLog(bool flag)
        {
            mInterface.setIsShowLog(flag);
        }

        public delegate void ReportUserDataCallback(bool ret, string result);
        private Dictionary<string, Queue<ReportUserDataCallback>> reportUserDataCallback = new Dictionary<string, Queue<ReportUserDataCallback>>();
        // 上报用户信息通知 回调
        /// <summary>
        /// 设置上报用户信息通知回调
        /// </summary>
        /// <param name="callFun"></param>
        public void SetReportUserDataCallback(string action, ReportUserDataCallback callFun)
        {
            if (!reportUserDataCallback.ContainsKey(action))
            {
                reportUserDataCallback[action] = new Queue<ReportUserDataCallback>();
            }
            reportUserDataCallback[action].Enqueue(callFun);
        }

        /// <summary>
        /// 上报用户信息
        /// </summary>
        /// <param name="userId">用户唯一id</param>
        /// <param name="json">信息必须为json格式</param>
        /// <param name="callFun">回调<ret, info>ret：bool, info：json数据</param>
        public void ReportUserData(string userId, string json, ReportUserDataCallback callFun)
        {
            SetReportUserDataCallback("update", callFun);
            mInterface.ReportUserData(userId, json);
        }

        /// <summary>
        /// 获取用户上报信息
        /// </summary>
        /// <param name="userId">用户唯一id</param>
        /// <param name="callFun">回调<ret, info>ret：bool, info：json数据</param>
        public void GetReportUserData(string userId, ReportUserDataCallback callFun)
        {
            SetReportUserDataCallback("getinfo", callFun);
            mInterface.GetReportUserData(userId);
        }
        
        public enum DataType
        {
            Wechat = 1,
            Game = 2
        }

        /// <summary>
        /// 更新微信信息
        /// </summary>
        /// <param name="userId">用户唯一id</param>
        /// <param name="wxHead"></param>
        /// <param name="nickName"></param>
        /// <param name="callFun"></param>
        /// <param name="dataType">数据类型 1：微信数据 2：游戏数据</param>
        public void UpdateWxInfoUserData(string userId, string wxHead, string nickName, ReportUserDataCallback callFun, DataType dataType = DataType.Wechat)
        {
            SetReportUserDataCallback("updateWxInfo", callFun);
            mInterface.UpdateWxInfoUserData(userId, wxHead, nickName, dataType == DataType.Wechat ? "1" : "2");
        }

        /// <summary>
        /// 获取回流邀请配置及奖励详情
        /// </summary>
        /// <param name="userId">用户唯一id</param>
        /// <param name="callFun"></param>
        public void ShareConfigUserData(string userId, ReportUserDataCallback callFun)
        {
            SetReportUserDataCallback("shareConfig", callFun);
            mInterface.ShareConfigUserData(userId);
        }

        /// <summary>
        /// 回流邀请领取奖励
        /// </summary>
        /// <param name="userId">用户唯一id</param>
        /// <param name="posId">邀请分享的位置id</param>
        /// <param name="callFun"></param>
        public void ReceiveAwardUserData(string userId, string posId, ReportUserDataCallback callFun)
        {
            SetReportUserDataCallback("receiveAward", callFun);
            mInterface.ReceiveAwardUserData(userId, posId);
        }
        
        /// <summary>
        /// 行榜提交分数
        /// </summary>
        /// <param name="userId">用户唯一id</param>
        /// <param name="score">分数</param>
        /// <param name="callFun"></param>
        public void UpScoreUserData(string userId, int score, ReportUserDataCallback callFun)
        {
            SetReportUserDataCallback("upScore", callFun);
            mInterface.UpScoreUserData(userId, score.ToString());
        }
        
        /// <summary>
        /// 行榜提交分数
        /// </summary>
        /// <param name="userId">用户唯一id</param>
        /// <param name="pageNum">当前页数</param>
        /// <param name="callFun"></param>
        public void RankListUserData(string userId, int pageNum, ReportUserDataCallback callFun)
        {
            SetReportUserDataCallback("rankList", callFun);
            mInterface.RankListUserData(userId, pageNum.ToString());
        }

        /// <summary>
        /// 注册登录
        /// </summary>
        /// <param name="openId">微信方式注册时使用</param>
        /// <param name="wxName">>微信方式注册时使用</param>
        /// <param name="wxHead">>微信方式注册时使用</param>
        /// <param name="accountType">0：游客；1：微信；2：QQ；3：邮箱；4、手机号；5 小游戏</param>
        /// <param name="lv"></param>
        /// <param name="level"></param>
        /// <param name="gold"></param>
        /// <param name="itemList"></param>
        /// <param name="callFun">回调<ret, info>ret：bool, info：json数据</param>
        [System.Obsolete("此方法已过时，请使用非Dictionary参数的gameSystemLogin方法替代", true)]
        public void gameSystemLogin(string openId, string wxName, string wxHead, AccountType accountType, int lv, int level, int gold, Dictionary<string, string> itemList, ReportUserDataCallback callFun)
        {
            SetReportUserDataCallback("login", callFun);
            mInterface.gameSystemLogin("", "", "", lv, level, gold, (int)accountType, itemList, openId, wxName, wxHead);
        }

        /// <summary>
        /// 注册登录
        /// </summary>
        /// <param name="openId">微信方式注册时使用</param>
        /// <param name="wxName">>微信方式注册时使用</param>
        /// <param name="wxHead">>微信方式注册时使用</param>
        /// <param name="accountType">0：游客；1：微信；2：QQ；3：邮箱；4、手机号</param>
        /// <param name="lv"></param>
        /// <param name="level"></param>
        /// <param name="gold"></param>
        /// <param name="itemList"></param>
        /// <param name="force">true强制登录</param>
        /// <param name="callFun">回调<ret, info>ret：bool, info：json数据</param>
        public void gameSystemLogin(string openId, string wxName, string wxHead, AccountType accountType, int lv, int level, int gold, string itemList, bool force, ReportUserDataCallback callFun)
        {
            SetReportUserDataCallback("login", callFun);
            mInterface.gameSystemLogin("", "", "", lv, level, gold, (int)accountType, itemList, openId, wxName, wxHead, force);
        }

        /// <summary>
        /// 用户数据迁移
        /// </summary>
        /// <param name="newLoginId">用户id</param>
        /// <param name="oldLv">等级</param>
        /// <param name="oldLevel">关卡</param>
        /// <param name="oldGold">代币</param>
        /// <param name="oldItemList">json道具列表</param>
        /// <param name="newOpenId">微信openId</param>
        /// <param name="newWxName">微信用户名</param>
        /// <param name="newWxHead">微信头像</param>
        /// <param name="callFun">回调(ret, info)ret：bool, info：json数据</param>
        public void gameSystemExchangeData(string newLoginId, int oldLv, int oldLevel, int oldGold, string oldItemList, string newOpenId, string newWxName, string newWxHead, ReportUserDataCallback callFun)
        {
            SetReportUserDataCallback("exchange", callFun);
            mInterface.gameSystemExchangeData(newLoginId, oldLv, oldLevel, oldGold, oldItemList, newOpenId, newWxName, newWxHead);
        }
        
        /// <summary>
        /// 查询
        /// </summary>
        /// <param name="loginId"></param>
        /// <param name="callFun"></param>
        public void gameSystemQuery(string loginId, ReportUserDataCallback callFun)
        {
            SetReportUserDataCallback("login", callFun);
            mInterface.gameSystemQuery(loginId);
        }

        /// <summary>
        /// 查询 1002
        /// </summary>
        /// <param name="loginId">注册登录返回的loginId</param>
        /// <param name="accountType"></param>
        /// <param name="itemList"></param>
        /// <param name="callFun">回调(ret, info) ret：bool, info：json数据</param>
        public void gameSystemQuery(string loginId, Wb.AccountType accountType, string itemList, ReportUserDataCallback callFun)
        {
            SetReportUserDataCallback("login", callFun);
            mInterface.gameSystemQuery(loginId, "", "", "", 0, 0, 0, (int)accountType, itemList, "", "", "");
        }

        /// <summary>
        /// 查询 1002
        /// </summary>
        /// <param name="loginId">注册登录返回的loginId</param>
        /// <param name="itemList"></param>
        /// <param name="callFun">回调<ret, info>ret：bool, info：json数据</param>
        public void gameSystemQuery(string loginId, Dictionary<string, string> itemList, ReportUserDataCallback callFun)
        {
            SetReportUserDataCallback("login", callFun);
            mInterface.gameSystemQuery(loginId, "", "", "", 0, 0, 0, 0, itemList, "", "", "");
        }

        /// <summary>
        /// 缓存上报接口(建议3分钟上报一次，服务端3分钟刷新一次用户在线状态，超过3分钟收不到则认为该用户已离线)
        /// </summary>
        /// <param name="loginId"></param>
        /// <param name="lv"></param>
        /// <param name="level"></param>
        /// <param name="gold"></param>
        /// <param name="itemList"></param>
        /// <param name="goldLog">json数组[{},{}]</param>
        /// <param name="toolLog">json数组[{},{}]</param>
        /// <param name="callFun">回调<ret, info>ret：bool, info：json数据</param>
        [System.Obsolete("此方法已过时，请使用非Dictionary参数的gameSystemReport方法替代", true)]
        public void gameSystemReport(string loginId, int lv, int level, int gold, Dictionary<string, string> itemList, string goldLog, string toolLog, ReportUserDataCallback callFun)
        {
            SetReportUserDataCallback("report", callFun);
            mInterface.gameSystemReport(loginId, lv, level, gold, itemList, goldLog, toolLog);
        }


        /// 上报
        /// </summary>
        /// <param name="loginId"></param>
        /// <param name="lv"></param>
        /// <param name="level"></param>
        /// <param name="gold"></param>
        /// <param name="itemList"></param>
        [System.Obsolete("此方法已过时，请使用去掉goldLog和toolLog参数的gameSystemReport方法替代", true)]
        public void gameSystemReport(string loginId, int lv, int level, int gold, string itemList, string goldLog, string toolLog, ReportUserDataCallback callFun)
        {
            SetReportUserDataCallback("report", callFun);
            mInterface.gameSystemReport(loginId, lv, level, gold, itemList, goldLog, toolLog);
        }

        /// 上报
        /// </summary>
        /// <param name="loginId"></param>
        /// <param name="lv"></param>
        /// <param name="level"></param>
        /// <param name="gold"></param>
        /// <param name="itemList"></param>
        public void gameSystemReport(string loginId, int lv, int level, int gold, string itemList, ReportUserDataCallback callFun)
        {
            SetReportUserDataCallback("report", callFun);
            mInterface.gameSystemReport(loginId, lv, level, gold, itemList, "", "");
        }

        /// <summary>
        /// 绑定微信/QQ/手机号/邮箱等接口
        /// </summary>
        /// <param name="loginId">登录id</param>
        /// <param name="accountId">微信openid、QQ的openid、手机号、邮箱地址</param>
        /// <param name="verifyCode">验证码</param>
        /// <param name="accountHead">头像</param>
        /// <param name="accountName">账号名称</param>
        /// <param name="accountType">账号类型1：微信；2：QQ；3：邮箱；4、手机号</param>
        public void gameSystemBind(string loginId, string accountId, string verifyCode, string accountHead, string accountName, AccountType accountType, ReportUserDataCallback callFun)
        {
            SetReportUserDataCallback("bind", callFun);
            mInterface.gameSystemBind(loginId, accountId, verifyCode, accountHead, accountName, (int)accountType);
        }

        /// <summary>
        /// 设置用户系统协议域名
        /// </summary>
        /// <param name="url"></param>
        /// <param name="version"></param>
        public void setGameSystemUrl(string url, string version = "2")
        {
            mInterface.setGameSystemUrl(url, version);
        }
        
#if UNITY_WEBGL || DY_MINI_GAME
        /// <summary>
        /// 小游戏-用户系统主动分享接口
        /// </summary>
        /// <param name="info">分享数据json格式</param>
        public void gameSystemShareAppMessage(GameSystemShareInfo info)
        {
            mInterface.gameSystemShareAppMessage(info.ToString());
        }
#endif
        /// <summary>
        /// 获取好友邀请分享配置接口
        /// </summary>
        /// <param name="loginId">登录id</param>
        public void gameSystemInviteShare(string loginId, ReportUserDataCallback callFun) 
        {
            SetReportUserDataCallback("inviteShare", callFun);
            mInterface.gameSystemInviteShare(loginId);
        }

        /// <summary>
        /// 领取好友邀请分享奖励接口
        /// </summary>
        /// <param name="loginId"></param>
        /// <param name="posId"></param>
        public void gameSystemInviteAward(string loginId, string posId, ReportUserDataCallback callFun) 
        {
            SetReportUserDataCallback("inviteAward", callFun);
            mInterface.gameSystemInviteAward(loginId, posId);
        }

        /// <summary>
        /// 获取礼包分享配置接口
        /// </summary>
        /// <param name="loginId"></param>
        public void gameSystemGiftPanel(string loginId, ReportUserDataCallback callFun) 
        {
            SetReportUserDataCallback("giftPanel", callFun);
            mInterface.gameSystemGiftPanel(loginId);
        }

        /// <summary>
        /// 生成礼包分享信息接口
        /// </summary>
        /// <param name="loginId"></param>
        public void gameSystemGiftShare(string loginId, ReportUserDataCallback callFun) 
        {
            SetReportUserDataCallback("giftShare", callFun);
            mInterface.gameSystemGiftShare(loginId);
        }

        /// <summary>
        /// 点击礼包分享卡片进入接口
        /// </summary>
        /// <param name="loginId"></param>
        public void gameSystemGiftEnter(string loginId, ReportUserDataCallback callFun) 
        {
            SetReportUserDataCallback("giftEnter", callFun);
            mInterface.gameSystemGiftEnter(loginId);
        }

        /// <summary>
        /// 礼包分享领取奖励接口
        /// </summary>
        /// <param name="loginId"></param>
        /// <param name="awardType">奖励类型 1:小礼包奖励 2:大礼包奖励</param>
        /// <param name="giftId">礼包id</param>
        /// <param name="shareGiftInfo">分享加密参数</param>
        public void gameSystemGiftAward(string loginId, string awardType, string giftId, string shareGiftInfo, ReportUserDataCallback callFun) 
        {
            SetReportUserDataCallback("giftAward", callFun);
            mInterface.gameSystemGiftAward(loginId, awardType, giftId, shareGiftInfo);
        }

        /// <summary>
        /// 用户系统授权更新微信信息接口
        /// </summary>
        /// <param name="loginId"></param>
        /// <param name="wxName"></param>
        /// <param name="wxHead"></param>
        /// <param name="callFun"></param>
        public void gameSystemUpdateWxInfo(string loginId, string wxName, string wxHead, ReportUserDataCallback callFun)
        {
            SetReportUserDataCallback("updateWxInfo", callFun);
            mInterface.gameSystemUpdateWxInfo(loginId, wxName, wxHead);
        }
        
        /// <summary>
        /// 用户系统排行榜配置接口
        /// </summary>
        /// <param name="loginId"></param>
        /// <param name="callFun"></param>
        public void gameSystemGetRankConfig(string loginId, ReportUserDataCallback callFun)
        {
            SetReportUserDataCallback("rankConfig", callFun);
            mInterface.gameSystemGetRankConfig(loginId);
        }
        
        /// <summary>
        /// 用户系统排行榜提交分数接口
        /// </summary>
        /// <param name="loginId"></param>
        /// <param name="rankId"></param>
        /// <param name="score"></param>
        /// <param name="callFun"></param>
        public void gameSystemUpdateRankScore(string loginId, string rankId, int score, ReportUserDataCallback callFun)
        {
            SetReportUserDataCallback("rankUpScore", callFun);
            mInterface.gameSystemUpdateRankScore(loginId, rankId, score);
        }

        /// <summary>
        /// 用户系统排行榜列表接口
        /// </summary>
        /// <param name="loginId"></param>
        /// <param name="rankId"></param>
        /// <param name="pageNum"></param>
        /// <param name="callFun"></param>
        public void gameSystemGetRankList(string loginId, string rankId, int pageNum, ReportUserDataCallback callFun)
        {
            SetReportUserDataCallback("rankList", callFun);
            mInterface.gameSystemGetRankList(loginId, rankId, pageNum);
        }

        /// <summary>
        /// 账号登录强制锁定接口
        /// </summary>
        /// <param name="loginId"></param>
        /// <param name="callFun"></param>
        public void gameSystemLockLogin(string loginId, ReportUserDataCallback callFun)
        {
            SetReportUserDataCallback("lock", callFun);
            mInterface.gameSystemLockLogin(loginId);
        }
        
        /// <summary>
        /// 用户系统获取服务器事件接口
        /// </summary>
        public void gameSystemGetServerTime(ReportUserDataCallback callFun)
        {
            SetReportUserDataCallback("time", callFun);
            mInterface.gameSystemGetServerTime();
        }
        
        /// <summary>
        /// 获取用户上报回调接口
        /// </summary>
        /// <param name="info"></param>
        public void ReportUserDataCallBack(string info)
        {
            Debug.Log("CoreManager GameParam ReportUserDataCallBack info = " + info);
            var paramList = info.Split(new char[] { '#' }, 3);
            var action = paramList[0];
            var ret = paramList[1];
            var desc = paramList[2]; //json字符串
            var isSuc = true;
            if (string.IsNullOrEmpty(desc) || ToolManager.Instance.IsJson(desc) == false)
            {
                desc = "";
            }
            if (reportUserDataCallback.ContainsKey(action))
            {
                if (ret.Equals("false"))
                {
                    isSuc = false;
                }
                var cb = reportUserDataCallback[action].Dequeue();
                if(cb != null) cb(isSuc, desc);
            }
        }

        /// <summary>
        /// 获取启动activities记录
        /// </summary>
        /// <returns></returns>
        public string GetTasksActivities()
        {
            return mInterface.getTasksActivities();
        }
        
        /// <summary>
        /// sdk初始化回调
        /// bool：是否初始化成功
        /// string：openId
        /// string：userCode
        /// </summary>
        private Action<bool, string, string> _sdkCallBack = null;
        
        /// <summary>
        /// 快手小游戏sdk初始化
        /// </summary>
        /// <param name="appid">动能appid</param>
        /// <param name="appKey">动能appkey</param>
        /// <param name="callBack">初始化回调bool：是否初始化成功；string：openId；string：userCode</param>
        /// <param name="payRate">根据小游戏平台配置支付时设置的支付比例（1：1、1：10、1：100）确认传1、10、100(未接支付随便填写)</param>
        /// <param name="isRelax">是否为超休闲游戏，超休本地获取openid后不会再重新请求</param>
        public void KsInit(string appid, string appKey, Action<bool, string, string> callBack , MiniPayRate payRate = MiniPayRate.Shi, bool isRelax = true)
        {
            _sdkCallBack = callBack;
            AppInfo.AppId = appid;
            AppInfo.AppKey = appKey;
            mInterface.miniGameInit(appid, appKey, "", "", (int)payRate, "", isRelax);
        }

        /// <summary>
        /// 抖音小游戏sdk初始化
        /// </summary>
        /// <param name="appid">动能appid</param>
        /// <param name="appKey">动能appkey</param>
        /// <param name="payRate">根据小游戏平台配置支付时设置的支付比例（1：1、1：10、1：100）确认传1、10、100</param>
        /// <param name="callBack">初始化回调bool：是否初始化成功；string：openId；string：userCode</param>
        /// <param name="isRelax">是否为超休游戏true是切换抖音账户不清空本地缓存false不是切换抖音账号清空本地缓存</param>
        public void DouYinInit(string appid, string appKey, Action<bool, string, string> callBack, MiniPayRate payRate = MiniPayRate.Shi, bool isRelax = false)
        {
            _sdkCallBack = callBack;
            AppInfo.AppId = appid;
            AppInfo.AppKey = appKey;
            mInterface.miniGameInit(appid, appKey, "", "", (int)payRate, "", isRelax);
        }

        /// <summary>
        /// 华为快应用sdk初始化
        /// </summary>
        /// <param name="appid">动能appid</param>
        /// <param name="appKey">动能appkey</param>
        /// <param name="offerId">平台侧申请的应用ID</param>
        /// <param name="payRate">根据小游戏平台配置支付时设置的支付比例（1：1、1：10、1：100）确认传1、10、100</param>
        /// <param name="callBack">初始化回调bool：是否初始化成功；string：openId；string：userCode</param>
        public void HuaWeiInit(string appid, string appKey, string offerId, Action<bool, string, string> callBack, MiniPayRate payRate = MiniPayRate.Shi)
        {
            _sdkCallBack = callBack;
            AppInfo.AppId = appid;
            AppInfo.AppKey = appKey;
            mInterface.miniGameInit(appid, appKey, offerId, "", (int)payRate, "", false);
        }
        
        /// <summary>
        /// QQ小游戏sdk初始化
        /// </summary>
        /// <param name="appid">动能appid</param>
        /// <param name="appKey">动能appkey</param>
        /// <param name="payRate">根据小游戏平台配置支付时设置的支付比例（1：1、1：10、1：100）确认传1、10、100</param>
        /// <param name="callBack">初始化回调bool：是否初始化成功；string：openId；string：userCode</param>
        public void QQInit(string appid, string appKey, Action<bool, string, string> callBack, MiniPayRate payRate = MiniPayRate.Shi)
        {
            _sdkCallBack = callBack;
            AppInfo.AppId = appid;
            AppInfo.AppKey = appKey;
            mInterface.miniGameInit(appid, appKey, "", "", (int)payRate, "", false);
        }
        
        /// <summary>
        /// 微信小游戏sdk初始化
        /// </summary>
        /// <param name="appid">动能appid</param>
        /// <param name="appKey">动能appkey</param>
        /// <param name="offerId">米大师侧申请的应用ID</param>
        /// <param name="cloudEnv">云函数的环境ID</param>
        /// <param name="payRate">根据小游戏平台配置支付时设置的支付比例（1：1、1：10、1：100）确认传1、10、100</param>
        /// <param name="callBack">sdk初始化回调bool：是否初始化成功；string：openId；string：userCode</param>
        /// <param name="gravityEngineToken">引力引擎token</param>
        public void WeChatInit(string appid, string appKey, string offerId, string cloudEnv, Action<bool, string, string> callBack, MiniPayRate payRate = MiniPayRate.Shi, string gravityEngineToken = null)
        {
            _sdkCallBack = callBack;
            AppInfo.AppId = appid;
            AppInfo.AppKey = appKey;
            mInterface.miniGameInit(appid, appKey, offerId, cloudEnv, (int)payRate, gravityEngineToken, false);
        }
        
        /// <summary>
        /// 通用小游戏sdk初始化
        /// </summary>
        /// <param name="appid">动能appid</param>
        /// <param name="appKey">动能appkey</param>
        /// <param name="offerId">米大师侧申请的应用ID</param>
        /// <param name="cloudEnv">云函数的环境ID</param>
        /// <param name="payRate">根据小游戏平台配置支付时设置的支付比例（1：1、1：10、1：100）确认传1、10、100</param>
        /// <param name="callBack">sdk初始化回调bool：是否初始化成功；string：openId；string：userCode</param>
        /// <param name="gravityEngineToken">引力引擎token</param>
        public void MiniGameInit(string appid, string appKey, string offerId, string cloudEnv, Wb.MiniPayRate payRate = Wb.MiniPayRate.Shi, Action<bool, string, string> callBack = null, string gravityEngineToken = null)
        {
            _sdkCallBack = callBack;
            AppInfo.AppId = appid;
            AppInfo.AppKey = appKey;
            mInterface.miniGameInit(appid, appKey, offerId, cloudEnv, (int)payRate, gravityEngineToken, false);
        }

        /// <summary>
        /// 通用小游戏sdk初始化
        /// </summary>
        /// <param name="appid">动能appid</param>
        /// <param name="appKey">动能appkey</param>
        /// <param name="offerId">米大师侧申请的应用ID</param>
        /// <param name="cloudEnv">云函数的环境ID</param>
        /// <param name="payRate">根据小游戏平台配置支付时设置的支付比例（1：1、1：10、1：100）确认传1、10、100</param>
        /// <param name="callBack">sdk初始化回调bool：是否初始化成功；string：openId；string：userCode</param>
        /// <param name="gravityEngineToken">引力引擎key</param>
        /// <param name="isRelax">是否为超休游戏</param>
        public void MiniGameInit(string appid, string appKey, MiniPayRate payRate = MiniPayRate.Shi, Action<bool, string, string> callBack = null, string gravityEngineToken = null, bool isRelax = false)
        {
            _sdkCallBack = callBack;
            AppInfo.AppId = appid;
            AppInfo.AppKey = appKey;
            mInterface.miniGameInit(appid, appKey, "", "", (int)payRate, gravityEngineToken, isRelax);
        }
        
        /// <summary>
        /// 微信小游戏sdk初始化回调
        /// </summary>
        /// <param name="info"></param>
        public void SdkInitCallBack(string info)
        {
            Debug.Log("DNSDK: CoreManager ======== SdkInitCallBack ======== info: " + info);
            var paramList = info.Split(new char[] { '#' }, 3);
            var ret = paramList[0] == "true";
            var openId = paramList[1];
            var userCode = paramList[2];
            if (_sdkCallBack == null) {
                Debug.LogError("DNSDK: CoreManager ======== SdkInitCallBack ======== 游戏没有设置初始化回调 info: " + info);
                return;
            }
            _sdkCallBack(ret, openId, userCode);
            _sdkCallBack = null;
        }

        /// <summary>
        /// 设置微信小游戏用户信息上报协议url地址
        /// </summary>
        /// <param name="url">协议地址</param>
        /// <param name="ver">版本</param>
        public void SetUserDataUrl(string url, int ver = 1)
        {
            mInterface.setUserDataUrl(url, ver);
        }

#if UNITY_WEBGL
        /// <summary>
        /// 订阅消息通知
        /// </summary>
        /// <param name="templateId">模板id，根据游戏后台的模板id</param>
        /// <param name="noticeTime">通知时间戳单位毫秒，时间为服务器时间</param>
        /// <param name="callFun">回调</param>
        /// <param name="url">订阅协议地址</param>
        public void SetSubscribe(string templateId, string noticeTime, ReportUserDataCallback callFun, string url = "")
        {
            if (string.IsNullOrEmpty(url))
            {
                Debug.Log("CoreManager setSubscribe 使用一次性订阅消息通知~");
                SetReportUserDataCallback("subscribe", callFun);
                mInterface.setSubscribe(templateId, noticeTime);
            }
            else
            {
                Debug.Log("CoreManager reportSubscribe 使用订阅消息通知~");
                SetReportUserDataCallback("reportSubscribe", callFun);
                mInterface.ReportSubscribe(url, templateId);
            }
        }
#endif

        /// <summary>
        /// iOS关闭实名认证弹窗
        /// </summary>
        public void CloseAutoAlertUserAuth()
        {
            mInterface.closeAutoAlertUserAuth();
        }

        /// <summary>
        /// iOS打开实名认证弹窗
        /// </summary>
        public void RealNameAuthStart()
        {
            mInterface.realNameAuthStart();
        }
#if UNITY_WEBGL
        /// <summary>
        /// 微信小游戏获取openid的hash值getOpenCode
        /// </summary>
        /// <returns></returns>
        public string GetOpenCode()
        {
            return mInterface.GetOpenCode();
        }
#endif
        /// <summary>
        /// 判断模块是否存在
        /// </summary>
        /// <param name="moduleName">完整的模块名和版本</param>
        /// <returns></returns>
        public bool IsExistModule(string moduleName)
        {
            return mInterface.IsExistModule(moduleName);
        }

        /// <summary>
        /// 打开营销调试页
        /// </summary>
        public void ShowYXDebugDialog()
        {
            mInterface.ShowYXDebugDialog();
        }

        /// <summary>
        /// 设置用户账号系统ID
        /// </summary>
        /// <param name="loginId">账号id</param>
        public void SetLoginId(string loginId)
        {
            mInterface.SetLoginId(loginId);
        }

#if UNITY_WEBGL
        /// <summary>
        /// 小游戏-调用sdk方法并携带返回值
        /// </summary>
        /// <param name="funcName">函数名称</param>
        /// <param name="arg1">参数1</param>
        /// <param name="arg2">参数2</param>
        /// <param name="arg3">参数3</param>
        /// <returns></returns>
        public string DnCallFuncReturn(string funcName, string arg1 = null, string arg2 = null, string arg3 = null)
        {
            return mInterface.DnCallFuncReturn(funcName, arg1, arg2, arg3);
        }

        private Action<PushConfig> pushConfigCallBack = null;
        /// <summary>
        /// 小游戏-获取互推配置
        /// </summary>
        /// <returns>返回互推PushConfig对象</returns>
        public void GetMiniPushConfig(Action<PushConfig> func)
        {
            pushConfigCallBack = func;
            mInterface.GetMiniPushConfig();
        }

        /// <summary>
        /// 小游戏-获取互推配置回调
        /// </summary>
        /// <param name="config"></param>
        public void PushConfigCallBack(string config)
        {
            var ret = (string.IsNullOrEmpty(config) || config.Trim().Length == 0) ? new PushConfig() : JsonUtility.FromJson<PushConfig>(config);
            if(pushConfigCallBack != null) pushConfigCallBack(ret);
            pushConfigCallBack = null;
        }

        // 小游戏-跳转小游戏回调
        private Action<bool, string> navigateCallFun = null;
        private Action<string> navigateCompleteFun = null;
        /// <summary>
        /// 小游戏-跳转小游戏
        /// </summary>
        /// <param name="eventId">互推事件id即列表名称</param>
        /// <param name="placement">位置</param>
        /// <param name="pushAppID">要打开的小程序appId</param>
        /// <param name="openPath">打开的页面路径</param>
        /// <param name="extraData">需要传递给目标小程序的数据</param>
        /// <param name="envVersion">要打开的小程序版本，仅在当前小程序为开发版或体验版时此参数有效</param>
        /// <param name="shortLink">小程序链接，当传递该参数后，可以不传 appId 和 path。链接可以通过【小程序菜单】->【复制链接】获取。</param>
        /// <param name="func">接口调用成功、失败回调</param>
        /// <param name="complete">接口调用结束的回调函数（调用成功、失败都会执行）</param>
        public void NavigateToMiniProgram(string eventId, string placement, string pushAppID, string openPath, string extraData, string envVersion, string shortLink, Action<bool, string> func = null, Action<string> complete = null)
        {
            navigateCallFun = func;
            navigateCompleteFun = complete;
            mInterface.navigateToMiniProgram(eventId, placement, pushAppID, openPath, extraData, envVersion, shortLink);
        }

        /// <summary>
        /// 小游戏-跳转小游戏回调
        /// </summary>
        /// <param name="info">回调信息</param>
        public void NavigateToMiniProgramCallBack(string info)
        {
            Debug.Log("CoreManager NavigateToMiniProgramCallBack info = " + info);
            string[] paramList = info.Split(new char[] { '#' }, 2);
            string action = paramList[0];
            string ret = paramList[1];
            if (action.Equals("success"))
            {
                if(navigateCallFun != null) navigateCallFun(true, ret);
                navigateCallFun = null;
            }
            else if (action.Equals("fail"))
            {
                if (navigateCallFun != null) navigateCallFun(false, ret);
                navigateCallFun = null;
            }
            else if (action.Equals("complete"))
            {
                if(navigateCompleteFun != null) navigateCompleteFun(ret);
                navigateCompleteFun = null;
            }
        }
#endif
        // 通用回调
        private Action<string> dataCallFun = null;
        public void DataCallBack(string info)
        {
            if (dataCallFun == null) return;
            dataCallFun(info);
            dataCallFun = null;
        }

        /// <summary>
        /// 获取服务器时间戳
        /// </summary>
        /// <param name="func">回调</param>
        public void GetServerTime(Action<string> func)
        {
            dataCallFun = func;
            mInterface.GetServerTime();
        }
        
#if UNITY_WEBGL
        /// <summary>
        /// 微信小游戏获取服务端openid的hash值
        /// </summary>
        /// <returns></returns>
        public string GetUserCode()
        {
            return mInterface.GetUserCode();
        }
#endif
        /// <summary>
        /// 获取邮件数据
        /// </summary>
        /// <param name="userId">用户唯一标识</param>
        /// <param name="callFun">回调ret：true获取成功，false获取失败, info返回信息</param>
        public void GetMailConfig(string userId, ReportUserDataCallback callFun = null)
        {
            SetReportUserDataCallback("mail", callFun);
            mInterface.GetMailConfig(userId);
        }

        /// <summary>
        /// 获取黑名单数据
        /// </summary>
        /// <param name="userId">用户唯一标识</param>
        /// <param name="callFun">回调ret：true时需根据返回的info中是否有forbidden来判断是否被禁, info返回信息</param>
        public void GetBlackConfig(string userId, ReportUserDataCallback callFun = null)
        {
            SetReportUserDataCallback("black", callFun);
            mInterface.GetBlackConfig(userId);
        }

        /// <summary>
        /// 设置是否弹出SDK实名认证界面
        /// </summary>
        /// <param name="isForce">true不主动弹，默认主动弹出</param>
        public void SetAuthForceClose(bool isForce)
        {
            mInterface.SetAuthForceClose(isForce);
        }

        /// <summary>
        /// 实名认证开关
        /// </summary>
        /// <returns>int 0关闭；1开启</returns>
        public int GetAuthSwith()
        {
            return mInterface.GetAuthState();
        }

        /// <summary>
        /// 实名认证回调
        /// </summary>
        /// <param name="ret">状态0成功，非0失败</param>
        /// <param name="info">返回的json数据</param>
        /// <param name="age">年龄</param>
        private Action<int, string, int> authCertifyCallBack = null;

        /// <summary>
        /// 实名认证
        /// </summary>
        /// <param name="name">姓名</param>
        /// <param name="cardId">身份证号</param>
        public void AuthCertify(string name, string cardId, Action<int, string, int> func = null)
        {
            authCertifyCallBack = func;
            mInterface.AuthCertify(name, cardId);
        }

        /// <summary>
        /// 通知未成年人游戏时间开始倒计时
        /// </summary>
        public void GameHolidays()
        {
            mInterface.GameHolidays();
        }

        /// <summary>
        /// 实名认证回调
        /// </summary>
        /// <param name="info">回调信息</param>
        public void AuthCertifyCallBack(string info)
        {
            Debug.Log("CoreManager AuthCertifyCallBack info = " + info);
            var paramList = info.Split(new char[] { '#' }, 3);
            var ret = Int32.Parse(paramList[0]);
            var data = paramList[1];
            var age = Int32.Parse(paramList[2]);
            if(authCertifyCallBack != null) authCertifyCallBack(ret, info, age);
            authCertifyCallBack = null;
        }

        /// <summary>
        /// 设置获取服务器时间地址
        /// </summary>
        public void SetServeTimeUrl(string url) 
        {
            mInterface.SetServeTimeUrl(url);
        }

        // <summary>
        /// 自定义拉取启动应用列表
        /// <param name="url"></param>
        /// </summary>
        public void PullLaunchAppList(string url) 
        {
            mInterface.PullLaunchAppList(url);
        }

        /// <summary>
        /// 打开webgl游戏
        /// <param name="url"></param>
        /// </summary>
        public void OpenWebGLGame(string url) 
        {
            mInterface.OpenWebGLGame(url);
        }

        /// <summary>
        /// 上报abtest事件
        /// <param name="action"></param>
        /// </summary>
        public void ReportAbTestAction(string action) 
        {
            mInterface.ReportAbTestAction(action);
        }
        
#if UNITY_WEBGL
        /// <summary>
        /// 创建游戏圈按钮
        /// <param name="rect">按钮显示位置</param>
        /// <param name="param">文本GameClubText、图片GameClubImage</param>
        /// <param name="func">点击回调</param>
        /// </summary>
        private Action<string> gameClubCallBack = null;
        public void GameClubButtonCreate(RectTransform trans, GameClubBase param, Action<string> func) 
        {
            gameClubCallBack = func;
            mInterface.GameClubButtonCreate(trans, param);
        }

        /// <summary>
        /// 销毁游戏圈按钮
        /// </summary>
        public void GameClubButtonDestroy() 
        {
            mInterface.GameClubButtonDestroy();
        }

        /// <summary>
        /// 隐藏游戏圈按钮
        /// </summary>
        public void GameClubButtonHide() 
        {
            mInterface.GameClubButtonHide();
        }

        /// <summary>
        /// 显示游戏圈按钮
        /// </summary>
        public void GameClubButtonShow() 
        {
            mInterface.GameClubButtonShow();
        }

        /// <summary>
        /// 移除游戏圈按钮的点击事件的监听函数
        /// </summary>
        public void GameClubButtonOffTap() 
        {
            mInterface.GameClubButtonOffTap();
        }

        /// <summary>
        /// 监听游戏圈按钮的点击事件回调
        /// <param name="info">返回数据</param>
        /// </summary>
        public void GameClubCallBack(string info) 
        {
            Debug.Log("CoreManager GameClubCallBack info = " + info);
            if(gameClubCallBack != null) gameClubCallBack(info);
        }

        /// <summary>
        /// 创建意见反馈按钮
        /// <param name="rect">按钮显示位置</param>
        /// <param name="param">json格式的字符串</param>
        /// </summary>
        private Action<string> feedbackCallBack = null;
        public void FeedbackButtonCreate(RectTransform trans, GameClubBase param, Action<string> func) 
        {
            feedbackCallBack = func;
            mInterface.FeedbackButtonCreate(trans, param);
        }

        /// <summary>
        /// 销毁意见反馈按钮
        /// </summary>
        public void FeedbackButtonDestroy() 
        {
            mInterface.FeedbackButtonDestroy();
        }

        /// <summary>
        /// 隐藏意见反馈按钮
        /// </summary>
        public void FeedbackButtonHide() 
        {
            mInterface.FeedbackButtonHide();
        }

        /// <summary>
        /// 显示意见反馈按钮
        /// </summary>
        public void FeedbackButtonShow() 
        {
            mInterface.FeedbackButtonShow();
        }

        /// <summary>
        /// 移除意见反馈按钮的点击事件的监听函数
        /// </summary>
        public void FeedbackButtonOffTap() 
        {
            mInterface.FeedbackButtonOffTap();
        }

        /// <summary>
        /// 监听意见反馈按钮的点击事件回调
        /// <param name="info">返回数据</param>
        /// </summary>
        public void FeedbackCallBack(string info) 
        {
            Debug.Log("CoreManager FeedbackCallBack info = " + info);
            if(feedbackCallBack != null)
            {
                feedbackCallBack(info);
            }
        }
        
#endif
        /// <summary>
        /// 身份证号验证
        /// <param name="cardId">身份证号</param>
        /// </summary>
        /// <returns>true验证通过；false验证失败</returns>
        public bool IdentityCardVerification(string cardId) 
        {
            return mInterface.IdentityCardVerification(cardId);
        }
#if UNITY_WEBGL || DY_MINI_GAME
        /// <summary>
        /// 文本内容安全识别
        /// <param name="content">需检测的文本内容，文本字数的上限为2500字</param>
        /// <param name="scene">场景枚举值（1 资料；2 评论；3 论坛；4 社交日志）</param>
        /// <param name="func">检测回调Pass为通过，其他状态为失败</param>
        /// <param name="openid">openid，微小参数</param>
        /// <param name="title">文本标题，微小参数</param>
        /// <param name="nickname">用户名，微小参数</param>
        /// <param name="signature">个性签名，该参数仅在资料类场景有效(scene=1)，微小参数</param>
        /// </summary>
        private Action<SensitiveWordType, string> _msgSecCheckCallBack;  //有risky、pass、review三种值
        public void MsgSecCheck(string content, SceneType sceneType, Action<SensitiveWordType, string> func, string openid = "", string title = "", string nickname = "", string signature = "")
        {
            _msgSecCheckCallBack = func;
            mInterface.MsgSecCheck(content, "" + (int)sceneType, openid, title, nickname, signature);
        }
        
        /// <summary>
        /// 微信文本内容安全识别回调
        /// <param name="info">返回数据</param>
        /// </summary>
        public void MsgSecCheckCallBack(string info) 
        {
            Debug.Log("CoreManager MsgSecCheckCallBack info = " + info);
            var paramList = info.Split(new[] { '#' }, 2);
            var suggest = paramList[0]; //fail接口调用失败；pass通过；risky有问题
            var data = paramList[1];
            var sType = SensitiveWordType.Risky;
            switch (suggest)
            {
                case "fail":
                    sType = SensitiveWordType.Fail;
                    break;
                case "pass":
                    sType = SensitiveWordType.Pass;
                    break;
                case "risky":
                    sType = SensitiveWordType.Risky;
                    break;
                case "review":
                    sType = SensitiveWordType.Review;
                    break;
            }
            _msgSecCheckCallBack?.Invoke(sType, data);
            _msgSecCheckCallBack = null;
        }
#endif
        
#if UNITY_WEBGL
        /// <summary>
        /// 打开小游戏隐私政策
        /// </summary>
        /// <param name="rawImageBody">用来占位的纹理，前端绘制的开放域数据会自动替换这一纹理，因为客户顿纹理映射倒立问题，这一纹理请设置rotationX为180才能正常展示。</param>
        /// <param name="privacyConfig">隐私政策界面配置</param>
        public void OpenMiniGamePrivacy(RawImage rawImageBody, PrivacyConfig privacyConfig)
        {
            ClosePrivacy();
            mInterface.OpenPrivacy(rawImageBody, privacyConfig.company, privacyConfig.title, privacyConfig.headerBgColor, privacyConfig.isShowHeader);
        }

        /// <summary>
        /// 关闭小游戏隐私政策
        /// </summary>
        public void ClosePrivacy()
        {
            mInterface.HidePrivacy();
        }
        
        /// <summary>
        /// 小游戏显示适龄提示
        /// </summary>
        /// <param name="rawImageBody">用来占位的纹理，前端绘制的开放域数据会自动替换这一纹理，因为客户顿纹理映射倒立问题，这一纹理请设置rotationX为180才能正常展示。</param>
        public void ShowLoginTip(RawImage rawImageBody)
        {
            HideLoginTip();
            mInterface.ShowLoginTip(rawImageBody);
        }

        /// <summary>
        /// 小游戏隐藏适龄提示
        /// </summary>
        public void HideLoginTip()
        {
            mInterface.HideLoginTip();
        }
#endif
        /// <summary>
        /// 申请权限回调
        /// </summary>
        private Action<bool, Permission> requestPermissionCallBack = null;  
        
        /// <summary>
        /// 申请权限
        /// </summary>
        /// <param name="per">权限数组全称</param>
        /// <param name="func">申请权限回调</param>
        public void RequestPermission(string[] per, Action<bool, Permission> func)
        {
            var tmp = "";
            if (per.Length == 1)
            {
                tmp = per[0];
            }
            else
            {
                for (var i = 0; i < per.Length; i++)
                {
                    if (i == per.Length -1 )
                    {
                        tmp += per[i];
                    }
                    else
                    {
                        tmp += per[i] + "#";
                    }
                }
            }
            Debug.Log("CoreManager RequestPermission per = " + tmp);
            requestPermissionCallBack = func;
            mInterface.RequestPermission(tmp);
        }

        /// <summary>
        /// 检测权限是否已申请
        /// </summary>
        /// <param name="per">权限全称</param>
        /// <returns>true成功；false失败</returns>
        public bool GrantedPermission(string per)
        {
            return mInterface.GrantedPermission(per);
        }
        
        /// <summary>
        /// 申请权限回调
        /// </summary>
        /// <param name="param">json数据</param>
        public void RequestPermissionsCallBack(string param)
        {   
            Debug.Log("RequestPermissionsCallBack ret: " + param);
            if (string.IsNullOrEmpty(param) || param.Trim().Length == 0)
            {
                return;
            }
            var per = (string.IsNullOrEmpty(param) || param.Trim().Length == 0) ? new Permission() : JsonUtility.FromJson<Permission>(param);
            if (requestPermissionCallBack != null)
            {
                requestPermissionCallBack(per.status == 0, per);
                requestPermissionCallBack = null;
            }
        }
        
        /// <summary>
        /// 获取运行环境变量
        /// </summary>
        /// <returns></returns>
        public Dictionary<string, string> GetLaunchOption()
        {
            var dic = new Dictionary<string, string>();
            var option = mInterface.GetLaunchOption();
            Debug.Log("GetLaunchOption option 1: " + option);
            if (option.Length > 4)
            {
                option = option.Replace("\"", "");
                Debug.Log("GetLaunchOption option 2: " + option);
                option = option.Substring(1, option.Length - 2);
                var tradeInfo = option.Split(',');
                for (int i = 0; i < tradeInfo.Length; i++)
                {
                    var item = tradeInfo[i];
                    var vv = item.Split(':');
                    if (vv.Length > 0)
                    {
                        dic.Add(vv[0], vv[1]);
                    }
                }
            }
            return dic;
        }

        /// <summary>
        /// 打开客服中心
        /// </summary>
        /// <param name="title">标题</param>
        /// <param name="loginId">用户id</param>
        public void OpenClientCenter(string title, string loginId) 
        {
            mInterface.OpenClientCenter(title, loginId);
        }

#if UNITY_EDITOR || DY_MINI_GAME
        /// <summary>
        /// 初始化模拟数据
        /// </summary>
        /// <param name="appid">应用id</param>
        /// <param name="prjId">项目id</param>
        /// <param name="appKey">app key</param>
        public void InitMockConfig(string appid, string prjId, string appKey)
        {
            mInterface.InitMockConfig(appid, prjId, appKey);
        } 
#endif
        
        /// <summary>
        /// 获取位置回调
        /// </summary>
        private Action<bool, LocationInfo > _locCallBack;
        public void LocationCallBack(string info)
        {
            Extend.Log.Debug("Core", "LocationCallBack 获取位置信息 info = " + info);
            if (_locCallBack == null) return;
            var paramList = info.Split(new char[] { '#' }, 2);
            var ret = paramList[0] == "success";
            var data = (string.IsNullOrEmpty(paramList[1]) || paramList[1].Trim().Length == 0) ? new LocationInfo() : JsonUtility.FromJson<LocationInfo>(paramList[1]);
            _locCallBack(ret, data);
            _locCallBack = null;
        }
        
        /// <summary>
        /// 获取位置信息
        /// </summary>
        /// <param name="callBack">获取回调</param>
        [System.Obsolete("App请使用GetCity()和GetIp()方法替代", false)]
        public void GetLocationInfo(Action<bool, LocationInfo> callBack) 
        {
            _locCallBack = callBack;
            mInterface.GetLocationInfo();
        }

        private Action<bool> _surveyCallback = null;
        /// <summary>
        /// 打开问卷调查
        /// </summary>
        /// <param name="url"></param>
        /// <param name="callBack"></param>
        public void OpenQuestionnaire(string url, Action<bool> callBack)
        {
            _surveyCallback = callBack;
            mInterface.OpenQuestionnaire(url);
        }

        public void QuestionnaireCallBack(string info)
        {
            Debug.Log("QuestionnaireCallBack info = " + info);
            if (_surveyCallback == null) return;
            _surveyCallback(info == "true");
            _surveyCallback = null;
        }
        
        /// <summary>
        /// 打开oppo通知栏权限申请页面
        /// </summary>
        /// <returns>true 权限已开启</returns>
        public bool OpenNotificationSettings()
        {
            return mInterface.OpenNotificationSettings();
        }

        /// <summary>
        /// 打开db模式设置界面
        /// </summary>
        public void OpenDB() 
        {
            mInterface.OpenDB();
        }

#if UNITY_WEBGL
        private Action<string, string> _webViewCallBack = null;
        public void SetWebViewCallBack(Action<string, string> func)
        {
            _webViewCallBack = func;
        }
        public void WebViewCallBack(string param)
        {
            Debug.Log("CoreManager WebViewCallBack param = " + param);
            if (string.IsNullOrEmpty(param) || param.Trim().Length == 0)
            {
                _webViewCallBack?.Invoke("-1", "回调数据为空");
            }
            else
            {
                var paramStrList = param.Split(new char[] { '#' }, 2);
                _webViewCallBack?.Invoke(paramStrList[0], paramStrList[1]);
            }
        }      
#endif

#if !UNITY_WEBGL
        /// <summary>
        /// 获取城市
        /// </summary>
        /// <returns></returns>
        public string GetCity()
        {
            return mInterface.GetCity();
        }

        /// <summary>
        /// 获取ip地址
        /// </summary>
        /// <returns></returns>
        public string GetIp()
        {
            return mInterface.GetIp();
        }
#endif
        /// <summary>
        /// 获取登录公告配置
        /// </summary>
        /// <param name="callFun"></param>
        public void GetLoginNoticeConfig(ReportUserDataCallback callFun)
        {
            SetReportUserDataCallback("loginNotice", callFun);
            mInterface.GetLoginNoticeConfig();
        }
        
        /// <summary>
        /// 获取游戏公告配置
        /// </summary>
        /// <param name="callFun"></param>
        public void GetGameNoticeConfig(ReportUserDataCallback callFun)
        {
            SetReportUserDataCallback("gameNotice", callFun);
            mInterface.GetGameNoticeConfig();
        }
        
        public bool IsNewUser()
        {
            return mInterface.IsNewUser();
        }

        public ShareItem GetSharePlacement(string shareName)
        {
            return mInterface.GetSharePlacement(shareName);
        }

#if DY_MINI_GAME

        public StarkSystemInfo GetSystemInfo()
        {
            return mInterface.GetSystemInfo();
        }
#endif

        private Action<bool, string> accountLevelCallBack = null;
        /// <summary>
        /// 获取版号包等级
        /// </summary>
        /// <param name="callFun">bool true:成功，false:失败；string：等级</param>
        public void GetAccountLevel(Action<bool, string> callFun) 
        {
            accountLevelCallBack = callFun;
            mInterface.GetAccountLevel();
        }

        public void AccountLevelCallBack(string lev) 
        {
            if(lev != null && lev.Length > 0)
            {
                accountLevelCallBack?.Invoke(true, lev);
            } else {
                accountLevelCallBack?.Invoke(false, "-1");
            }
            accountLevelCallBack = null;
        }

#if UNITY_WEBGL && !DY_MINI_GAME
        public void ChooseMedia()
        {
            mInterface.ChooseMedia();
        }

        /// <summary>
        /// 微信小游戏oss日志上报
        /// </summary>
        /// <param name="path"></param>
        public void UpLoadFile(string path)
        {
            mInterface.UpLoadFile(path);
        }

        /// <summary>
        /// qq小游戏添加query
        /// </summary>
        /// <param name="path"></param>
        public void AddQuery(string path)
        {
            mInterface.AddQuery(path);
        }

        /// <summary>
        /// 守护球球新增游戏圈礼包
        /// </summary>
        public void GetWxGiftInfo(ReportUserDataCallback callFun)
        {
            SetReportUserDataCallback("wxGift", callFun);
            mInterface.GetWxGiftInfo();
        }
#endif
        /// <summary>
        /// 小游戏是否支持退出
        /// </summary>
        public bool IsSupportExit()
        {
            return mInterface.IsSupportExit();
        }

        /// <summary>
        /// 小游戏是否支持重启
        /// </summary>
        public bool IsSupportRestart()
        {
            return mInterface.IsSupportRestart();
        }

        /// <summary>
        /// 小游戏重启
        /// </summary>
        public void RestartMiniProgram()
        {
            mInterface.RestartMiniProgram();
        }

        /// <summary>
        /// 小游戏退出
        /// </summary>
        public void ExitMiniProgram()
        {
            mInterface.ExitMiniProgram();
        }
        public string GetHostUrl(string host, string pro)
        {
            return mInterface.GetHostUrl(host, pro);
        }
		
		/// <summary>
        /// 微信小游戏获取DATA_CDN配置
        /// </summary>
        public string GetDataCdn() 
        {
            return mInterface.GetDataCdn();
        }

        /// <summary>
        /// 小游戏获取本地存储的数据
        /// </summary>
        /// <param name="key"></param>
        /// <param name="value"></param>
        /// <returns></returns>
        public string GetItem(string key, string value = "")
        {
            return mInterface.GetItem(key, value);
        }
        
        /// <summary>
        /// 获取手机安全显示区域
        /// </summary>
        /// <returns> {"left":0,"top":0,"right":1080,"bottom":2280} </returns>
        public SafeArea GetScreenSafeRect()
        {
            string ret = mInterface.GetScreenSafeRect();
            SafeArea area = (string.IsNullOrEmpty(ret) || ret.Trim().Length == 0) ? new SafeArea() : JsonUtility.FromJson<SafeArea>(ret);
            return area;
        }

        Canvas FindRootCanvas(RectTransform rect)
        {
            if (rect == null) return null;
            var canvas = rect.GetComponent<Canvas>();
            if (canvas) return canvas.rootCanvas;
            return rect.parent ? FindRootCanvas(rect.parent.GetComponent<RectTransform>()) : null;
        }

        private void ConvertNativeParam(RectTransform rect, ref float x, ref float y, ref float width, ref float height, ref float winWidth, ref float winHeight)
        {
            var canvas = FindRootCanvas(rect);
            if (canvas == null) return;

            var canvasRect = canvas.GetComponent<RectTransform>();
            var temp = new GameObject("temp", typeof(RectTransform)).GetComponent<RectTransform>();
            temp.SetParent(canvasRect);
            temp.pivot = Vector2.zero;
            temp.anchorMin = Vector2.zero;
            temp.anchorMax = Vector2.zero;
            temp.anchoredPosition = Vector2.zero;
            temp.localScale = Vector3.one;
            temp.sizeDelta = canvasRect.sizeDelta;
            var bs0 = RectTransformUtility.CalculateRelativeRectTransformBounds(rect, rect);
            var bs1 = RectTransformUtility.CalculateRelativeRectTransformBounds(rect, temp);
            Destroy(temp.gameObject);
            winWidth = bs1.size.x;
            winHeight = bs1.size.y;
            width = bs0.size.x;
            height = bs0.size.y;
            x = 0 - bs1.min.x;
            // y = bs1.max.y - bs0.max.y;
            y = bs1.max.y;
            Debug.Log("ConvertNativeParam: " + "width:" + width + " height:" + height + " x:" + x + " y:" + y + " winWidth:" + winWidth + " winHeight:" + winHeight);
        }

        public bool SafeAreaCheck(RectTransform trans)
        {
            SafeArea area = GetScreenSafeRect();
            Vector2 safeAreaMin = new Vector2(area.left, area.top);
            Vector2 safeAreaMax = new Vector2(area.right, area.bottom);
            float width = 0, height = 0, x = 0, y = 0, winWidth = 0, winHeight = 0;
            ConvertNativeParam(trans, ref x, ref y, ref width, ref height, ref winWidth, ref winHeight);

            var sW = Screen.width / winWidth;
            var sH = Screen.height / winHeight;
            Vector2 controlPosition = new Vector2(x * sW, y * sH);
            Vector2 controlSize = new Vector2(width * sW, height * sH);

            // 计算控件的边界值
            float controlLeft = controlPosition.x - controlSize.x / 2f;
            float controlRight = controlPosition.x + controlSize.x / 2f;
            float controlBottom = controlPosition.y - controlSize.y / 2f;
            float controlTop = controlPosition.y + controlSize.y / 2f;

            // 判断控件的位置和边界是否在安全区域内
            bool isInsideSafeArea = controlLeft >= safeAreaMin.x &&
                                    controlRight <= safeAreaMax.x &&
                                    controlBottom >= safeAreaMin.y &&
                                    controlTop <= safeAreaMax.y;

            // 判断控件的边界是否超出安全区域
            bool isOutsideSafeArea = controlLeft < safeAreaMin.x ||
                                    controlRight > safeAreaMax.x ||
                                    controlBottom < safeAreaMin.y ||
                                    controlTop > safeAreaMax.y;

            // Debug.Log("控件 left" + controlLeft + "right" + controlRight + "bottom" + controlBottom + "top" + controlTop);
            // Debug.Log("安全边界left" + safeAreaMin.x + "right" + safeAreaMax.x + "bottom" + safeAreaMin.y + "top" + safeAreaMax.y);
            // 打印结果
            // Debug.Log("控件是否在安全区域内：" + isInsideSafeArea);
            // Debug.Log("控件是否超出安全区域：" + isOutsideSafeArea);
            if(isInsideSafeArea)
            {
                return true;
            }
            else if(isOutsideSafeArea)
            {
                return false;
            }
            else
            {
                return false;
            }
            return true;
        }

        public bool SpecialScreenCheck() {
            return mInterface.SpecialScreenCheck();
        }
        
        /// <summary>
        /// 日志打印开关
        /// </summary>
        /// <param name="isDebug">true是可打印日志，false否不打印日志</param>
        public void SetDebug(bool isDebug)
        {
            mInterface.SetDebug(isDebug);
        }
		
		public delegate void PrivacyCallback(bool ret, string result);
        private Dictionary<string, Queue<PrivacyCallback>> _privacyCallback = new Dictionary<string, Queue<PrivacyCallback>>();
        /// <summary>
        /// 设置隐私政策通知回调
        /// </summary>
        /// <param name="action"></param>
        /// <param name="callFun"></param>
        public void SetPrivacyCallback(string action, PrivacyCallback callFun)
        {
            if (!_privacyCallback.ContainsKey(action))
            {
                _privacyCallback[action] = new Queue<PrivacyCallback>();
            }
            _privacyCallback[action].Enqueue(callFun);
        }
        
        /// <summary>
        /// 隐私政策回调
        /// </summary>
        /// <param name="info"></param>
        public void PrivacyCallBack(string info)
        {
            Debug.Log("CoreManager GameParam PrivacyCallBack info = " + info);
            var paramList = info.Split(new char[] { '#' }, 3);
            var action = paramList[0];
            var ret = paramList[1];
            var desc = paramList[2]; //json字符串
            var isSuc = true;
            if (_privacyCallback.ContainsKey(action))
            {
                if (ret.Equals("false"))
                {
                    isSuc = false;
                }

                if (action.Equals("need"))
                {
                    var cb = _privacyCallback[action].Dequeue();
                    if (cb != null)
                    {
                        cb.Invoke(isSuc, desc);
                        // 重新放回队列
                        SetPrivacyCallback(action, cb);
                    }
                }
                else
                {
                    var cb = _privacyCallback[action].Dequeue();
                    cb?.Invoke(isSuc, desc);
                }
            }
        }
        
        /// <summary>
        /// 查询隐私授权情况
        /// </summary>
        /// <param name="callFun">true已授权，false未授权</param>
        public void GetPrivacySetting(PrivacyCallback callFun)
        {
            SetPrivacyCallback("setting", callFun);
            mInterface.GetPrivacySetting(); 
        }

        /// <summary>
        /// 打开官方和自定义隐私弹窗
        /// </summary>
        /// <param name="callFun"></param>
        public void RequirePrivacyAuthorize(PrivacyCallback callFun)
        {
            SetPrivacyCallback("authorize", callFun);
            mInterface.RequirePrivacyAuthorize();
        }

        /// <summary>
        /// 跳转至隐私协议页面
        /// </summary>
        /// <param name="callFun">true跳转成功，false跳转失败</param>
        public void OpenPrivacyContract(PrivacyCallback callFun)
        {
            SetPrivacyCallback("contract", callFun);
            mInterface.OpenPrivacyContract();
        }

        /// <summary>
        /// 启用自定义弹窗，同时设置事件监听回调
        /// </summary>
        /// <param name="callFun"></param>
        public void OnNeedPrivacyAuthorization(PrivacyCallback callFun)
        {
            SetPrivacyCallback("need", callFun);
            mInterface.OnNeedPrivacyAuthorization();
        }

        /// <summary>
        /// 上报用户点击同意，touchend中触发上报
        /// resolve({ event: 'agree' })
        /// </summary>
        public void AgreePrivacy()
        {
            mInterface.AgreePrivacy();
        }

        /// <summary>
        /// 上报用户点击拒绝
        /// resolve({ event: 'disagree' })
        /// </summary>
        public void DisagreePrivacy()
        {
            mInterface.DisagreePrivacy();
        }

        public Dictionary<string, string> GetLaunchOptionQuery()
        {
            return mInterface.GetLaunchOptionQuery();
        }
    }
}


