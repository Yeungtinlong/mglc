using System;
using System.Collections.Generic;

/// <summary>
/// 处理buff
/// </summary>
public partial class BaseUnit
{
    // 单位身上的buff
    public List<UnitBuffObj> buffObjList = new List<UnitBuffObj>();

    // 需要移除的buff
    public List<UnitBuffObj> needRemoveBuffObjList = new List<UnitBuffObj>();
    
    /// <summary>
    /// update 更新
    /// </summary>
    /// <param name="delay"></param>
    public void buffUpdate(float delay)
    {
        needRemoveBuffObjList.Clear();
        foreach (var buff in buffObjList)
        {
            if (buff.permanent == 0)
            {
                buff.duration -= delay;
            }
            
            // tick buff
            if (buff.tickTime > 0)
            {
                buff.tickTimeLeft = Math.Max(0, buff.tickTimeLeft - delay);
                if (buff.tickTimeLeft <= 0 && buff.model.onTick != null)
                {
                    buff.model.onTick(buff);
                    buff.tickCount += 1;
                    buff.tickTimeLeft = buff.tickTime;
                }
            }

            //只要duration <= 0，不管是否是permanent都移除掉
            if (buff.duration <= 0 || buff.stackCount <= 0)
            {
                needRemoveBuffObjList.Add(buff);
            }
        }

        // 移除过期buff
        if (needRemoveBuffObjList.Count > 0)
        {
            for (int i = 0; i < needRemoveBuffObjList.Count; i++)
            {
                UnitBuffObj buffObj = needRemoveBuffObjList[i];
                buffObj.remove();
                buffObjList.Remove(buffObj);
            }
        }
    }
}