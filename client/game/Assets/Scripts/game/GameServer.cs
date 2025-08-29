using System;
using ShineEngine;
using BestHTTP.WebSocket;
using Newtonsoft.Json;
using SprotoType;
#if !NETCOREAPP && (SHINE_SDK_DNSDK || SHINE_SDK_WECHATMINI)
using WeChatWASM;
#endif

/// <summary>
/// 游戏服务
/// </summary>
[Hotfix]
public class GameServer : BaseServer
{
    
    /** 是否显示了delayUI */
    private bool _isShowDelayUI = false;

    private bool _isConnectServer = false;
    private int heatTick = 0;
    private int lastHeartTime = 0;

    //是否允许断线重连标记,被顶号后不断线重连
    private bool _tryConnectFlg = true;
    public static bool _openReconnect = true;

    //最大token超时重连次数
    public int reconnectCount = 0;
    
    public static bool isInGame = false;


    /// <summary>
    /// 正式服 boxhero2
    /// 测试服 appid
    /// </summary>
    public static string appid = "boxhero2";

    /// <summary>
    /// 登录服地址
    /// 测试服 https://tinylogin.youwanshe.cn
    /// 正式服 http://43.136.91.80:8885
    /// </summary>
    public static string loginUrl = "https://tinylogin.youwanshe.cn/app";
    // public static string loginUrl = "https://tinylogin.youwanshe.cn/test";
    
    
    /// <summary>
    /// 公共测试服 8828
    ///  王鹏亮 8188
    /// </summary>
    public static int serverPort = 8828; //测试服端口   

    private int accountid = 0;

    /// <summary>
    /// 公共测试服 8887
    ///  王鹏亮 8888
    /// </summary>
    private int serverWBPort = 8887; //服务器web端口


    public override void init()
    {
        base.init();

        NetCore.Init();
        NetSender.Init();
        NetReceiver.Init();
        NetCore.enabled = true;

    }

    /// <summary>
    /// 连接游戏服
    /// </summary> 
    public override void connect(Action<int, string> complateFunc)
    {
        if (GameC.gameLogin == null || GameC.gameLogin._config.data == null || GameC.gameLogin._config.code != 0 ||
            GameC.gameLogin._config.data.token.Length <= 5)
        {
            Ctrl.errorLog("账号数据错误 ");
            complateFunc(-1, "User data exception");
            return;
        }
        
#if UNITY_EDITOR
        if(GameC.gameLogin._config.data.tcpPort == 0)
        {
            NetCore.isUseWBSocket = true;
        }
#endif
      


        if (NetCore.isUseWBSocket)
        {
            if (string.IsNullOrEmpty(GameC.gameLogin._config.data.weburl))
            {
                Ctrl.errorLog("登录异常，未知服务器  GameC.gameLogin._config.data.weburl 为空");
                complateFunc(-2, "Login exception, unknown server");
                return;
            }

            NetCore.ConnectWB(GameC.gameLogin._config.data.weburl, (ws) =>
                {
                    Ctrl.log("[GameServer] WSS Content Result : " + NetCore.connected);

                    _isConnectServer = true;
                    //登录
                    LoginGameServer(complateFunc);
                },
                (ws, error) =>
                {
                    Ctrl.errorLog("WSS Content Failed : " + error);
                   
                    complateFunc(-3, error);
                    if (SystemLoadingLogic.getViewCount() == 0)
                    {
                        SystemLoadingLogic.show();
                    }
                });
        }
        else
        {
            NetCore.Connect(GameC.gameLogin._config.data.gameserverip, serverPort, () =>
            {
                Ctrl.log("socket连接游戏服: " + NetCore.connected);

                _isConnectServer = true;
                //登录
                LoginGameServer(complateFunc);
            });
        }
    }


    public void opOpen(WebSocket ws)
    {
    }

