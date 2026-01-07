using System;
using UnityEngine.Scripting;

[Preserve]
public class HtmlADhandle : IAdHandle
{
    bool isShowing = false;
    public void init(Action<ResultData> over)
    {
        over(new ResultData());
    }
    
    Action<ResultData> _overFunc;
    public void onShow(int adPoint, Action showActon, Action<ResultData> overFunc)
    {

#if UNITY_EDITOR
        overFunc(new ResultData());
        return;
#endif

        
    }

    public void onSoundUpdate()
    {
    }

    public void dispose()
    {
    }
}