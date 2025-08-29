using System;
using System.Collections.Generic;
using System.IO;
using ShineEngine;
using FairyGUI;
using Newtonsoft.Json;
using ShineEngine.LitJson;
using UnityEngine;
#if !UNITY_EDITOR && (SHINE_SDK_DNSDK || SHINE_SDK_WECHATMINI)
using WeChatWASM;
#endif

public class GGameControl : GameControl
{
    /// <summary>
    /// 开始登陆流程
    /// </summary>
    public override void start()
    {
        base.start();
    }

    protected override void configLoadOver()
    {
        //多语言设置
        if (CommonUtils.isOverseasOrGoogleplayChannel())
        {
            GameC.player.setLanguage(GLanguageType.Zh_TW);
        }
        else
        {
            GameC.player.setLanguage(GLanguageType.Zh_CN);
        }

        base.configLoadOver();
    }

    protected override void stepPreLoadAssets()
    {
        SSet<string> set = new SSet<string>();
        set.add("scene/root.unity");
        set.add("fonts/aa_mei_ren_zhuan.ttf");

        MainLayer.updatInfo("加载资源...");

        int loadCount = 0;
        AssetControl.loadSetVersionAsset(set, ((b, s, arg3) =>
        {
            Font font = (Font)arg3["fonts/aa_mei_ren_zhuan.ttf"];
            FontManager.RegisterFont(new DynamicFont("aa_mei_ren_zhuan", font));
            //编辑器用的默认字体配置
            UIConfig.defaultFont = "aa_mei_ren_zhuan";
            //预加载package
            GameC.fgui.preLoadPackage(() => { onStepPreLoadAssetsOver(); });
        }));
        
        
    }

    protected override void onPrivacyAndEula(Action over)
    {
        string privacyNew = "https://cdn.fairgame.cn/game/privacyNew.html?game=" + Application.productName +
                            "&company=北京三克油科技有限公司";
        string eulaNew = "https://cdn.fairgame.cn/game/eulaNew.html?game=" + Application.productName +
                         "&company=北京三克油科技有限公司";

        SystemMessageLogic.show(@"我们非常重视您的个人信息和隐私保护。

1、为了更好的保障您的个人权益，在您使用我们的产品前，请务必审慎阅读《用户协议》和《隐私协议》内的所有条款。在使用我们的服务时，我们如何收集、使用、储存和分享这些信息，一级我们为您提供的访问、更新、控制和保护这些信息的方式。本《用户协议》和《隐私政策》适用于用户与本游戏的交互行为以及用户注册和使用本游戏的服务，我们建议您仔细的阅读本政策，以帮助您了解维护自己隐私权的方式。

2、如果您不同意我们采集上述信息，或不同意调用相关手机权限或功能，本软件将无法正常运行。您可通过卸载或退出本软件来终止数据收集及上传。

点击“同意”，即标识您同意本条款并确认您已经阅读了[url=" + privacyNew + "]隐私协议[/url]和[url=" + eulaNew + "]用户协议[/url]",
            "用户协议和隐私政策", "同意", "不同意", (
                over), (() => { GameC.main.exit(); }));
    }

    public override bool isAccountLogin()
    {
#if UNITY_EDITOR
        return true;
#endif
        return LocalSetting.channel == "mac" || LocalSetting.channel == "android" || LocalSetting.channel == "ios";
    }

