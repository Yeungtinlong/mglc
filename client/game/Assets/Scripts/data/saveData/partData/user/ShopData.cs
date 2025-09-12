using System.Collections.Generic;
using MemoryPack;
using ShineEngine;

/// <summary>
/// 商店
/// </summary>
[MemoryPackable,UnityEngine.Scripting.Preserve]
public partial class ShopData
{
    // 每日奖励是否领取
    public SafeInt dayReward = 0;

    // 商品数据
    public Dictionary<int, ShopItemData> shopItemDict = new();
}

/// <summary>
/// 商品数据
/// </summary>
[MemoryPackable,UnityEngine.Scripting.Preserve]
public partial class ShopItemData
{
    // id
    public SafeInt id;

    // 购买次数
    public SafeInt buyCount;
}
