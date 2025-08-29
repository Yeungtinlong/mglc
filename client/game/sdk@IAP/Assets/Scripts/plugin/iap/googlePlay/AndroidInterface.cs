using System;
using System.Threading;
using ShineEngine;
using UnityEngine;

/// <summary>
/// 对应android端接口
/// </summary>
public class AndoridInterface : AndroidJavaProxy
{
    public Action<AndroidJavaObject> javaObjectCallBack;

    private Action<string> stringCallBack;

    private Action<int> intCallBack;

    private Action<bool> boolCallBack;

    public AndoridInterface(Action<string> callback) : base("com.cljd.googleplaylib.IBillingHelper")
    {
        stringCallBack = callback;
    }

    public AndoridInterface(Action<int> callback) : base("com.cljd.googleplaylib.IBillingHelper")
    {
        intCallBack = callback;
    }

    public AndoridInterface(Action<bool> callback) : base("com.cljd.googleplaylib.IBillingHelper")
    {
        boolCallBack = callback;
    }

    public AndoridInterface(Action<AndroidJavaObject> callback) : base("com.cljd.googleplaylib.IBillingHelper")
    {
        javaObjectCallBack = callback;
    }

    public void onJavaObjectCallBack(AndroidJavaObject data)
    {
        Ctrl.log("[AndroidInterface.onJavaObjectCallBack] ThreadID: " + Thread.CurrentThread.ManagedThreadId + " data:" + data);
        if (javaObjectCallBack != null)
        {
            ThreadControl.addMainFunc(() =>
            {
                javaObjectCallBack(data);
            });
        }
    }

    public void onBoolCallBack(bool data)
    {
        Ctrl.log("[AndroidInterface.onBoolCallBack] ThreadID: " + Thread.CurrentThread.ManagedThreadId + " data:" + data);
        if (boolCallBack != null)
        {
            ThreadControl.addMainFunc(() =>
            {
                boolCallBack(data);
            });
        }
    }

    public void onStringCallBack(string data)
    {
        Ctrl.log("[AndroidInterface.onStringCallBack] ThreadID: " + Thread.CurrentThread.ManagedThreadId + " data:" + data);
        if (stringCallBack != null)
        {
            ThreadControl.addMainFunc(() => { stringCallBack(data); });
        }
    }

    public void onIntCallBack(int data)
    {
        Ctrl.log("[AndroidInterface.onIntCallBack] ThreadID: " + Thread.CurrentThread.ManagedThreadId + " data:" + data);
        if (intCallBack != null)
        {
            ThreadControl.addMainFunc(() => { intCallBack(data); });
        }
    }
}