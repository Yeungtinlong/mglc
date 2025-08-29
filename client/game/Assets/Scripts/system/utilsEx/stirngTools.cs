using System;
using ShineEngine;

public class stringTools
{
    /// <summary>
    ///  将秒转换为 00:00:00 
    /// </summary>
    /// <param name="duration"></param>
    /// <returns></returns>
    public static string setSecondToHourString(long duration)
    {
        TimeSpan timeSpan = new TimeSpan(0, 0, Convert.ToInt32(duration));
        string hours = string.Format("{0:00}", (int) timeSpan.TotalHours);
        string minutes = string.Format("{0:00}", (int) timeSpan.Minutes);
        string seconds = string.Format("{0:00}", (int) timeSpan.Seconds);
        return hours + ":" + minutes + ":" + seconds;
    }

    /// <summary>
    /// 将秒转换为 0时|0分|0秒
    /// </summary>
    /// <param name="duration"></param>
    /// <returns></returns>
    public static string setSecondToDispatchTime(long duration)
    {
        TimeSpan timeSpan = new TimeSpan(0, 0, Convert.ToInt32(duration));
        string time = "";
        if (timeSpan.TotalHours >= 1)
        {
            time = string.Format("{0:00}", (int) Math.Ceiling((float) timeSpan.TotalHours)) + "时";
        }
        else if (timeSpan.TotalMinutes >= 1)
        {
            time = string.Format("{0:00}", (int) Math.Ceiling((float) timeSpan.TotalMinutes)) + "分";
        }
        else if (timeSpan.TotalSeconds > 0)
        {
            time = string.Format("{0:00}", (int) timeSpan.TotalSeconds) + "秒";
        }

        return time;
    }

    /// <summary>
    /// 将秒转换为 0天0时0分
    /// </summary>
    /// <param name="duration"></param>
    /// <returns></returns>
    public static string setSecondToShopTime(long duration)
    {
        TimeSpan timeSpan = new TimeSpan(0, 0, Convert.ToInt32(duration));
        string hours = timeSpan.Hours + "时";
        string minutes = timeSpan.Minutes + "分";

        return hours + minutes;
    }

    public static string setSecondToShopTimeEx(long duration)
    {
        TimeSpan timeSpan = new TimeSpan(0, 0, Convert.ToInt32(duration));
        string days = timeSpan.Days + "天";
        string hours = timeSpan.Hours + "时";
        string minutes = timeSpan.Minutes + "分";

        return days + hours + minutes;
    }

    /// <summary>
    /// 时间格式化
    /// </summary>
    /// <param name="duration"></param>
    /// <returns></returns>
    public static string timeFormat1(long duration)
    {
        TimeSpan timeSpan = new TimeSpan(0, 0, Convert.ToInt32(duration));
        string days = timeSpan.Days + "天";
        string hours = timeSpan.Hours + "时";
        string minutes = timeSpan.Minutes + "分";
        string seconds = timeSpan.Seconds + "秒";
        return timeSpan.Days > 0 ? days + hours + minutes : hours + minutes + seconds;
    }
    
    /// <summary>
    /// 时间格式化
    /// </summary>
    /// <param name="duration"></param>
    /// <returns></returns>
    public static string timeFormat2(long duration)
    {
        TimeSpan timeSpan = new TimeSpan(0, 0, Convert.ToInt32(duration));
        string days = timeSpan.Days > 0 ? timeSpan.Days + "天" : "";
        string hours = timeSpan.Hours > 0 ? timeSpan.Hours + "时" : "";
        string minutes = timeSpan.Minutes + "分";
        string seconds = timeSpan.Seconds + "秒";
        return days + hours + minutes + seconds;
    }

    /// <summary>
    /// 时间格式化
    /// </summary>
    /// <param name="duration"></param>
    /// <returns></returns>
    public static string timeFormat3(long duration)
    {
        TimeSpan timeSpan = new TimeSpan(0, 0, Convert.ToInt32(duration));
        string days = timeSpan.Days > 0 ? timeSpan.Days + "天" : "";
        string hours = (timeSpan.Days > 0 || timeSpan.Hours > 0) ? timeSpan.Hours + "时" : "";
        string minutes = timeSpan.Minutes + "分";
        return days + hours + minutes;
    }

    /// <summary>
    /// 时间格式化
    /// </summary>
    /// <param name="duration"></param>
    /// <returns></returns>
    public static string timeFormat4(long duration)
    {
        TimeSpan timeSpan = new TimeSpan(0, 0, Convert.ToInt32(duration));
        string minutes = timeSpan.Minutes + "分";
        string seconds = timeSpan.Seconds + "秒";
        return minutes + seconds;
    }


    /// <summary>
    ///  将秒转换为 00:00 
    /// </summary>
    /// <param name="duration"></param>
    /// <returns></returns>
    public static string setSecondToMinuteString(long duration)
    {
        TimeSpan timeSpan = new TimeSpan(0, 0, Convert.ToInt32(duration));
        string minutes = string.Format("{0:00}", (int) timeSpan.Minutes);
        string seconds = string.Format("{0:00}", (int) timeSpan.Seconds);
        return minutes + ":" + seconds;
    }