    /// <summary>
    /// 登录游戏服,1=>校验token，2=>进入游戏
    /// </summary>
    public void LoginGameServer(Action<int, string> complateFunc)
    {
        var req = new SprotoType.C2GS_CheckToken.request();
        req.token = GameC.gameLogin._config.data.token;
        req.account = GameC.gameLogin._config.data.account;
        req.version = "1.0.0";
        req.forward = "";
        req.roleid = GameC.gameLogin._config.data.roleid;


        NetSender.Send<Protocol.C2GS_CheckToken>(req, (data) =>
        {
            var rsp = data as SprotoType.C2GS_CheckToken.response;
            Ctrl.log("服务器返回token校验 " + rsp.message + " | " + rsp.code + " | " + rsp.status);

            if (rsp.code == 0)
            {
                EnterGame(complateFunc);
            }
            else
            {
                complateFunc((int)rsp.code, rsp.message);
                TopTextInfoLogic.show(rsp.message);
            }
        });
    }

    /// <summary>
    /// 2=>进入游戏
    /// </summary>
    public override void EnterGame(Action<int, string> complateFunc)
    {
        var req = new SprotoType.C2GS_EnterGame.request();
        req.roleid = GameC.gameLogin._config.data.roleid;
        req.account = GameC.gameLogin._config.data.account;
        req.serverson = GameC.gameLogin._config.data.serversonid;
        req.name = GameC.gameLogin._config.data.name ?? "";
        req.avatar = GameC.gameLogin._config.data.avatar ?? "";
        req.openid = GameC.gameLogin._accountConfig.openid;
        req.clienversion = LocalSetting.config.gameVersion;
        req.bronServersonid = GameC.gameLogin._config.data.bronServersonid;

        try
        {
            NetSender.Send<Protocol.C2GS_EnterGame>(req, (data) =>
            {
                Ctrl.log("[GameServer] C2GS_EnterGame 返回 " + data.ToString());
                var rsp = data as C2GS_EnterGame.response;
                Ctrl.log("[GameServer] " + rsp.message);
                Ctrl.log("[GameServer] " + rsp.code);

                //TODO: rep.isNewPlayer 是否新创建角色
                if (rsp.isNewPlayer)
                {
                    // DYRedPointData.shareData().clearRuneCache();
                    //
                    // MainC.save.delKey("taskPos");
                    // MainC.save.delKey("giftNewPlayer");
                    // MainC.save.delKey("red_" + GRedPointType.AbyssEntry);
                    // MainC.save.delKey("red_" + GRedPointType.HuntEntry);
                    // MainC.save.delKey("red_" + GRedPointType.DispatchEntry);
                }

                if (rsp.code == 0)
                {
                    //GetPlayerData(req.roleid);
                    complateFunc(0, "");
                }
                else
                {
                    complateFunc(1, rsp.message);
                }
            });
        }
        catch (Exception e)
        {
            complateFunc(1, e.Message);
        }
    }


    public void ReConnectServer()
    {
        if (_isConnectServer) return;

        connect((result, error) =>
        {
            if (result == 0)
            {
                
                GameC.serverData.Unserialize((result) =>
                {
                    GameC.fgui.refreshData();
                },null,1,1);
                
              
                Ctrl.errorLog("=======================开始重连,重连成功");
                ///////////////////////////////////////////////////////////隐藏loading
                SystemLoadingLogic.dispose();
            }
            else
            {
                TopTextInfoLogic.show(error);
                
                if (reconnectCount < 3)
                {
                    Ctrl.errorLog("=======================token outime begin login");

                    string query = "unity editor";
                    
#if !UNITY_EDITOR && (SHINE_SDK_DNSDK || SHINE_SDK_WECHATMINI)
                    try
                    {
                        var queryDict = WX.GetLaunchOptionsSync().query;
                        if (queryDict != null)
                        {
                            query = JsonConvert.SerializeObject(queryDict);
                        }
                        Ctrl.log("解析WX启动参数：" + query);
                    }
                    catch (Exception e)
                    {
                        Ctrl.errorLog(e);
                    }
#endif
                    
                    GameC.gameLogin.login<CallbackData_login>(GameC.gameLogin._accountConfig.account,
                        GameC.gameLogin._accountConfig.passwd, "", query, (() =>
                        {
                            Ctrl.log("re Login Server Success...");
                            connect((result, error) =>
                            {
                                if (result != 0)
                                {
                                    reconnectCount++;
                                }
                                else
                                {
                                    SystemLoadingLogic.dispose();
                                    reconnectCount = 0;
                                }
                            });
                        }), (s =>
                        {
                            TopTextInfoLogic.show("尝试重新链接... " + reconnectCount);
                            reconnectCount++;
                        }));
                }
                else
                {
                    Ctrl.errorLog("=======================try connect 3 times begin");

                    lastHeartTime = 0;
                    reconnectCount = 0;
                    _openReconnect = false;
                    SystemMessageLogic.show("无法链接服务器", "错误", "重试", null, (() =>
                    {
                        _isConnectServer = false;
                        Ctrl.errorLog("=======================try connect 3 times end", _isConnectServer);
                        ReConnectServer();
                    }),isBackDispose:false);
                }
            }
        });
    }

