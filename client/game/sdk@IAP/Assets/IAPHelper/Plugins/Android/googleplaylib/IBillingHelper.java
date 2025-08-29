package com.cljd.googleplaylib;

/**
 * 对接 c# 端接口
 */
public interface IBillingHelper {

    public void onJavaObjectCallBack(Object data);

    public void onBoolCallBack(boolean data);

    public void onStringCallBack(String data);

    public void onIntCallBack(int data);
}