    /// <summary>
    ///  将秒转换为 00:00:00 
    /// </summary>
    /// <param name="duration"></param>
    /// <returns></returns>
    public static string timeFormat5(long duration)
    {
        TimeSpan timeSpan = new TimeSpan(0, 0, Convert.ToInt32(duration));
        string hours = string.Format("{0:00}", (int) timeSpan.Hours);
        string minutes = string.Format("{0:00}", (int) timeSpan.Minutes);
        string seconds = string.Format("{0:00}", (int) timeSpan.Seconds);
        return (timeSpan.Hours > 0 ? hours + ":" : "") + minutes + ":" + seconds;
    }

    /// <summary>
    /// 将秒转换为 00时00分00秒
    /// </summary>
    /// <param name="duration"></param>
    /// <returns></returns>
    public static string setSecondToOfflineTime(long duration)
    {
        TimeSpan timeSpan = new TimeSpan(0, 0, Convert.ToInt32(duration));
        string hours = string.Format("{0:00}", (int) timeSpan.TotalHours) + "时";
        string minutes = string.Format("{0:00}", (int) timeSpan.Minutes) + "分";
        string seconds = string.Format("{0:00}", (int) timeSpan.Seconds) + "秒";
        return hours + minutes + seconds;
    }

    /// <summary>
    /// 将秒转换为 00时00分
    /// </summary>
    /// <param name="duration"></param>
    /// <returns></returns>
    public static string setSecondToLimitedTimeDealRefreshTime(long duration)
    {
        TimeSpan timeSpan = new TimeSpan(0, 0, Convert.ToInt32(duration));
        string hours = string.Format("{0:00}", (int) timeSpan.TotalHours) + "时";
        string minutes = string.Format("{0:00}", (int) timeSpan.Minutes) + "分";
        return hours + minutes;
    }

    /// <summary>
    /// 时间格式化
    /// </summary>
    /// <param name="duration"></param>
    /// <returns></returns>
    public static string timeFormat6(long duration)
    {
        TimeSpan timeSpan = new TimeSpan(0, 0, Convert.ToInt32(duration));
        string days = timeSpan.Days + "天";
        string hours = string.Format("{0:00}", (int) timeSpan.Hours) + ":";
        string minutes = string.Format("{0:00}", (int) timeSpan.Minutes) + ":";
        string seconds = string.Format("{0:00}", (int) timeSpan.Seconds);
        return timeSpan.Days > 0 ? days + hours + minutes + seconds : hours + minutes + seconds;
    }
    
    /// <summary>
    /// 将秒转为聊天时间（x时x分）
    /// </summary>
    /// <param name="duration"></param>
    /// <returns></returns>
    public static string setChatTime(long timestamp)
    {
        if (timestamp > Int32.MaxValue)
        {
            var dateTime = DateTimeOffset.FromUnixTimeMilliseconds(timestamp).LocalDateTime;
            var formattedTime = dateTime.ToString("HH:mm");
            return formattedTime;
        }
        else
        {
            var dateTime = DateTimeOffset.FromUnixTimeSeconds(timestamp).LocalDateTime;
            var formattedTime = dateTime.ToString("HH:mm");
            return formattedTime;
        }
        
    }

    /// <summary>
    /// 将秒转换为 00:00:00
    /// </summary>
    /// <param name="timestamp"></param>
    /// <returns></returns>
    public static string timeFormat7(long timestamp)
    {
        var dateTime = DateTimeOffset.FromUnixTimeMilliseconds(timestamp).LocalDateTime;
        var formattedTime = dateTime.ToString("HH:mm:ss");
        return formattedTime;
    }

    /// <summary>
    /// 将秒转换为 yyyy年MM月dd日
    /// </summary>
    /// <param name="timestamp"></param>
    /// <returns></returns>
    public static string timeFormat8(long timestamp)
    {
        var dateTime = DateTimeOffset.FromUnixTimeMilliseconds(timestamp * 1000).LocalDateTime;
        var formattedTime = dateTime.ToString("yyyy年MM月dd日");
        return formattedTime;
    }
    
    /// <summary>
    /// 将秒转换为 hh:mm:ss
    /// </summary>
    /// <param name="timestamp"></param>
    /// <returns></returns>
    public static string timeFormat9(long timestamp)
    {
        var dateTime = DateTimeOffset.FromUnixTimeMilliseconds(timestamp * 1000).LocalDateTime;
        var formattedTime = dateTime.ToString("HH:mm:ss");
        return formattedTime;
    }
    
    /// <summary>
    /// 秒转换为 x天｜x时｜x分｜x秒
    /// </summary>
    /// <param name="duration"></param>
    /// <returns></returns>
    public static string timeFormat10(long duration)
    {
        TimeSpan timeSpan = new TimeSpan(0, 0, Convert.ToInt32(duration));
        if (timeSpan.Days > 0)
        {
            return timeSpan.Days + "天";
        }

        if (timeSpan.Hours > 0)
        {
            return timeSpan.Hours + "时";
        }

        if (timeSpan.Minutes > 0)
        {
            return timeSpan.Minutes + "分";
        }
        
        return timeSpan.Seconds + "秒";
    }
}