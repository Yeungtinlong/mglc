/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;

public partial class SystemMessageData : IShowData
{
    /// <summary>
    /// 标题
    /// </summary>
    public string title;

    /// <summary>
    /// 显示内容
    /// </summary>
    public string content;

    /// <summary>
    /// 确认回调
    /// </summary>
    public Action confirmFunc;

    /// <summary>
    /// 取消回调
    /// </summary>
    public Action cancelFunc;

    /// <summary>
    /// 确认按钮文本
    /// </summary>
    public string confirmStr;

    /// <summary>
    /// 取消按钮文本
    /// </summary>
    public string cancelStr;

    /// <summary>
    /// 返回操作是否关闭界面
    /// </summary>
    public bool isBackDispose = true;

    /// <summary>
    /// 参数
    /// </summary>
    public string[] paramArr;
}

public partial class SystemMessageLogic : BaseLogic
{
    public override void onShow()
    {
        config.isHaveMask = true;
        config.isBackDispose = showData.isBackDispose;
        config.isNotFullScreen = true;
        config.isCenter = true;
        
        if (!string.IsNullOrEmpty(showData.title))
        {
            model.titleLb.text = showData.title;
        }

        if (!string.IsNullOrEmpty(showData.content))
        {
            model.contentLb.text = showData.content;
            model.contentLb.setTextParams(showData.paramArr);
        }

        if (!string.IsNullOrEmpty(showData.confirmStr))
        {
            model.confirmBtn.text = showData.confirmStr;
        }

        if (!string.IsNullOrEmpty(showData.cancelStr))
        {
            model.cancelBtn.text = showData.cancelStr;
        }
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        model.onClickLink.Set(((data) => { Application.OpenURL(data.data as string); }));
        if (showData.confirmFunc != null && showData.cancelFunc != null)
        {
            model.button.selectedPage = "double";
            model.cancelBtn.onClick.Set((() =>
            {
                dispose();
                if (showData.cancelFunc != null)
                {
                    showData.cancelFunc();
                }
            }));
        }
        else
        {
            model.button.selectedPage = "single";
        }

        model.confirmBtn.onClick.Set((() =>
        {
            dispose();
            if (showData.confirmFunc != null)
            {
                showData.confirmFunc();
            }
        }));
    }

    public override bool onBack()
    {
        if (!base.onBack())
        {
            if (showData.cancelFunc != null)
            {
                showData.cancelFunc();
            }
            else if (showData.confirmFunc != null)
            {
                showData.confirmFunc();
            }
        }
        return false;
    }

    /// <summary>
    /// 显示弹窗
    /// </summary>
    /// <param name="title"> 标题文本 </param>
    /// <param name="content"> 内容文本 </param>
    /// <param name="confirmStr"> 确认按钮文本 </param>
    /// <param name="cancelStr"> 去掉按钮文本 </param>
    /// <param name="confirmFunc"> 确认回调 </param>
    /// <param name="cancelFunc"> 取消回调 </param>
    public static int show(string content, string title = "", string confirmStr = "", string cancelStr = "",
        Action confirmFunc = null, Action cancelFunc = null, string[] paramArr = null,bool isBackDispose = true)
    {
        return show(new SystemMessageData()
        {
            title = title,
            content = content,
            confirmFunc = confirmFunc,
            cancelFunc = cancelFunc,
            confirmStr = confirmStr,
            cancelStr = cancelStr,
            paramArr = paramArr,
            isBackDispose = isBackDispose,
        });
    }
}