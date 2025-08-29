using System;
using System.Collections.Generic;
using ShineEngine;
using UnityEngine;
using UnityEngine.Scripting;
using WeChatWASM;

[Preserve]
public class DnSDK : IAnalyticsSDK
{

    private static int lastServerId = -1;

    public void initSDK()
    {
        
    }

    public void setUserData(string key, object value, int type)
    {
        
    }

    public void sendEvent(string eventName, Dictionary<string, object> attributes = null)
    {
#if UNITY_EDITOR
        Ctrl.log("[DnSDK] 处理： " + JsonUtility.ToJson(attributes)); 
#endif


        int serverId = 0;
        if (GameC.gameLogin?._config?.data != null)
        {
            if(GameC.gameLogin?._config?.data?.mergeid != 0)
            {
                serverId = GameC.gameLogin._config.data.mergeid;
            }
            else
            {
                serverId = GameC.gameLogin._config.data.serversonid;
            }
        }
        if (GameC.gameLogin?._config?.data != null && lastServerId != serverId )
        {
            lastServerId = serverId;
            var com = new Dictionary<string, string>();
            com.Add("server_region",lastServerId.ToString());
            Wb.TjManager.Instance.SetCommonParameter(com);
            Ctrl.log("刷新服ID:" + lastServerId);
        }

        if (eventName == "teach")
        {
            var paramsDic = new Dictionary<string, string>
            {
                {"tid", attributes["des"].ToString()},
                {"tutorial_status", attributes["state"].ToString()},
                {"time", attributes["time"].ToString()},
            };
            Wb.TjManager.Instance.TJCustomEvent("user_tutorial", paramsDic);
        }
        if (eventName == "box")
        {
            var paramsDic = new Dictionary<string, string>
            {
                {"boxIndex", attributes["boxIndex"].ToString()},
                {"equipName", attributes["equipName"].ToString()},
                {"equipQuality", attributes["equipQuality"].ToString()},
            };
            Wb.TjManager.Instance.TJCustomEvent("user_openbox", paramsDic);
        }
        else if (eventName == EnumShineBI._login)
        {
            Wb.TjManager.Instance.TJCustomEvent("sky_login",attributes["step"].ToString());
            
            if (attributes["step"].ToString() == EnumBIShineLoginType.enterLayerHeroSucess)
            {
                Wb.TjManager.Instance.TJCustomEvent("app_home_show");
            }
            else if (attributes["step"].ToString() == EnumBIShineLoginType.loginServerSucess)
            {
                Wb.TjManager.Instance.TjSendTrackingEvent("active");
            }
            else if (attributes["step"].ToString() == EnumBIShineLoginType.gameServerConectSucess)
            {
                Wb.TjManager.Instance.TjSendTrackingEvent("active_register");
            }
            else if (attributes["step"].ToString() == EnumBIShineLoginType.initPlayerDataSucess)
            {
                Wb.CoreManager.Instance.SetLoginId(attributes["__uuid"].ToString());
                // if (GPlayer.data.adventure.normalDataMap.contains(EnumNormalAdvType.normal))
                // {
                //     var maxLevel = GPlayer.data.adventure.normalDataMap[EnumNormalAdvType.normal].maxUnlockPlaceId;
                //     Wb.TjManager.Instance.SetTjLevelId(maxLevel.ToString());
                // }
            }
        }
        else if (eventName == "level")
        {
            // if (GPlayer.data.adventure.normalDataMap.contains(EnumNormalAdvType.normal))
            // {
            //     var maxLevel = GPlayer.data.adventure.normalDataMap[EnumNormalAdvType.normal].maxUnlockPlaceId;
            //     Wb.TjManager.Instance.SetTjLevelId(maxLevel.ToString());
            // }

            if (attributes["state"].ToString() == "1")
            {
                Wb.TjManager.Instance.StartLevel(attributes["levelId"].ToString());
            }
            else
            {
                if (attributes["result"].ToString() == "1")
                {
                    Wb.TjManager.Instance.FinishLevel(attributes["levelId"].ToString(),
                        attributes["progress"].ToString());
                }
                else
                {
                    Wb.TjManager.Instance.FailLevel(attributes["levelId"].ToString(),
                        attributes["progress"].ToString());
                }
            }
        } 
        // 点击充值
        else if (eventName == "payPurchase")
        {
            var paramsDic = new Dictionary<string, string>
            {
                {"order_id",  attributes["order_id"].ToString()},
                {"level_id",  attributes["level_id"].ToString()},
                {"gift_id",  attributes["gift_id"].ToString()},
                {"gift_type",  attributes["gift_type"].ToString()},
                {"gift_price",  attributes["gift_price"].ToString()},
            };
            Wb.TjManager.Instance.TJCustomEvent("pay_purchase", paramsDic);
            Ctrl.log("上报动能-点击充值，orderId=" + attributes["order_id"]);
        }
        // 充值结果
        else if (eventName == "payCharge")
        {
            var paramsDic = new Dictionary<string, string>
            {
                {"level_id",  attributes["level_id"].ToString()},
                {"charge_money",  attributes["charge_money"].ToString()},
                {"gift_id",  attributes["gift_id"].ToString()},
                {"gift_type",  attributes["gift_type"].ToString()},
                {"gift_price",  attributes["gift_price"].ToString()},
                {"payment_status",  attributes["payment_status"].ToString()},
                {"order_id",  attributes["order_id"].ToString()},
                {"order_timestamp",  attributes["order_timestamp"].ToString()},
                {"is_replenish",  attributes["is_replenish"].ToString()},
            };
            Wb.TjManager.Instance.TJCustomEvent("pay_charge", paramsDic);
            Ctrl.log("上报动能-充值结果，orderId=" + attributes["order_id"]);
        }
        // 充值到账
        else if (eventName == "payOnAccount")
        {
            var paramsDic = new Dictionary<string, string>
            {
                {"level_id", attributes["level_id"].ToString()},
                {"gift_id", attributes["gift_id"].ToString()},
                {"gift_type", attributes["gift_type"].ToString()},
                {"gift_price", attributes["gift_price"].ToString()},
                {"order_id", attributes["order_id"].ToString()},
                {"order_timestamp", attributes["order_timestamp"].ToString()},
                {"is_replenish", attributes["is_replenish"].ToString()},
            };
            Wb.TjManager.Instance.TJCustomEvent("pay_on_account", paramsDic);
            Ctrl.log("上报动能-充值到账，orderId=" + attributes["order_id"]);
        }
        
        // 代币发生变化
        else if (eventName == "payTokenChange")
        {
            var paramsDic = new Dictionary<string, string>
            {
                {"level_id", attributes["level_id"].ToString()},
                {"token_type", attributes["token_type"].ToString()},
                {"before_token", attributes["before_token"].ToString()},
                {"change_token", attributes["change_token"].ToString()},
                {"after_token", attributes["after_token"].ToString()},
                {"add_reduce", attributes["add_reduce"].ToString()},
                {"reason", attributes["reason"].ToString()},
                {"scene", attributes["scene"].ToString()},
            };
            Wb.TjManager.Instance.TJCustomEvent("pay_token_change", paramsDic);
            Ctrl.log("上报动能-代币发生变化，token_type=" + attributes["token_type"]);
        }
    }

    public void statRegister(string userId)
    {
        Ctrl.errorLog("[DnSDK] 不该有的事件 statRegister");
    }

    public void statLogin(string userId)
    {
        Ctrl.errorLog("[DnSDK] 不该有的事件 statLogin");
    }

    public void statCreateRole(string userId, string roleName = "player")
    {
        // Ctrl.errorLog("[DnSDK] 不该有的事件 statCreateRole");
    }

    public void statSubmitPayment(string userId, string orderId, string item, int amount = 1)
    {
    }

    public void statFinishPayment(string userId, string orderId, string item, int amount = 1)
    {
    }

    public void statAdStart(string userId, string adType, string adName)
    {
    }

    public void statAdFinish(string userId, string adType, string adName)
    {
    }

    public void statAdFail(string userId, string adType, string adName, string detail)
    {
    }
}