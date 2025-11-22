using System;
using System.Collections.Generic;
using ShineEngine;
using UnityEngine;
using UnityEngine.Scripting;
using WeChatWASM;

[Preserve]
public class WXSDK : IAnalyticsSDK
{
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
        
    }

    public void statRegister(string userId)
    {
        // Ctrl.errorLog("[DnSDK] 不该有的事件 statRegister");
    }

    public void statLogin(string userId)
    {
        // Ctrl.errorLog("[DnSDK] 不该有的事件 statLogin");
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