    public void SayPing()
    {
        if (!_isConnectServer) return;

        var req = new SprotoType.C2GS_PingTest.request();
        req.str = "i";
        req.roleid = GameC.gameLogin._config.data.roleid;

        NetSender.Send<Protocol.C2GS_PingTest>(req, (data) =>
        {
            if (GPlayer.data != null)
            {
                GPlayer.data.user.timeData.curServerTime =
                    Convert.ToInt64((data as SprotoType.C2GS_PingTest.response).msg);
            }

            lastHeartTime = 0;
        });
    }


    protected override void onFrame(int delay)
    {
        base.onFrame(delay);

        if(isInGame == false) return;
        
        if (GameC.gameLogin == null || GameC.gameLogin._config.data == null || GameC.gameLogin._config.code != 0 ||
            GameC.gameLogin._config.data.token.Length <= 5) return;

        NetCore.Dispatch();

        
        
        heatTick += delay;
        if (heatTick > 2000)
        {
            heatTick = 0;
            lastHeartTime++;
            SayPing();
        }


        if (lastHeartTime > 3 && _tryConnectFlg)
        {
            if (SystemLoadingLogic.getViewCount() == 0)
            {
                SystemLoadingLogic.show();
            }

            lastHeartTime = -10;
            _isConnectServer = false;

            Ctrl.errorLog("Heartbeat Timeout Active disconnect!");
            ReConnectServer();

            Ctrl.errorLog("heartbeat stop ===================1", _openReconnect, NetCore.connected);
        }
    }


    protected override void onConnect()
    {
        GameC.main.connectGameSuccess();
    }

    protected override void onConnectFailed()
    {
        Ctrl.printForIO("Connect Failed Once");

        if (GameC.main.isRunning())
        {
            GameC.main.connectGameFailed();
        }
    }

    protected override void onClose()
    {
        Ctrl.log("Client Disconnect");

        if (GameC.main.isRunning())
        {
            GameC.main.onGameSocketClosed();
        }
    }
    
    
    public override void setReconnectFlg(int type)
    {
        NetCore.DestoryWebSocket();
        _tryConnectFlg = false;
        _isConnectServer = false;
        _openReconnect = false;
        
        SystemMessageLogic.show("您的账号已在其他设备登录，如在当前设备继续游戏请重新登录？", "提示", "重新登录", null, (() =>
        {
            
            GameC.server.connect((i,error) =>
            {
                GameServer._openReconnect = true;
                GameC.serverData.Unserialize((result) =>
                {
                    if (result == 0)
                    {
                        GameC.main.initSystem();
                        GameC.sys.onStartUpdate();
                        GameC.fgui.refreshData();
                    }
                    else
                    {
                        TopTextInfoLogic.show("重连失败,请重新登录");
                    }
                }, () =>
                {
                    GameC.main.runtimeVersion++;
                    GameC.sys.reset();
                    GameC.data.reset();
            
                },1);
            });
            
        }),isBackDispose:false);
	
    }

    // /// <summary>
    // /// 是否开启Ab测试
    // /// </summary>
    // /// <param name="funcKey"></param>
    // /// <returns></returns>
    // public bool isAbTestOpen(string funcKey)
    // {
    //     return (MainC.remoteConfig as GRemoteConfigControl).isAbTestOpen(funcKey) && 
    //     GameC.gameLogin._config.data.roleid % 2 == 1;
    // }
}