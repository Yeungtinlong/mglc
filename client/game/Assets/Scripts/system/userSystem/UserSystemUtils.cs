using System;
using System.Collections.Generic;
using System.Linq;
using ShineEngine;
using SprotoType;

public static partial class UserSystemUtils
{
    public static long getIntVal(string name)
    {
        if (DYUserData.shareData().datakV == null) return 0;

        foreach (var item in DYUserData.shareData().datakV)
        {
            if (item.key == name)
            {
                return item.valInt[0];
                break;
            }
        }

        return 0;
    }

    /// <summary>
    /// 获取祈愿符id
    /// </summary>
    /// <returns></returns>
    public static int getPrayRuneId()
    {
        int count = GPlayer.data.user.prayRuneCount;
        var prayListCfg = GPrayListConfig.getG(++count);
        GPlayer.data.user.prayRuneCount++;
        if (prayListCfg != null)
        {
            return prayListCfg.prayId;
        }
        else
        {
            return randomPrayRune();
        }
    }

    public static int randomPrayRune()
    {
        List<DIntData> randomList = new List<DIntData>();
        for (var i = 0; i < GPrayConfigEx.allPrayList.Count; i++)
        {
            randomList.Add(DIntData.create(GPrayConfigEx.allPrayList[i].weight, GPrayConfigEx.allPrayList[i].id));
        }

        return CommonUtils.randomWeight(randomList);
    }
    
    /// <summary>
    /// 获取当前服务器时间
    /// </summary>
    /// <returns></returns>
    public static long getCurServerTimeMillis()
    {
        // return GPlayer.data.user.timeData.curServerTime;
        return TimeUtils.getLocalTimeSeconds() * 1000L;
    }
}