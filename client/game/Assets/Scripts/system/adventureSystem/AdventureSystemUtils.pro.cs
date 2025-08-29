using System.Collections.Generic;
using ShineEngine;

public static partial class AdventureSystemUtils
{
    /// <summary>
    /// 转换成客户端使用的heroList结构
    /// </summary>
    /// <param name="eleList"></param>
    /// <returns></returns>
    public static SList<int> getHeroIdList(List<long> eleList,List<long> slotList)
    {
        SList<int> tmpList = new SList<int>();
        int len = slotList.Count;
        foreach (var slot in slotList)
        {
            if (slot > len)
            {
                len = (int)slot;
            }
        }
        for (int i = 0; i < len; i++)
        {
            tmpList.add(0);
        }
        len = slotList.Count;
        for (int i = 0; i < len; i++)
        {
            tmpList[(int)(slotList[i] - 1)] = (int)eleList[i];
        }
        
        return tmpList;
    }
    
}