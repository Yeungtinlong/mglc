using System;
using System.Collections.Generic;
using System.Linq;
using ShineEngine;
using SprotoType;

public static partial class UserSystemUtils
{
    /// <summary>
    /// 获取当前服务器时间
    /// </summary>
    /// <returns></returns>
    public static long getCurServerTimeMillis()
    {
        return TimeUtils.getLocalTimeSeconds() * 1000L;
    }

    /// <summary>
    /// 获取当前时间戳(基于本地时间, 但做了个校验)
    /// </summary>
    /// <returns></returns>
    public static long getCurTimeMs()
    {
        var curTime = DateControl.getCurrentTimeMillis();
        
        // 服务器时间
        var serverTime = getCurServerTimeMillis();
        
        // 客户端时间不正确(有一定时间容错)
        if (serverTime > curTime + TimeUtils.minuteTime * 10)
        {
            return 0;
        }
        
        return curTime;
    }
}