    /** 用户账号输入过程 */
    protected override void stepInitUser()
    {
        if (isAccountLogin() && !ShineSetting.isSingleGame)
        {
            BIShineLoginData.create(EnumBIShineLoginType.sdkLoginStart).sendAndDispose();
            SystemAccountInputLogic.show(new SystemAccountInputData()
            {
                overFunc = stepInputUserCallBack
            });
            BIShineLoginData.create(EnumBIShineLoginType.sdkLoginSucess).sendAndDispose();
            return;
        }

        if (MainC.nativeSdk.haveLoginSDK())
        {
            BIShineLoginData.create(EnumBIShineLoginType.sdkLoginStart).sendAndDispose();

            MainLayer.showLoginBtn("登录中...", (int type) =>
                {
                    MainLayer.hideLoginBtn();
                    MainLayer.updatInfo("登录中...");
                    MainC.nativeSdk.login(type, (data =>
                    {
                        Ctrl.log("[GGameMainControl] 登录返回：" + JsonConvert.SerializeObject(data));
                        if (data.result.code == ResultData.OK)
                        {
                            BIShineLoginData.create(EnumBIShineLoginType.sdkLoginSucess).sendAndDispose();
                            GameC.player.cacheNativeUser = data.nativeUser;
                            stepInputUserCallBack(data.nativeUser.unionID, data.nativeUser.unionID,
                                data.nativeUser.openID);
                        }
                        else
                        {
                            MainDialog.show("错误", "链接服务器错误", stepInitUser, null, "重试");
                        }
                    }));
                },
                privacyPolicyAction: MainC.nativeSdk.getPrivacyPolicyActon(),
                userAgreementAction: MainC.nativeSdk.getUserAgreementAction()
            );
        }
        else
        {
            MainDialog.show("error", "sdk init _loginSDK == null", stepInitUser, null, "ok");
        }
    }

    private void stepInputUserCallBack(string account, string pow, string openid = "")
    {
        if (string.IsNullOrEmpty(account) || string.IsNullOrEmpty(pow))
        {
            MainDialog.show("错误", "登录账号/密码为空", stepInitUser, null, "重试");
            return;
        }

        MainC.save.setString("__shine_openid__", account);

        GameC.gameLogin._accountConfig.account = account;
        GameC.gameLogin._accountConfig.passwd = pow;
        GameC.gameLogin._accountConfig.openid = openid;

        BIShineLoginData.create(EnumBIShineLoginType.loginServerStart).sendAndDispose();

        if (ShineSetting.isSingleGame)
        {
            onStepInitUserOver();
            return;
        }

        string query = "unity editor";
#if !UNITY_EDITOR && (SHINE_SDK_DNSDK || SHINE_SDK_WECHATMINI)
        var queryDict = WX.GetLaunchOptionsSync().query;
        if (queryDict != null)
        {
            query = JsonConvert.SerializeObject(queryDict);
        }
        Ctrl.log("解析WX启动参数：" + query);
#endif
        GameC.gameLogin.login<CallbackData_login>(account, pow, openid, query, (() =>
        {
            Debug.LogWarning("[GGameMainControl] Login Server Success...");

            connectGameServer();

            // 设置分享参数
            setShareAppMessage();
        }), (s => { MainDialog.show("错误", "登录账号服失败:" + s, stepInitUser, null, "重试"); }));
    }


    private void stepInputUserCallBack(string account, string pow)
    {
        stepInputUserCallBack(account, pow, "");
    }


    private void connectGameServer(NativeUser nativeUser = null)
    {
        GameServer.isInGame = true;
        BIShineLoginData.create(EnumBIShineLoginType.loginServerSucess).sendAndDispose();

        //已经从账号服获取到角色，进行游戏服登录
        if (GameC.server != null)
        {
            BIShineLoginData.create(EnumBIShineLoginType.gameServerConectStart).sendAndDispose();

            GameC.server.connect((ruest, error) =>
            {
                if (!isCompleteStep(InitUser))
                {
                    if (ruest == 0)
                    {
                        BIShineLoginData.create(EnumBIShineLoginType.gameServerConectSucess).sendAndDispose();
                        onStepInitUserOver();
                    }
                    else
                    {
                        MainDialog.show("错误", error, stepInitUser, null, "重试");
                    }
                }
            });
        }
    }

    protected override void onRealName(Action finishFunc)
    {
        GameC.realName.checkRealName((data =>
        {
            if (data.code != ResultData.OK)
            {
                if (data.code == EnumRealNameResultType.nonage)
                {
                    SystemMessageLogic.show(data.message, "提示", "退出游戏", "", (() =>
                    {
#if UNITY_EDITOR
                        finishFunc();
                        TopTextInfoLogic.show("开发环境直接进入");
#else
                        GameC.main.exit();
#endif
                    }));
                }
                else if (data.code == EnumRealNameResultType.none)
                {
                    SystemRealNameLogic.show(new SystemRealNameData()
                    {
                        overFunc = finishFunc
                    });
                }
                else
                {
                    SystemMessageLogic.show(data.message, "提示", "重试", "", (finishFunc));
                }
            }
            else
            {
                finishFunc();
            }
        }));
    }


