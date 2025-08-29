#if !UNITY_EDITOR && (SHINE_SDK_WECHATMINI || SHINE_SDK_DNSDK)
using FairyGUI;
using ShineEngine;
using WeChatWASM;

/// <summary>
/// 
/// </summary>
public class WeChatKeyboard : IKeyboard
{
    public bool _done = true;

    private string _text = "";
    public bool done => _done;

    public bool supportsCaret
    {
        get { return false; }
    }

    public WeChatKeyboard()
    {
        WX.OnKeyboardConfirm((result =>
        {
            Ctrl.log("[输入法] OnKeyboardConfirm : " + result.value);
            // Ctrl.log("[输入法] 验证敏感词 : " + result.value);
            // CLHttpServerRequest.requestFilterContent(result.value, resultData =>
            // {
            //     Ctrl.log("[输入法] 验证敏感词 是否包含 : " + resultData.status);
            //
            //     if (resultData.status == 1)
            //     {
            //         TopTextInfoLogic.show("输入内容不合法，请重新输入");
            //         _text = "";
            //     }
            //     else{
            //         _text = result.value;
            //     }
            //     Close();
            // });
            _text = result.value;
            Close();
        }));
    }

    public string GetInput()
    {
        return _text;
    }

    public void Open(string text, bool autocorrection, bool multiline, bool secure, bool alert, string textPlaceholder, int keyboardType, bool hideInput)
    {
        if (!_done)
        {
            Close();
        }
        _text = text;
        ShowKeyboardOption option = new ShowKeyboardOption();
        option.confirmType = "done";
        option.maxLength = 1024;
        option.multiple = multiline;
        option.defaultValue = text;
        option.confirmHold = true;
        WX.ShowKeyboard(option);
        _done = false;
        
    }

    public void Close()
    {
        if (!_done)
        {
            WX.HideKeyboard(new HideKeyboardOption());
            _done = true;
        }
    }
}

#endif