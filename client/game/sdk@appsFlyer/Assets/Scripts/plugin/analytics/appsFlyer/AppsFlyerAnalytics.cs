using System.Collections.Generic;
using FairyGUI;
using ShineEngine;
using UnityEngine;

public class AppsFlyerAnalytics : IAnalyticsSDK
{
    private const string devKey = "SLXuTiv2CCmziRrVdDVtGQ";
    private const string appID = "1622815409";

    public void initSDK(string channel, Dictionary<string, string> argsDict = null)
    {
        GameObject gameObject = new GameObject("AppsFlyerObject");
        GameObject.DontDestroyOnLoad(gameObject);
        var af = gameObject.AddComponent<AppsFlyerObjectScript>();
        af.devKey = devKey;
        af.appID = appID;
        af.isDebug = false;
        Ctrl.log("AppsFlyerObject is create!");
    }

    public void sendEvent(string eventName, Dictionary<string, string> attributes = null)
    {
        Ctrl.log("AppsFlyerAnalytics sendEvent");
    }

    public void statRegister(string userId)
    {
        Ctrl.log("AppsFlyerAnalytics statRegister");
    }

    public void statLogin(string userId)
    {
        Ctrl.log("AppsFlyerAnalytics statLogin");
    }

    public void statCreateRole(string userId, string roleName = "player")
    {
        Ctrl.log("AppsFlyerAnalytics statCreateRole");
    }

    public void statSubmitPayment(string userId, string orderId, string item, int amount = 1)
    {
        Ctrl.log("AppsFlyerAnalytics statSubmitPayment");
    }

    public void statAdStart(string userId, string adType, string adName)
    {
        Ctrl.log("AppsFlyerAnalytics statAdStart");
    }

    public void statAdFinish(string userId, string adType, string adName)
    {
        Ctrl.log("AppsFlyerAnalytics statAdFinish");
    }

    public void statAdFail(string userId, string adType, string adName, string detail)
    {
        Ctrl.log("AppsFlyerAnalytics statAdFail");
    }
}