    protected override void onInitSDK(Action finishFunc)
    {
        Debug.LogWarning("[GGameMainControl] onInitSDK...");

        //附加事件
        BIControl.addHandleDataFunc(((data, action, arg3) =>
        {
            var eventName = data.logKey;
            if (eventName == EnumShineBI._login)
            {
            }
        }));

        BIControl.appedUrlParamAction += builder =>
        {
            if (GPlayer.data != null)
            {
                builder.put("prayCount", GPlayer.data.user.prayRuneCount);

                var allHeroData = HeroSystemUtils.getAllHeroData();
                if (allHeroData != null)
                {
                    foreach (var heroData in allHeroData)
                    {
                        builder.put("hero_" + heroData.configId, heroData.level);
                    }
                }
                
                var placeID = AdventureSystemUtils.getAdvPalceId();
                var waveID = placeID * 100 + AdventureSystemUtils.getAdvWaveId() + 1;
                builder.put("placeID", placeID);
                builder.put("waveID",waveID);

                var activeDays = 0;
                if (!string.IsNullOrEmpty(GPlayer.data.createTime))
                {
                    var registerTime = long.Parse(GPlayer.data.createTime);
                    var curTime = DateControl.getCurrentTimeMillis();
                    activeDays = TimeUtils.getDisBetweenDay(registerTime, curTime);
                }
                builder.put("saveUuid", GPlayer.data.saveUuid);
                builder.put("activeDays", activeDays);
                builder.put("totalOnlineTime", GPlayer.data.user.totalOnlineTime);
            }
        };

        BIControl.appedDictParamAction += dict =>
        {
            if (GPlayer.data != null)
            {
                dict.Add("prayCount", GPlayer.data.user.prayRuneCount);

                var allHeroData = HeroSystemUtils.getAllHeroData();
                if (allHeroData != null)
                {
                    foreach (var heroData in allHeroData)
                    {
                        dict.Add("hero_" + heroData.configId, heroData.level);
                    }
                }

                var placeID = AdventureSystemUtils.getAdvPalceId();
                var waveID = placeID * 100 + AdventureSystemUtils.getAdvWaveId() + 1;
                dict.Add("placeID", placeID);
                dict.Add("waveID", waveID);
                
                var activeDays = 0;
                if (!string.IsNullOrEmpty(GPlayer.data.createTime))
                {
                    var registerTime = long.Parse(GPlayer.data.createTime);
                    var curTime = DateControl.getCurrentTimeMillis();
                    activeDays = TimeUtils.getDisBetweenDay(registerTime, curTime);
                }

                dict.Add("saveUuid", GPlayer.data.saveUuid);
                dict.Add("activeDays", activeDays);
                dict.Add("totalOnlineTime", GPlayer.data.user.totalOnlineTime);
            }
        };

        void _initSDK()
        {
#if !UNITY_EDITOR && (SHINE_SDK_DNSDK || SHINE_SDK_WECHATMINI)
            // 小游戏回到前台事件
            WX.OnShow(result =>
            {
                Ctrl.log("小游戏OnShow事件");
                // var orderData = DYGameData.shareData().getLastOrderData();
                // if (orderData != null && !orderData.isMidasPay() && orderData.reportStatus == 1)
                // {
                //     var req = new SprotoType.C2GS_OrderStatus.request();
                //     req.roleid = GameC.gameLogin._config.data.roleid;
                //     req.orderId = orderData.outTradeNo;
                //     NetSender.SendTimeOut<Protocol.C2GS_OrderStatus>(req, (data) =>
                //     {
                //         var rsp = data as SprotoType.C2GS_OrderStatus.response;
                //         if (rsp.code == 0)
                //         {
                //             orderData.reportStatus = 2;
                //             Ctrl.log("动能上报服务端返回状态 status=" + rsp.status);
                //             var status = rsp.status > 0 ? "" + rsp.status : EnumDnPayStatus.cancel;
                //             BIPayChargeData.create(orderData, status).sendAndDispose();
                //         }
                //     });
                // }
                //
                // // 游戏圈
                // var gameHubEvt = EventGameHubData.create();
                // gameHubEvt.type = gameHubEvt.wxShowType();
                // gameHubEvt.dispatch();
            });
#endif
            MainC.nativeSdk.initSDK((data =>
            {
                Ctrl.log("初始化SDK：" + JsonMapper.ToJson(data));
                finishFunc();
            }));
            GameC.ad.initADSDK((data => { Ctrl.log("初始化广告SDK：" + JsonMapper.ToJson(data)); }));
        }

        _initSDK();
    }

