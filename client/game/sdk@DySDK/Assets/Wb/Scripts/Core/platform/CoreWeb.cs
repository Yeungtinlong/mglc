using System;
using UnityEngine;
using UnityEngine.UI;
using System.Collections.Generic;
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
    public class GameClubStyle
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
    /// 游戏圈按钮基类
    /// 参考：https://developers.weixin.qq.com/minigame/dev/api/open-api/game-club/wx.createGameClubButton.html
    /// </summary>
    [Serializable]
    public class GameClubBase
    {
        /// <summary>
        /// 按钮的样式
        /// </summary>
        public GameClubStyle style = new GameClubStyle();
        public override string ToString() { return JsonUtility.ToJson(this); } 
    }

    /// <summary>
    /// 可以设置背景色和文本的按钮
    /// </summary>
    [Serializable]
    public class GameClubText : GameClubBase
    {
        /// <summary>
        /// 按钮的类型
        /// </summary>
        public string type = "text";
        /// <summary>
        /// 按钮上的文本，仅当 type 为 text 时有效
        /// </summary>
        public string text;
        public override string ToString() { return JsonUtility.ToJson(this); } 
    }

    /// <summary>
    /// 只能设置背景贴图的按钮，背景贴图会直接拉伸到按钮的宽高
    /// </summary>
    [Serializable]
    public class GameClubImage : GameClubBase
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
        /// 游戏圈按钮的图标，仅当 type 为 image 时有效。只能赋值为：green/white/dark/light
        /// </summary>
        public string icon = "green";
        public override string ToString() { return JsonUtility.ToJson(this); } 
    }

    public class CoreWeb : CoreBase
    {
#if UNITY_WEBGL
        /// <summary>
        /// 上报用户信息
        /// </summary>
        /// <param name="openId">用户唯一id</param>
        /// <param name="json">信息必须为json格式</param>
        public override void ReportUserData(string openId, string json) 
        {
            MiniGameBridge.ReportUserData(openId, json);
        }

        /// <summary>
        /// 获取用户上报信息
        /// </summary>
        /// <param name="openId">用户唯一id</param>
        public override void GetReportUserData(string openId) 
        {
            MiniGameBridge.GetReportUserData(openId);
        }

        /// <summary>
        /// 更新微信信息
        /// </summary>
        /// <param name="openId">用户唯一id</param>
        /// <param name="wxHead"></param>
        /// <param name="nickName"></param>
        /// <param name="dataType"></param>
        public override void UpdateWxInfoUserData(string openId, string wxHead, string nickName, string dataType)
        {
            MiniGameBridge.UpdateWxInfoUserData(openId, wxHead, nickName, dataType);
        }

        /// <summary>
        /// 获取回流邀请配置及奖励详情
        /// </summary>
        /// <param name="openId">用户唯一id</param>
        public override void ShareConfigUserData(string openId)
        {
            MiniGameBridge.ShareConfigUserData(openId);
        }

        /// <summary>
        /// 回流邀请领取奖励
        /// </summary>
        /// <param name="openId">用户唯一id</param>
        /// <param name="posId">邀请分享的位置id</param>
        public override void ReceiveAwardUserData(string openId, string posId)
        {
            MiniGameBridge.ReceiveAwardUserData(openId, posId);
        }

        /// <summary>
        /// 排行榜提交分数
        /// </summary>
        /// <param name="openId">用户唯一id</param>
        /// <param name="score">分值</param>
        public override void UpScoreUserData(string openId, string score)
        {
            MiniGameBridge.UpScoreUserData(openId, score);
        }

        /// <summary>
        /// 排行榜详情
        /// </summary>
        /// <param name="openId">用户唯一id</param>
        /// <param name="pageNum">当前页码</param>
        public override void RankListUserData(string openId, string pageNum)
        {
            MiniGameBridge.RankListUserData(openId, pageNum);
        }

        /// <summary>
        /// 微信小游戏sdk初始化
        /// </summary>
        /// <param name="appid"></param>
        /// <param name="appKey"></param>
        /// <param name="offerId">米大师侧申请的应用ID</param>
        /// <param name="cloudEnv">云函数的环境ID</param>
        /// <param name="payRate">根据小游戏平台配置支付时设置的支付比例（1：1、1：10、1：100）确认传1、10、100</param>
        /// <param name="gravityEngineToken">引力引擎token</param>
        public override void miniGameInit(string appid, string appKey, string offerId, string cloudEnv, int payRate, string gravityEngineToken, bool isRelax)
        {
            MiniGameBridge.MiniGameInit(appid, appKey, offerId, cloudEnv, payRate, gravityEngineToken);
        }

        /// <summary>
        /// 设置微信小游戏用户信息上报协议url地址
        /// </summary>
        /// <param name="url">协议地址</param>
        /// <param name="ver">协议版本</param>
        public override void setUserDataUrl(string url, int ver) 
        {
            if (url.EndsWith("/"))
            {
                url = url.Substring(0, url.Length - 1);
            }
            MiniGameBridge.SetUserDataUrl(url, ver);
        }

        /// <summary>
        /// 一次性订阅消息通知
        /// </summary>
        /// <param name="templateId">模板id，根据游戏后台的模板id</param>
        /// <param name="noticeTime">通知时间戳</param>
        public override void setSubscribe(string templateId, string noticeTime) 
        {
            MiniGameBridge.SetSubscribe(templateId, noticeTime);
        }

        /// <summary>
        /// 微信小游戏获取openid的hash值getOpenCode
        /// </summary>
        /// <returns></returns>
        public override string GetOpenCode() 
        {
            return MiniGameBridge.GetOpenCode();
        }

        /// <summary>
        /// 小游戏-调用sdk方法并携带返回值
        /// </summary>
        /// <param name="funcName">函数名称</param>
        /// <param name="arg1">参数1</param>
        /// <param name="arg2">参数2</param>
        /// <param name="arg3">参数3</param>
        /// <returns></returns>
        public override string DnCallFuncReturn(string funcName, string arg1, string arg2, string arg3) 
        { 
            return MiniGameBridge.DnCallFuncReturn(funcName, arg1, arg2, arg3);
        }

        /// <summary>
        /// 设置用户系统协议地址
        /// </summary>
        /// <param name="url"></param>
        /// <param name="version">用户系统协议版本</param>
        public override void setGameSystemUrl(string url, string version = "2")
        {
            if (url.EndsWith("/"))
            {
                url = url.Substring(0, url.Length - 1);
            }
            MiniGameBridge.SetGameSystemUrl(url, version);
        }

        /// <summary>
        /// 注册登录
        /// </summary>
        /// <param name="pwd"></param>
        /// <param name="email"></param>
        /// <param name="userName"></param>
        /// <param name="lv"></param>
        /// <param name="level"></param>
        /// <param name="gold"></param>
        /// <param name="accountType">0：游客；1：微信；2：QQ；3：邮箱；4、手机号</param>
        /// <param name="itemList"></param>
        /// <param name="openId"></param>
        /// <param name="wxName"></param>
        /// <param name="wxHead"></param>
        /// <param name="force"></param>
        public override void gameSystemLogin(string pwd, string email, string userName, int lv, int level, int gold, int accountType, string itemList, string openId, string wxName, string wxHead, bool force) 
        {
            MiniGameBridge.GameSystemLogin(lv, level, gold, itemList, openId, wxName, wxHead, force); 
        }

        /// <summary>
        /// 用户数据交换
        /// </summary>
        /// <param name="loginId"></param>
        /// <param name="lv"></param>
        /// <param name="level"></param>
        /// <param name="gold"></param>
        /// <param name="itemList"></param>
        /// <param name="wxId"></param>
        /// <param name="wxName"></param>
        /// <param name="wxHead"></param>
        public override void gameSystemExchangeData(string loginId, int lv, int level, int gold, string itemList, string wxId, string wxName, string wxHead)
        {
            MiniGameBridge.GameSystemExchangeData(loginId, lv, level, gold, itemList, wxId, wxName, wxHead); 
        }

        /// <summary>
        /// 查询
        /// </summary>
        /// <param name="loginId"></param>
        public override void gameSystemQuery(string loginId)
        {
            gameSystemQuery(loginId, "", "", "", 0, 0, 0, 0, "", "", "", ""); 
        }

        /// <summary>
        /// 查询
        /// </summary>
        /// <param name="loginId"></param>
        /// <param name="pwd"></param>
        /// <param name="email"></param>
        /// <param name="userName"></param>
        /// <param name="lv"></param>
        /// <param name="level"></param>
        /// <param name="gold"></param>
        /// <param name="accountType">0：游客；1：微信；2：QQ；3：邮箱；4、手机号</param>
        /// <param name="itemList"></param>
        /// <param name="wxId"></param>
        /// <param name="wxName"></param>
        /// <param name="wxHead"></param>
        public override void gameSystemQuery(string loginId, string pwd, string email, string userName, int lv, int level, int gold, int accountType, Dictionary<string, string> itemList, string wxId, string wxName, string wxHead)
        {
            var json = "";
            if (itemList != null)
            {
                json = ToolManager.Instance.DictionaryToJson(itemList);
            }
            MiniGameBridge.GameSystemQuery(loginId,  json); 
        }
        
        /// <summary>
        /// 查询
        /// </summary>
        /// <param name="loginId"></param>
        /// <param name="pwd"></param>
        /// <param name="email"></param>
        /// <param name="userName"></param>
        /// <param name="lv"></param>
        /// <param name="level"></param>
        /// <param name="gold"></param>
        /// <param name="accountType">0：游客；1：微信；2：QQ；3：邮箱；4、手机号</param>
        /// <param name="itemList"></param>
        /// <param name="wxId"></param>
        /// <param name="wxName"></param>
        /// <param name="wxHead"></param>
        public override void gameSystemQuery(string loginId, string pwd, string email, string userName, int lv, int level, int gold, int accountType, string itemList, string wxId, string wxName, string wxHead)
        {
            MiniGameBridge.GameSystemQuery(loginId,  itemList); 
        }
        
        /// <summary>
        /// 上报
        /// </summary>
        /// <param name="loginId"></param>
        /// <param name="lv"></param>
        /// <param name="level"></param>
        /// <param name="gold"></param>
        /// <param name="itemList"></param>
        /// <param name="goldLog"></param>
        /// <param name="toolLog"></param>
        public override void gameSystemReport(string loginId, int lv, int level, int gold, string itemList, string goldLog, string toolLog) 
        {
            MiniGameBridge.GameSystemReport(loginId, lv, level, gold, itemList);  
        }

        /// <summary>
        /// 邀请分享配置/详情下发接口
        /// </summary>
        /// <param name="loginId">登录id</param>
        public override void gameSystemInviteShare(string loginId) 
        {
            MiniGameBridge.GameSystemInviteShare(loginId);
        }

        /// <summary>
        /// 邀请分享领取奖励接口
        /// </summary>
        /// <param name="loginId"></param>
        /// <param name="posId"></param>
        public override void gameSystemInviteAward(string loginId, string posId) 
        {
            MiniGameBridge.GameSystemInviteAward(loginId, posId);
        }

        /// <summary>
        /// 礼包分享配置获取接口
        /// </summary>
        /// <param name="loginId"></param>
        public override void gameSystemGiftPanel(string loginId) 
        {
            MiniGameBridge.GameSystemGiftPanel(loginId);
        }

        /// <summary>
        /// 礼包分享开始分享接口
        /// </summary>
        /// <param name="loginId"></param>
        public override void gameSystemGiftShare(string loginId) 
        {
            MiniGameBridge.GameSystemGiftShare(loginId);
        }

        /// <summary>
        /// 礼包分享卡片进入接口
        /// </summary>
        /// <param name="loginId"></param>
        public override void gameSystemGiftEnter(string loginId) 
        {
            MiniGameBridge.GameSystemGiftEnter(loginId);
        }

        /// <summary>
        /// 礼包分享领取奖励接口
        /// </summary>
        /// <param name="loginId"></param>
        public override void gameSystemGiftAward(string loginId, string awardType, string giftId, string shareGiftInfo) 
        {
            MiniGameBridge.GameSystemGiftAward(loginId, awardType, giftId, shareGiftInfo); 
        }

        /// <summary>
        /// 用户系统分享
        /// </summary>
        /// <param name="info"></param>
        public override void gameSystemShareAppMessage(string info) 
        {
            MiniGameBridge.GameSystemShareAppMessage(info);
        }

        /// <summary>
        /// 用户系统授权更新微信信息接口
        /// </summary>
        /// <param name="loginId"></param>
        /// <param name="wxName"></param>
        /// <param name="wxHead"></param>
        public override void gameSystemUpdateWxInfo(string loginId, string wxName, string wxHead)
        {
            MiniGameBridge.GameSystemUpdateWxInfo(loginId, wxName, wxHead);
        }

        /// <summary>
        /// 用户系统排行榜配置接口
        /// </summary>
        /// <param name="loginId"></param>
        public override void gameSystemGetRankConfig(string loginId)
        {
            MiniGameBridge.GameSystemGetRankConfig(loginId);
        }

        /// <summary>
        /// 用户系统排行榜提交分数接口
        /// </summary>
        /// <param name="loginId"></param>
        /// <param name="rankId"></param>
        /// <param name="score"></param>
        public override void gameSystemUpdateRankScore(string loginId, string rankId, int score)
        {
            MiniGameBridge.GameSystemUpdateRankScore(loginId, rankId, score);
        }

        /// <summary>
        /// 用户系统排行榜列表接口
        /// </summary>
        /// <param name="loginId"></param>
        /// <param name="rankId"></param>
        /// <param name="pageNum"></param>
        public override void gameSystemGetRankList(string loginId, string rankId, int pageNum)
        {
            MiniGameBridge.GameSystemGetRankList(loginId, rankId, pageNum);
        }
        
        /// <summary>
        /// 账号登录强制锁定接口
        /// </summary>
        /// <param name="loginId"></param>
        public override void gameSystemLockLogin(string loginId)
        {
            MiniGameBridge.GameSystemLockLogin(loginId);
        }

        /// <summary>
        /// 用户系统获取服务器事件接口
        /// </summary>
        public override void gameSystemGetServerTime()
        {
            MiniGameBridge.GameSystemGetServerTime();
        }

        /// <summary>
        /// 小游戏-获取互推配置
        /// </summary>
        public override void GetMiniPushConfig() 
        { 
            MiniGameBridge.GetMiniPushConfig(); 
        }

        /// <summary>
        /// 小游戏-跳转小游戏
        /// </summary>
        /// <param name="eventId">互推事件id即列表名称</param>
        /// <param name="placement">位置</param>
        /// <param name="pushAppID">要打开的小游戏appId</param>
        /// <param name="openPath">打开的页面路径</param>
        /// <param name="extraData">需要传递给目标小程序的数据</param>
        /// <param name="envVersion">要打开的小程序版本，仅在当前小程序为开发版或体验版时此参数有效</param>
        /// <param name="shortLink">小程序链接，当传递该参数后，可以不传 appId 和 path。链接可以通过【小程序菜单】->【复制链接】获取。</param>
        public override void navigateToMiniProgram(string eventId, string placement, string pushAppID, string openPath, string extraData, string envVersion, string shortLink) 
        {
            MiniGameBridge.NavigateToMiniProgram(eventId, placement, pushAppID, openPath, extraData, envVersion, shortLink);  
        }

        public override void InitGameConfig(int version)
        {
           MiniGameBridge.DnCallFunc("dnsdk.core.initGameConfig", version.ToString());
        }

        public override string GetConfigValue(string key)
        {
            return MiniGameBridge.DnCallFuncReturn("dnsdk.core.getConfigValue", key);
        }

        public override void UseCDKey(string dhm)
        {
            MiniGameBridge.DnCallFunc("dnsdk.core.useCDKey", dhm);
        }
        
        public override void GetCDKeyInfo(string dhm)
        {
            MiniGameBridge.DnCallFunc("dnsdk.core.getCDKeyInfo", dhm);
        }

        public override bool CDKeyIsSupport()
        {
            return true;
        }

        /// <summary>
        /// 获取服务器时间戳
        /// </summary>
        public override void GetServerTime() 
        {
            MiniGameBridge.DnCallFunc("dnsdk.core.getServerTime");
        }

        /// <summary>
        /// 微信小游戏获取服务端openid的hash值
        /// </summary>
        /// <returns></returns>
        public override string GetUserCode() 
        { 
            return MiniGameBridge.DnCallFuncReturn("dnsdk.core.getUserCode");
        }

        /// <summary>
        /// 微信小游戏获取内部appid
        /// </summary>
        /// <returns></returns>
        public override string GetAppid() 
        { 
            return MiniGameBridge.DnCallFuncReturn("dnsdk.core.getDnAppId");
        }

        public override string GetAppKey() 
        { 
            return MiniGameBridge.DnCallFuncReturn("dnsdk.core.getDnAppKey");
        }

        /// <summary>
        /// 微信小游戏获取channel值
        /// </summary>
        /// <returns></returns>
        public override string GetChannel() 
        { 
            return MiniGameBridge.DnCallFuncReturn("dnsdk.core.getChannel");
        }

        /// <summary>
        /// 获取邮件配置
        /// </summary>
        public override void GetMailConfig(string userId) 
        {
            MiniGameBridge.DnCallFunc("dnsdk.core.getMailConfig", userId);
        }

        /// <summary>
        /// 获取黑名单配置
        /// </summary>
        public override void GetBlackConfig(string userId) 
        {
            MiniGameBridge.DnCallFunc("dnsdk.core.getBlackConfig", userId);
        }

        /// <summary>
        /// 设置获取服务器时间地址
        /// </summary>
        public override void SetServeTimeUrl(string url) 
        {
            MiniGameBridge.DnCallFunc("dnsdk.core.setServeTimeUrl", url);
        }

        public override void GameClubButtonCreate(RectTransform trans, GameClubBase param) 
        {
#if !DY_MINI_GAME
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
            Debug.Log("GameClubButtonCreate: " + param.ToString());
            
            MiniGameBridge.CreateGameClubButton(param.ToString());
#endif
        }

        public override void GameClubButtonDestroy() 
        {
            MiniGameBridge.DestroyGameClubButton();
        }

        public override void GameClubButtonHide() 
        {
            MiniGameBridge.HideGameClubButton();
        }

        public override void GameClubButtonShow() 
        {
            MiniGameBridge.ShowGameClubButton();
        }

        public override void GameClubButtonOffTap() 
        {
            MiniGameBridge.OffTapGameClubButton();
        }

        public override void FeedbackButtonCreate(RectTransform trans, GameClubBase param) 
        {
#if !DY_MINI_GAME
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
            Debug.Log("FeedbackButtonCreate: " + param.ToString());

            MiniGameBridge.CreateFeedbackButton(param.ToString());
#endif
        }

        public override void FeedbackButtonDestroy() 
        {
            MiniGameBridge.DestroyFeedbackButton();
        }

        public override void FeedbackButtonHide() 
        {
            MiniGameBridge.HideFeedbackButton();
        }

        public override void FeedbackButtonShow() 
        {
            MiniGameBridge.ShowFeedbackButton();
        }

        public override void FeedbackButtonOffTap() 
        {
            MiniGameBridge.OffTapFeedbackButton();
        }

        public override void MsgSecCheck(string content, string scene, string openid = "", string title = "", string nickname = "", string signature = "") 
        {
            MiniGameBridge.MsgSecCheck(content, scene, openid, title, nickname, signature);
        }
#if !DY_MINI_GAME
        public override void OpenPrivacy(RawImage rawImageBody, string company, string title, string color, bool isShowHeader) 
        {
            var show = isShowHeader ? "true" : "false";
            MiniGameBridge.OpenPrivacy(company, title, color, show);
            var p = rawImageBody.transform.position;
            var canvasScaler = rawImageBody.GetComponentInParent<CanvasScaler>();
            var scale = Screen.width / canvasScaler.referenceResolution.x; //这里是按宽度来缩放
            var rect = rawImageBody.rectTransform.rect;
            var width = (int)(rect.width * scale);
            var height = (int)(rect.height * scale);
            WXBase.ShowOpenData(rawImageBody.texture, (int)p.x, Screen.height - (int)p.y, width, height);
        }

        public override void HidePrivacy()
        {
            WXBase.HideOpenData();
        }

        public override void ShowLoginTip(RawImage rawImageBody)
        {   
            MiniGameBridge.ShowLoginTip();
            var p = rawImageBody.transform.position;
            var canvasScaler = GameObject.Find("Canvas").GetComponent<CanvasScaler>();
            var scale = Screen.width / canvasScaler.referenceResolution.x; //这里是按宽度来缩放
            var rect = rawImageBody.rectTransform.rect;
            var width = (int)(rect.width * scale);
            var height = (int)(rect.height * scale);
            WXBase.ShowOpenData(rawImageBody.texture, (int)p.x, Screen.height - (int)p.y, width, height);
        }

        public override void HideLoginTip()
        {
            WXBase.HideOpenData();
        }
#endif
        public override void SetLoginId(string loginId) 
        {
           MiniGameBridge.SetLoginId(loginId);
        }
        public override void OpenClientCenter(string title, string loginId)
        {
            MiniGameBridge.OpenClientCenter(title, loginId, false, "wx3b752a94906aea68", "release");
        }
        
        public override void GetLocationInfo() 
        {
            MiniGameBridge.GetLocationInfo();
        }
        
        /// <summary>
        /// 获取小游戏版本
        /// </summary>
        /// <returns>开发版：develop；体验版：trial；正式版：线上小程序版本号</returns>
        public override string GetVerName()
        {
#if UNITY_WEBGL && !DY_MINI_GAME
            var miniProgram = WX.GetAccountInfoSync().miniProgram;
            if (miniProgram != null)
            {
                return !string.IsNullOrEmpty(miniProgram.version) ? miniProgram.version : miniProgram.envVersion;
            }  
#endif
            return "";
        }

        public override void ReportSubscribe(string url, string templateId)
        {
            MiniGameBridge.ReportSubscribe(url, templateId);
        }

        public override void GetLoginNoticeConfig() 
        {
            MiniGameBridge.GetLoginNoticeConfig();
        }

        public override void GetGameNoticeConfig()
        {
            MiniGameBridge.GetGameNoticeConfig();
        }

        public override void ChooseMedia() 
        {
            MiniGameBridge.ChooseMedia();
        }

        public override void UpLoadFile(string path) 
        {
            MiniGameBridge.UpLoadFile(path);
        }

        public override void GetWxGiftInfo() 
        {
            MiniGameBridge.GetWxGiftInfo();
        }

        public override void AddQuery(string query) 
        {
            MiniGameBridge.AddQuery(query);
        }

        public override bool IsSupportExit() 
        {
            return MiniGameBridge.IsSupportExit();
        }

        public override bool IsSupportRestart() 
        {
            return MiniGameBridge.IsSupportRestart();
        }

        public override void RestartMiniProgram() 
        {
            MiniGameBridge.RestartMiniProgram();
        }

        public override void ExitMiniProgram() 
        {
            MiniGameBridge.ExitMiniProgram();
        }

        public override string GetDataCdn() {
             return MiniGameBridge.GetDataCDN(); 
        }

        public override string GetItem(string key, string value)
        {
            return MiniGameBridge.GetItem(key, value); 
        }

        public override void GetPrivacySetting()
        {
            MiniGameBridge.GetPrivacySetting(); 
        }

        public override void RequirePrivacyAuthorize()
        {
            MiniGameBridge.RequirePrivacyAuthorize();
        }

        public override void OpenPrivacyContract()
        {
            MiniGameBridge.OpenPrivacyContract();
        }

        public override void OnNeedPrivacyAuthorization()
        {
            MiniGameBridge.OnNeedPrivacyAuthorization();
        }

        public override void AgreePrivacy()
        {
            MiniGameBridge.AgreePrivacy();
        }

        public override void DisagreePrivacy()
        {
            MiniGameBridge.DisagreePrivacy();
        }
#endif
    }
}
