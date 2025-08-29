#if DY_MINI_GAME && !UNITY_EDITOR
using FairyGUI;
using ShineEngine;
using StarkSDKSpace;

/// <summary>
/// 
/// </summary>
public class DyKeyboard : IKeyboard
{
    public bool _done = true;

    private string _text = "";
    public bool done => _done;

    public bool supportsCaret
    { 
        get { return false; }
    }

    public DyKeyboard()
    {
        StarkSDK.API.GetStarkKeyboard().onKeyboardConfirmEvent += (string value) =>
        {
            Ctrl.log("[输入法] OnKeyboardConfirm : " + value);
            _text = value;
            Close();
        };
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
        Ctrl.log("[输入法] ShowKeyboard : " + text);
        StarkSDK.API.GetStarkKeyboard().ShowKeyboard(new StarkKeyboard.ShowKeyboardOptions()
        {
            maxLength = 1024,
            multiple = true,
            defaultValue = text,
            confirmType =  "done",
            confirmHold = true
        });
        _done = false;
    }

    public void Close()
    {
        if (!_done)
        {
            Ctrl.log("[输入法] HideKeyboard");
            StarkSDK.API.GetStarkKeyboard().HideKeyboard();
            _done = true;
        }
    }
}

#endif