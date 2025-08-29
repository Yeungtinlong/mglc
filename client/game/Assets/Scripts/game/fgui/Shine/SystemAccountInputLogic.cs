/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
#if !UNITY_EDITOR && (SHINE_SDK_WECHATMINI || SHINE_SDK_DNSDK)
using WeChatWASM;
#endif

public partial class SystemAccountInputData : IShowData
{
    public Action<string, string> overFunc;
}

public partial class SystemAccountInputLogic : BaseLogic
{
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        model.loginBtn.onClick.Set(loginBtn);
        model.exitBtn.onClick.Set((() => { GameC.main.exitGame(); }));
    }

    public override void onRefreshData()
    {
        base.onRefreshData();

#if !UNITY_EDITOR && (SHINE_SDK_WECHATMINI || SHINE_SDK_DNSDK)
        var loginName = WX.StorageGetStringSync("loginName","");
#else
        var loginName = MainC.save.getString("loginName");
#endif
        if (!string.IsNullOrEmpty(loginName))
        {
            model.inputName.text = loginName;

#if !UNITY_EDITOR && (SHINE_SDK_WECHATMINI || SHINE_SDK_DNSDK)
            var pwd = WX.StorageGetStringSync("loginPwd","");
#else
            var pwd = MainC.save.getString("loginPwd");
#endif
            model.inputValue.text = pwd;

            // model.inputName.text = "test-110";
            // model.inputValue.text = "test-110";

            // TimeDriver.instance.setTimeOut(loginBtn, 500);
        }
    }

    public override void onShow()
    {
        config.isCenter = true;
        config.isNotFullScreen = true;
    }

    private void loginBtn()
    {
        string inputName = model.inputName.text.TrimEnd();
        string inputCard = model.inputValue.text.TrimEnd();
        if (inputName == "")
        {
            model.tips.logic.showTips("账号不能为空");
            return;
        }

        if (inputCard == "")
        {
            model.tips.logic.showTips("密码不能为空");
            return;
        }

#if !UNITY_EDITOR && (SHINE_SDK_WECHATMINI || SHINE_SDK_DNSDK)
        var loginName = WX.StorageGetStringSync("loginName","");
#else
        var loginName = MainC.save.getString("loginName");
#endif
        if (string.IsNullOrEmpty(loginName) || !string.Equals(loginName, inputName))
        {
#if !UNITY_EDITOR && (SHINE_SDK_WECHATMINI || SHINE_SDK_DNSDK)
            WX.StorageSetStringSync("loginName", inputName);
            WX.StorageSetStringSync("loginPwd", inputCard);
#else
            MainC.save.setString("loginName", inputName);
            MainC.save.setString("loginPwd", inputCard);
#endif
        }

        showData.overFunc(inputName, inputCard);

        dispose();
    }

    public override void onCreate()
    {
        // Ctrl.log("[SystemAccountInput] logic 构建完成 ...");
    }

    public override void onLoadStart()
    {
        // Ctrl.log("[SystemAccountInput] 开始加载 model ...");
    }

    public override void onLoadEnd()
    {
        // Ctrl.log("[SystemAccountInput] model 加载完成 ...");
    }

    public override void onParseFromParent()
    {
//        Ctrl.log("[SystemAccountInput] model 从编辑器获取参数设置当前节点完成（包括自定义数据） ...");
    }

    public override void onEnterStart()
    {
        // Ctrl.log("[SystemAccountInput] model 开始入场动作 ...");
    }

    public override void onEnterEnd()
    {
        // Ctrl.log("[SystemAccountInput] model 完成入场动作 ...");
    }

    public override void onExitStart()
    {
        // Ctrl.log("[SystemAccountInput] model 开始离场动作 ...");
    }

    public override void onExitEnd()
    {
        // Ctrl.log("[SystemAccountInput] model 完成离场动作 ...");
    }

    public override void onDispose()
    {
//        Ctrl.log("[SystemAccountInput] model 销毁完成 ...");
    }
}