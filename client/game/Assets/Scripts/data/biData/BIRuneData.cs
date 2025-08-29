using System;
using ShineEngine;

using System.Collections.Generic;
public partial class BIRuneData : BIDictDynamicData
{
    public string levelStr;
    
    public override void onSetParams(Dictionary<string, object> paramDict)
    {
        base.onSetParams(paramDict);
        paramDict.Add("runeLevel", levelStr);
    }
}