using ShineEngine;
using FairyGUI;

public partial class BoardFeedbackData : IShowData
{
}
public partial class BoardFeedbackLogic : BaseLogic
{
    public SList<string> descList = new SList<string>();
    
    public override void onShow()
    {
        model.xjxcBtn.text = GLanguageConfig.getText("wentifankui1");
        model.sjdsBtn.text = GLanguageConfig.getText("wentifankui2");
        model.yxksBtn.text = GLanguageConfig.getText("wentifankui3");
        model.wfkggBtn.text = GLanguageConfig.getText("wentifankui4");
        model.feedbackLb.text = GLanguageConfig.getText("wentifankui5") + ":";
        model.descLb.promptText = GLanguageConfig.getText("wentifankui6");
        
        initInput(model.descLb);
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        
        // 关闭
        model.closeBtn.onClick.Set(dispose);
        
        // 虚假宣传
        model.xjxcBtn.onClick.Set(() =>
        {
            var str = "虚假宣传";
            if (model.xjxcBtn.selected)
            {
                descList.Add(str);
            }
            else
            {
                descList.Remove(str);
            }
        });
        
        // 存档丢失
        model.sjdsBtn.onClick.Set(() =>
        {
            var str = "数据丢失";
            if (model.sjdsBtn.selected)
            {
                descList.Add(str);
            }
            else
            {
                descList.Remove(str);
            }
        });
        
        // 游戏卡死
        model.yxksBtn.onClick.Set(() =>
        {
            var str = "游戏卡死";
            if (model.yxksBtn.selected)
            {
                descList.Add(str);
            }
            else
            {
                descList.Remove(str);
            }
        });
        
        // 无法观看广告
        model.wfkggBtn.onClick.Set(() =>
        {
            var str = "无法观看广告";
            if (model.wfkggBtn.selected)
            {
                descList.Add(str);
            }
            else
            {
                descList.Remove(str);
            }
        });
        
        model.submitBtn.onClick.Set(onSubmit);
    }

    public void onSubmit()
    {
        var otherTxt = model.descLb.text;
        if (!string.IsNullOrEmpty(otherTxt))
        {
            if (otherTxt.Length >= 200)
            {
                TopTextInfoLogic.show("内容长度不合法, 不能超过200个字");
                return;
            }
                
            CLHttpServerRequest.requestFilterContent(otherTxt, resultData =>
            {
                if (IsDisposed()){
                    return;
                }
        
                if (resultData.status == 1)
                {
                    TopTextInfoLogic.show("输入内容不合法，请重新输入");
                }
                else
                {
                    TopTextInfoLogic.show("感谢你的反馈");
                }
                
                dispose();
            });
        }
        else
        {
            TopTextInfoLogic.show("感谢你的反馈");
            dispose();
        }
    }

    /// <summary>
    /// 初始化输入框
    /// </summary>
    /// <param name="inputTxt"></param>
    public void initInput(GTextInput inputTxt) {
        inputTxt.alpha = 0.3F;
        inputTxt.onFocusIn.Set(() =>
        {
            inputTxt.alpha = 1F;
        });
        inputTxt.onFocusOut.Set(() =>
        {
            if (string.IsNullOrEmpty(inputTxt.text))
            {
                inputTxt.alpha = 0.3F;
            }
            else
            {
                inputTxt.alpha = 1F;
            }
        });
    }
}