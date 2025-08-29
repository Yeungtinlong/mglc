/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class TopTextInfoData : IShowData
{
    public string info;
    public string[] paramsArr;
    // 销毁后的操作
    public Action overCb;
}
public partial class TopTextInfoLogic : BaseLogic
{
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        config.isCenter = true;
        config.isNotFullScreen = true;
    }

    public override void onLoadStart()
    {
        dispose();
    }

    public override void onShow()
    {
        model.infoLb.text = showData.info;
        if (showData.paramsArr != null)
        {
            model.infoLb.setTextParams(showData.paramsArr);
        }
        model.show.Play(() =>
        {
            base.dispose();
        });
    }

    public static int show(string info)
    {
        return show(new TopTextInfoData()
        {
            info = info
        });
    }
    
    public static int show(string info, Action overCb = null)
    {
        return show(new TopTextInfoData()
        {
            info = info,
            overCb = overCb
        });
    }

    public override void onDispose()
    {
        base.onDispose();
        
        showData.overCb?.Invoke();
    }
}