    /// <summary>
    /// 本地存档解析异常
    /// </summary>
    protected override void onPlayerSaveDataError(string message)
    {
        SystemMessageLogic.show("本地存档解析错误\ndid:$1\nmessage:" + message, "", "退出", "",
            exitGame, paramArr: new string[] {MainC.nativeSdk.getDeviceID()});
    }

    /// <summary>
    /// 游戏版本低
    /// </summary>
    protected override void onLocalSaveDataVersionError(string message)
    {
        SystemMessageLogic.show("did:" + MainC.nativeSdk.getDeviceID() + "\nmessage:" + message, "", "确认", "",
            () =>
            {
                if (!string.IsNullOrEmpty(LocalSetting.config.channelGameUrl))
                {
                    Application.OpenURL(LocalSetting.config.channelGameUrl);
                }

                exitGame();
            });
    }

    /** 选择角色登录 */
    protected override void stepPlayerLogin()
    {
        MainLayer.updatInfo("正在初始化数据");
        LoadPlayerResultData loadPlayerResult;
        try
        {
            if (ShineSetting.isSingleGame)
            {
                BIShineLoginData.create(EnumBIShineLoginType.initPlayerDataStart).sendAndDispose();
                GameC.offline.loadPlayer(getPlayerID(), (loadPlayerResult =>
                {
                    if (!loadPlayerResult.isOk)
                    {
                        onLocalSaveDataVersionError(loadPlayerResult.message);
                        Ctrl.errorLog("[GameMainControl] " + loadPlayerResult.message);
                        return;
                    }
                    else
                    {
                        BIShineLoginData.create(EnumBIShineLoginType.initPlayerDataSucess).sendAndDispose();
                        onStepPlayerLoginOver();
                    }
                }));
            }
            else
            {
                GameC.player.initNewPlayer();

                GameC.serverData.Unserialize(
                    (result) =>
                    {
                        if (result == 0)
                        {
                            onStepPlayerLoginOver();
                        }
                        else
                        {
                            Ctrl.errorLog("[GameMainControl loadServerPlayer] " + result);
                            return;
                        }
                    });
            }
        }
        catch (Exception e)
        {
            if (e.InnerException != null)
            {
                Ctrl.errorLog("存档解析异常", e.InnerException.Message + "\n" + e.InnerException.StackTrace);
                onPlayerSaveDataError(e.InnerException.Message);
            }
            else
            {
                Ctrl.errorLog("存档解析异常", e.Message + "\n" + e.StackTrace);
                onPlayerSaveDataError(e.Message);
            }

            Ctrl.errorLog("[GameMainControl] " + e.Message + "\n" + e.StackTrace);
            return;
        }
    }

    protected override void stepCheckPlayer()
    {
        _stepTool.completeStep(checkUser);
    }

    protected override void stepGameStart()
    {
        base.stepGameStart();

        if (isShowJumpGift())
        {
            showJumpGift(doStartGame);
        }
        else
        {
            doStartGame();
        }
    }

    /// <summary>
    /// 显示系统loading页面
    /// </summary>
    /// <param name="show"></param>
    public override void showSystemLoading(bool show)
    {
        base.showSystemLoading(show);
        if (show) SystemLoadingLogic.show();
        else SystemLoadingLogic.dispose();
    }

    /// <summary>
    /// 显示系统提示页面
    /// </summary>
    /// <param name="show"></param>
    public override void showTopTextInfo(string str)
    {
        base.showTopTextInfo(str);
        if (string.IsNullOrEmpty(str)) return;
        TopTextInfoLogic.show(str);
    }

