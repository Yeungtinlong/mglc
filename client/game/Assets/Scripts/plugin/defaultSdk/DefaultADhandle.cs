using System;
using UnityEngine.Scripting;

[Preserve]
public class DefaultADhandle : IAdHandle
{
    public void init(Action<ResultData> over)
    {
        over(new ResultData());
    }

    public void onShow(int adPoint, Action showActon, Action<ResultData> overFunc)
    {
        showActon();
        overFunc(new ResultData());
    }

    public void onSoundUpdate()
    {
        
    }

    public void dispose()
    {
        
    }
}