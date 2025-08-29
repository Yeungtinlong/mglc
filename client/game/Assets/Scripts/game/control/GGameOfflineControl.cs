using System;
using System.Collections.Generic;
using System.Reflection;
using ShineEngine;
using UnityEngine;

/// <summary>
/// 离线游戏控制
/// </summary>
public class GGameOfflineControl : GameOfflineControl
{
    public override void initSaveHandle()
    {
#if !UNITY_EDITOR && (SHINE_SDK_DNSDK || SHINE_SDK_WECHATMINI)
        //TODO: 微信端处理
        localSaveHandle = new WxFileLocalSaveHandle();
#endif
    }
}