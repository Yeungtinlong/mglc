using System;
using System.Collections.Generic;
using Firebase;
using Firebase.Analytics;
using Firebase.Extensions;
using ShineEngine;
using UnityEngine;

public class FireBaseAnalytics : IAnalyticsSDK
{
    static DependencyStatus dependencyStatus = DependencyStatus.UnavailableOther;

    static protected bool firebaseInitialized = false;

    private void initializeFirebase(string channel)
    {
        Ctrl.log("启动FireBase数据收集");
        FirebaseAnalytics.SetAnalyticsCollectionEnabled(true);

        FirebaseAnalytics.SetUserProperty(FirebaseAnalytics.UserPropertySignUpMethod, channel);
        FirebaseAnalytics.SetUserId(GameC.player.getData().saveUuid);
        FirebaseAnalytics.SetSessionTimeoutDuration(new TimeSpan(0, 1, 0));
        firebaseInitialized = true;
    }

    public void initSDK(string channel, Dictionary<string, string> argsDict = null)
    {
        FirebaseApp.CheckAndFixDependenciesAsync().ContinueWithOnMainThread(task =>
        {
            dependencyStatus = task.Result;
            if (dependencyStatus == DependencyStatus.Available)
            {
                initializeFirebase(channel);
            }
            else
            {
                Ctrl.errorLog("Could not resolve all Firebase dependencies: " + dependencyStatus);
            }
        });
    }

    public void sendEvent(string eventName, Dictionary<string, string> attributes = null)
    {
        if (firebaseInitialized)
        {
            Parameter[] arr = new Parameter[attributes.Count];
            int index = 0;
            foreach (var keyValuePair in attributes)
            {
                arr[index++] = new Parameter(keyValuePair.Key, keyValuePair.Value);
            }

            FirebaseAnalytics.LogEvent(eventName, arr);
        }
    }

    public void statRegister(string userId)
    {
        if (firebaseInitialized)
        {
            FirebaseAnalytics.LogEvent(FirebaseAnalytics.EventSignUp);
        }
    }

    public void statLogin(string userId)
    {
        if (firebaseInitialized)
        {
            FirebaseAnalytics.LogEvent(FirebaseAnalytics.EventLogin);
        }
    }

    public void statCreateRole(string userId, string roleName = "player")
    {
        if (firebaseInitialized)
        {
            FirebaseAnalytics.LogEvent("CreateRole", new Parameter("roleName", roleName));
        }
    }

    public void statSubmitPayment(string userId, string orderId, string item, int amount = 1)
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