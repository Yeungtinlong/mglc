using System;
using System.Collections.Generic;
using ShineEngine;
using ThinkingAnalytics;
using ThinkingAnalytics.Wrapper;
using UnityEngine.Scripting;
using Newtonsoft.Json;
#if !UNITY_EDITOR && (SHINE_SDK_DNSDK || SHINE_SDK_WECHATMINI)
using WeChatWASM;
#endif

[Preserve]
public class TASDK : IAnalyticsSDK
{
    public void initSDK()
    {
        try
        {
#if !UNITY_EDITOR && (SHINE_SDK_DNSDK || SHINE_SDK_WECHATMINI)
            var queryDict = WX.GetLaunchOptionsSync().query;
            if (queryDict != null && queryDict.ContainsKey("__wx_channel"))
            {
                setUserData("channel", queryDict["__wx_channel"], 2);
            }
            else if (queryDict != null && queryDict.ContainsKey("channel"))
            {
                setUserData("channel", queryDict["channel"], 2);
            }
            else
            {
                setUserData("channel", LocalSetting.channel, 2);
            }
#else
            setUserData("channel", LocalSetting.channel, 2);
#endif
        }
        catch (Exception e)
        {
        }
    }

    /// <summary>
    /// 设置用户属性 1.设置 2.设置一次性数据 3.添加数据
    /// </summary>
    /// <param name="key"></param>
    /// <param name="value"></param>
    /// <param name="type"></param>
    public void setUserData(string key, object value, int type)
    {
        var dict = new Dictionary<string, object>();
        dict.Add(key, value.ToString());
        if (type == 1)
        {
            ThinkingAnalyticsAPI.UserSet(dict);
        }
        else if (type == 2)
        {
            ThinkingAnalyticsAPI.UserSetOnce(dict);
        }
        else if (type == 3)
        {
            ThinkingAnalyticsAPI.UserAdd(dict);
        }
    }

    public void sendEvent(string eventName, Dictionary<string, object> attributes = null)
    {
#if UNITY_EDITOR
        return;
#endif
        //屏蔽开宝箱，上报数据量太大
        if (eventName.Equals("payTokenChange"))
        {
            return;
        }

        if (eventName.Equals("navigation"))
        {
            return;
        }

        if (eventName.Equals("battleStart"))
        {
            return;
        }

        if (eventName.Equals("battleEnd"))
        {
            return;
        }

        if (eventName.Equals("equip"))
        {
            return;
        }

        if (eventName.Equals("task"))
        {
            return;
        }

        if (eventName.Equals(EnumShineBI._login))
        {
            return;
        }

        if (eventName.Equals("teach"))
        {
            return;
        }

        if (eventName == "register")
        {
            if (ShineSetting.isSingleGame || (GameC.gameLogin?._config?.data != null && GameC.gameLogin._config.data.isNewPlayer))
            {
                ThinkingAnalyticsAPI.Track(eventName, attributes);
            }
        }
        else
        {
            ThinkingAnalyticsAPI.Track(eventName, attributes);
        }

        if (eventName == "login" || eventName == "payOnAccount")
        {
            setUserData();
        }
    }

    private void setUserData()
    {
        //用户字段
        var dict = new Dictionary<string, object>();
        if (GameC.gameLogin?._accountConfig != null &&
            !StringUtils.isNullOrEmpty(GameC.gameLogin._accountConfig.openid))
        {
            dict.Add("openid", GameC.gameLogin._accountConfig.openid);
        }

        if (GameC.gameLogin?._config?.data != null)
        {
            if (!string.IsNullOrEmpty(GameC.gameLogin._config.data.name))
            {
                dict["roleName"] = GameC.gameLogin._config.data.name;
            }
            else
            {
                dict["roleName"] = "default";
            }

            dict["registServerId"] = GameC.gameLogin._config.data.bronServersonid;


            dict["prTime"] = DateTimeOffset.FromUnixTimeSeconds(GameC.gameLogin._config.data
                .createTime_acc).LocalDateTime;
            dict["crTime"] = DateTimeOffset.FromUnixTimeSeconds(GameC.gameLogin._config.data
                .createTime_role).LocalDateTime;
            dict["upid"] = GameC.gameLogin._config.data.upid;
            dict["mergeid"] = GameC.gameLogin._config.data.mergeid;
            dict["serversonid"] = GameC.gameLogin._config.data.serversonid;
            dict["money"] = GameC.gameLogin._config.data.money;
        }

        ThinkingAnalyticsAPI.UserSet(dict);
    }

    public void statRegister(string userId)
    {
        ThinkingAnalyticsAPI.Login(userId);
    }

    public void statLogin(string userId)
    {
        ThinkingAnalyticsAPI.Login(userId);
    }

    public void statCreateRole(string userId, string roleName = "player")
    {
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