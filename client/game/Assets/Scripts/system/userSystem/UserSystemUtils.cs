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
}