using System;
using UnityEngine.Scripting;

[Preserve]
public class DefaultPayHandle : AIAPSDK
{
    public override void initSDK()
    {
    }

    public override void buyProduct(string orderStr, Action<PayResultData> callBack)
    {
    }
}