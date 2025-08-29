/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class SystemLoadingData : IShowData
{
    /// <summary>
    /// 等待时间(毫秒)
    /// </summary>
    public int waitTime;

    /// <summary>
    /// 回调
    /// </summary>
    public Action over;
}
public partial class SystemLoadingLogic : BaseLogic
{
    public override void onShow()
    {
        config.isBackDispose = false;

        if (showData.waitTime > 0)
        {
            addTimeOutFunc(onTimeOut, showData.waitTime);
        }
    }

    private void onTimeOut()
    {
        showData.over?.Invoke();
        dispose();
    }

    /// <summary>
    /// 显示loading，超时时间(毫秒)
    /// </summary>
    /// <param name="waitTime"></param>
    /// <returns></returns>
    public static int show(int waitTime)
    {
        return show( SystemLoading.KEYS.none ,new SystemLoadingData()
        {
            waitTime = waitTime,
        });
    }
}