using System;
using ShineEngine;
using TapTap.Bootstrap;
using TapTap.Common;
using TapTap.Moment;

public class TapTapMomentSDK : IGameMomentSDK
{
    public int tapMomentCount = 0;

    private bool isShow = true;

    public void initSDK()
    {
        TapMoment.Init("I9AvPdpt6jc06ucM6F");
        TapMoment.SetCallback(onTapMoment);
        TapMoment.SetGameScreenAutoRotate(false);
        //每分钟请求同步信息
        TimeDriver.instance.setInterval((i => { TapMoment.FetchNotification(); }), 60 * 1000);
    }

    /// <summary>
    ///     CALLBACK_CODE_PUBLISH_SUCCESS	10000	动态发布成功
    ///     CALLBACK_CODE_PUBLISH_FAIL	10100	动态发布失败
    ///     CALLBACK_CODE_PUBLISH_CANCEL	10200	关闭动态发布页面
    ///     CALLBACK_CODE_GET_NOTICE_SUCCESS	20000	获取新消息成功
    ///     CALLBACK_CODE_GET_NOTICE_FAIL	20100	获取新消息失败
    ///     CALLBACK_CODE_MOMENT_APPEAR	30000	动态页面打开
    ///     CALLBACK_CODE_MOMENT_DISAPPEAR	30100	动态页面关闭
    ///     CALLBACK_CODE_ClOSE_CANCEL	50000	取消关闭所有动态界面（弹框点击取消按钮）
    ///     CALLBACK_CODE_ClOSE_CONFIRM	50100	确认关闭所有动态界面（弹框点击确认按钮）
    ///     CALLBACK_CODE_LOGIN_SUCCESS	60000	动态页面内登录成功
    ///     CALLBACK_CODE_SCENE_EVENT	70000	场景化入口回调
    /// </summary>
    /// <param name="code"></param>
    /// <param name="msg"></param>
    protected void onTapMoment(int code, string msg)
    {
        if (code == 20000)
        {
            int num = Int32.Parse(msg);
            tapMomentCount = num;
        }
    }

    /// <summary>
    /// 打开动态
    /// </summary>
    public void openMoment()
    {
        tapMomentCount = 0;
        isShow = false;
        TapMoment.Open(Orientation.ORIENTATION_PORTRAIT);
    }

    public int momentCount()
    {
        if (isShow)
            return tapMomentCount;
        return 0;
    }
}