    /// <summary>
    /// 显示系统提示页面
    /// </summary>
    public override void showSystemMessage(string content, string title = "", string confirmStr = "",
        string cancelStr = "",
        Action confirmFunc = null, Action cancelFunc = null, string[] paramArr = null, bool isBackDispose = true)
    {
        base.showSystemMessage(content, title, confirmStr, content, confirmFunc, cancelFunc, paramArr, isBackDispose);
        SystemMessageLogic.show(content, title, confirmStr, content, confirmFunc, cancelFunc, paramArr, isBackDispose);
    }

    private void doStartGame()
    {
        // long permissionLevel = UserSystemUtils.getIntVal("permissionLevel");
        // if (!ShineSetting.isRelease || permissionLevel >= 1)
#if SHINE_SDK_WECHATMINI && !UNITY_EDITOR
        var accountInfo = WX.GetAccountInfoSync();
        var envVersion = accountInfo.miniProgram.envVersion;
        var isDebug = envVersion == "develop";//开发版
        if(isDebug)
#endif
        {
#if UNITY_EDITOR
            DebugPanelLogic.show();
#endif
        }

        GFGUIUtils.showWithTransform((action =>
        {
            BIShineLoginData.create(EnumBIShineLoginType.enterLayerHeroStart).sendAndDispose();
            GameC.scene.openScene(new SampleScene(), () =>
            {
                try
                {
                    action?.Invoke();
                }
                catch (Exception e)
                {
                    Ctrl.errorLog("action:" + e.Message);
                }

                try
                {
                    MainLayer.dispose();
                }
                catch (Exception e)
                {
                    Ctrl.errorLog("hide:" + e);
                }
            });
        }));
    }


    /// <summary>
    /// 是否显示跳转礼包
    /// </summary>
    /// <returns></returns>
    private bool isShowJumpGift()
    {
        var query = getQueryStr();
        ;
        return query.Contains("taptap");
    }

    private void showJumpGift(Action func)
    {
        var query = getQueryStr();
        var req = new SprotoType.C2GS_JumpGiftRequest.request();
        req.roleid = GameC.gameLogin._config.data.roleid;
        req.code = query;

        NetSender.Send<Protocol.C2GS_JumpGiftRequest>(req, (data) =>
        {
            var rsp = data as SprotoType.C2GS_JumpGiftRequest.response;
            if (rsp.code == 0)
            {
                // DYGameData.shareData().jumpGiftData = rsp.jumpGiftData;
                doShowJumpGift(func);
            }
        });
    }

    private void doShowJumpGift(Action func)
    {
        {
            func?.Invoke();
        }
    }

    /// <summary>
    /// 获取query字段Str
    /// </summary>
    /// <returns></returns>
    private string getQueryStr()
    {
        var query = "";
#if !UNITY_EDITOR && (SHINE_SDK_DNSDK || SHINE_SDK_WECHATMINI)
        var queryDict = WX.GetLaunchOptionsSync().query;
        if (queryDict != null)
        {
            query = JsonConvert.SerializeObject(queryDict);
        }
#endif
        return query;
    }


    /**
     * 设置分享参数
     */
    private void setShareAppMessage()
    {
#if !UNITY_EDITOR && (SHINE_SDK_DNSDK || SHINE_SDK_WECHATMINI)
        try
        {
            var query = "inviter=" + GameC.gameLogin._config.data.roleid;
            WX.OnShareAppMessage(new WXShareAppMessageParam
            {
                title = "礼包码VIP888，登录领超多体力",
                imageUrlId = "JYuhLgxMRzmoZ5JgCN7qfA==",
                imageUrl =
                    "https://mmocgame.qpic.cn/wechatgame/zSuhyxyHdWT19x5vFlkmAEicVmd4Ls8pibibKm9HWhVsCr6Ijf4k5t6xzK0xvcVicF8Q/0",
                query = query
            });
            Ctrl.log("设置分享参数：" + query);
        }
        catch (Exception e)
        {
            Ctrl.errorLog("[DnSDK] 设置分享参数失败", e);
        }
#endif
    }
}