using System.Collections.Generic;
using ShineEngine;

/// <summary>
/// 战斗数据
/// </summary>
public class MultipleRoleBattleData : BattleData
{
    /// <summary>
    /// 选择英雄id组
    /// </summary>
    public List<int> heroList;

    /// <summary>
    /// 敌方组
    /// </summary>
    public List<int> monsterList;
    
    /// <summary>
    /// 获取当前选择英雄数量
    /// </summary>
    /// <returns></returns>
    public int getSelectRoleCount()
    {
        int len = heroList.Count;
        int count = 0;
        for (int i = 0; i < len; i++)
        {
            if (heroList[i] != 0)
            {
                count++;
            }
        }

        return count;
    }
}