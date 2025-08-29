using System;
using UnityEngine.Scripting;
using Wb;
using WeChatWASM;

[Preserve]
public class DNADhandle : IAdHandle
{
    public void init(Action<ResultData> over)
    {
        over(new ResultData());
    }

    public void onShow(int adPoint, Action showActon, Action<ResultData> overFunc)
    {
        showActon();
        
                
#if UNITY_EDITOR
        overFunc(new ResultData());
        return;
#endif
        
        Wb.ADManager.Instance.OpenAd(adPoint.ToString(), (ret, info) =>
        {
            string msg = "";
            if (ret == ADResult.NotReady)
            {
                msg = "广告未就绪";
            }
            else if (ret == ADResult.Failed)
            {
                msg = "广告失败";
            }
            
            overFunc(new ResultData()
            {
                code = (int)ret,
                message = msg,
            });
        });
 
    }

    public void onSoundUpdate()
    {
        
    }

    public void dispose()
    {
        
    }
}