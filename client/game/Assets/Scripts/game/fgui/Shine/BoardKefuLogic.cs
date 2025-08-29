/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using System.IO;
using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class BoardKefuData : IShowData
{
    public Action disposeAction;
}
public partial class BoardKefuLogic : BaseLogic
{
    public override void onShow()
    {
        // Ctrl.log("[BoardKefu] model 显示 ...");
    }
    
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        model.closeBtn.onClick.Add(dispose);
    }

    public override void onRefreshData()
    {
        base.onRefreshData();
        model.infoLoader.url = Path.Combine(LocalSetting.config.cdnURL, LocalSetting.config.serverAppId, "other/serviceBg.png");
    }

    public override void doDispose()
    {
        base.doDispose();
        showData.disposeAction?.Invoke();
    }
}