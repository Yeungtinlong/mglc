using System;
using ShineEngine;

using System;
using System.Collections.Generic;
using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;


public class GetStringUtils
{
    /// <summary>
    /// 获取参与战区
    /// </summary>
    /// <returns></returns>
    public static string getServerStr(List<string> serversonList)
    {
        var serversonLongList = new List<long>();
        foreach (var serverson in serversonList)
        {
            serversonLongList.Add(Convert.ToInt64(serverson));
        }

        return getServerStr(serversonLongList);
    }

    /// <summary>
    /// 获取参与战区
    /// </summary>
    /// <returns></returns>
    public static string getServerStr(List<long> serversonList)
    {
        int i = 0;
        int len = serversonList.Count;

        List<KeyValuePair<long, long>> groupList = new List<KeyValuePair<long, long>>();
        long min = 0;
        long max = 0; // 1
        for (i = 0; i < len; i++)
        {
            long tmpVal = serversonList[i];
            if (min == 0)
            {
                min = tmpVal;
                max = tmpVal;
            }

            if (i < len - 1)
            {
                long nextVal = serversonList[i + 1];
                if (tmpVal + 1 == nextVal)
                {
                    max = nextVal;

                    if (i >= len)
                    {
                        groupList.Add(new KeyValuePair<long, long>(min, max));
                    }
                }
                else
                {
                    groupList.Add(new KeyValuePair<long, long>(min, max));
                    min = 0;
                }
            }
            else if (i == len - 1)
            {
                groupList.Add(new KeyValuePair<long, long>(min, max));
            }
        }

        string serverStr = "参与战区: ";
        for (int j = 0; j < groupList.Count; j++)
        {
            long tmpMin = groupList[j].Key;
            long tmpMax = groupList[j].Value;
            if (j < groupList.Count - 1)
            {
                if (tmpMin < tmpMax)
                {
                    serverStr += tmpMin + "~" + tmpMax + "服、";
                }
                else
                {
                    serverStr += tmpMin + "服、";
                }
            }
            else
            {
                if (tmpMin < tmpMax)
                {
                    serverStr += tmpMin + "~" + tmpMax + "服";
                }
                else
                {
                    serverStr += tmpMin + "服";
                }
            }
        }

        return serverStr;
    }
    
    /// <summary>
    /// 大数字转换为K（千）和M（百万）的表示形式
    /// </summary>
    /// <param name="number"></param>
    /// <returns></returns>
    public static string formatNumber(long number)
    {
        if (number >= 10000000000)
        {
            return string.Format("{0}B", number / 1000000000); // 超过百万的数字转为十亿表示形式
        }
        if (number >= 10000000)
        {
            return string.Format("{0}M", number / 1000000); // 超过百万的数字转为百万表示形式
        }
        else if (number >= 1000)
        {
            return string.Format("{0}K", number / 1000); // 超过千的数字转为千表示形式
        }
        else
        {
            return number.ToString(); // 小于千的数字保持原样
        }
    }
    
}