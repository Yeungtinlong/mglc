using System;
using System.Collections.Generic;
using ShineEngine;
/// <summary>
/// 卡牌buff选择数据
/// </summary>
public class BattleSelectCarData
{
    public GBattleCardConfig cardConfig;

    /// <summary>
    /// 当前等级 (默认等级为0,被选一次等级+1)
    /// </summary>
    public int curLevel;
    
    /// <summary>
    /// 剩余次数 -1为无限
    /// </summary>
    public int count = -1;
}