using System;
using System.Collections.Generic;
using System.Reflection;
using ShineEngine;
using SprotoType;
#if DY_MINI_GAME
using StarkSDKSpace;
#endif
using UnityEngine;
using EquipAttributeItemData = SprotoType.EquipAttributeItemData;
using ItemShopDailyData = SprotoType.ItemShopDailyData;
using ShopDailyData = SprotoType.ShopDailyData;

/// <summary>
/// 服务器数据
/// </summary>
public partial class GServerDataControl : ServerDataControl
{
    public override void init()
    {
        initHandler();
    }

    public override void Unserialize(Action<int> complateFunc, Action preHandleData = null, int type = 0,
        int loginType = 0) //type==0是登录。type==1是切换服务器 ; loginType == 0正常登录 loginType == 1断线重连
    {
        if (type == 0)
            BIShineLoginData.create(EnumBIShineLoginType.initPlayerDataStart).sendAndDispose();


        //base.Unserialize(complateFunc);

        var req = new SprotoType.C2GS_PlayerData.request();
        req.roleid = GameC.gameLogin._config.data.roleid;
        req.accountCreateTime = GameC.gameLogin._config.data.createTime_acc;
        Ctrl.log("[GServerDataControl] GetPlayerData 请求 ");
        NetSender.Send<Protocol.C2GS_PlayerData>(req, (data) =>
        {
            Ctrl.log("[GServerDataControl] GetPlayerData 返回 " + data.ToString());
            var rsp = data as SprotoType.C2GS_PlayerData.response;

            try
            {
                preHandleData?.Invoke();
            }
            catch (Exception e)
            {
                Ctrl.errorLog("[GServerDataControl] 数据解析错误：" + e);
                SystemMessageLogic.show("数据解析错误：" + e.Message, "错误", "联系客服", null, (() =>
                    {
#if DY_MINI_GAME
                        StarkSDK.API.OpenCustomerServicePage(
                            (flag) =>
                            {
                                if (flag)
                                {
                                    Debug.LogWarning("[打开客服页 - 成功]");
                                }
                                else
                                {
                                    Debug.LogWarning("[打开客服页 - 失败]");
                                }
                            });
#else
                        BoardKefuLogic.show();
#endif
                    }),
                    isBackDispose: false);
                return;
            }


            try
            {
                complateFunc(0);
            }
            catch (Exception e)
            {
                Ctrl.errorLog("数据解析错误：" + e);
                SystemMessageLogic.show("数据解析完成阶段错误：" + e.Message, "错误", "联系客服", null,
                    (() =>
                    {
#if DY_MINI_GAME
                        StarkSDK.API.OpenCustomerServicePage(
                            (flag) =>
                            {
                                if (flag)
                                {
                                    Debug.LogWarning("[打开客服页 - 成功]");
                                }
                                else
                                {
                                    Debug.LogWarning("[打开客服页 - 失败]");
                                }
                            });
#else
                        BoardKefuLogic.show();
#endif
                    }), isBackDispose: false);
                return;
            }

            if (type == 0)
                BIShineLoginData.create(EnumBIShineLoginType.initPlayerDataSucess).sendAndDispose();
            ;
        });


        SystemLoadingLogic.dispose();
    }

    /// <summary>
    /// 初始化角色信息
    /// </summary>
    private void initHandler()
    {
    }
}