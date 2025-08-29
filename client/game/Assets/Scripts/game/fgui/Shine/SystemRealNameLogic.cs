/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;

public partial class SystemRealNameData : IShowData
{
    public Action overFunc;
}

public partial class SystemRealNameLogic : BaseLogic
{
    /// <summary>
    /// 运行中状态
    /// </summary>
    private bool isRunning = false;

    public override void onShow()
    {
        SKeyboardControl.isOpen = false;
        config.isBackDispose = false;
        config.isHaveMask = true;
        config.isCenter = true;
        config.isNotFullScreen = true;
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        model.authBtn.onClick.Set(onAuth);
        model.exitBtn.onClick.Set((() => { GameC.main.exitGame(); }));

        model.onClickLink.Add((data) =>
        {
            string url = (string) data.data;
            Application.OpenURL(url);
        });
    }

    private void onAuth()
    {
        if (isRunning)
        {
            return;
        }

        string inputName = model.inputName.text.TrimEnd();
        string inputCard = model.inputValue.text.TrimEnd();
        if (inputName == "")
        {
            model.tips.logic.showTips("姓名不能为空");
            return;
        }

        if (inputName == "")
        {
            model.tips.logic.showTips("身份证号不能为空");
            return;
        }

        if (!GameC.realName.checkIDCard(inputCard))
        {
            model.tips.logic.showTips("身份证号输入错误");
            return;
        }

        if (!model.agree.selected)
        {
            model.tips.logic.showTips("请您先确认《用户协议》与《隐私协议》");
            return;
        }

        isRunning = true;

        GameC.realName.requestVerify(inputName, inputCard, (data =>
        {
            if (data.code == ResultData.OK)
            {
                showData.overFunc();
                dispose();
            }
            else
            {
                SystemMessageLogic.show(data.message, "提示", "退出游戏", "", () =>
                {
#if UNITY_EDITOR
                    showData.overFunc();
                    dispose();
                    TopTextInfoLogic.show("开发环境直接进入");
#else
                    GameC.main.exit();
#endif
                });
            }

            isRunning = false;
        }));
    }

    public override void onDispose()
    {
        base.onDispose();
        SKeyboardControl.isOpen = true;
    }
}