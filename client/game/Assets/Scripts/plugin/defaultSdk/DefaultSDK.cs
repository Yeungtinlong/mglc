using System.Collections.Generic;
using ShineEngine;
using UnityEngine;
using UnityEngine.Scripting;

[Preserve]
public class DefaultSDK : IAnalyticsSDK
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
    }

    public void statRegister(string userId)
    {
    }

    public void statLogin(string userId)
    {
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