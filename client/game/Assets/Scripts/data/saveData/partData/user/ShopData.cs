using System.Collections.Generic;
using MemoryPack;
using ShineEngine;

/// <summary>
/// 工会商店
/// </summary>
[MemoryPackable,UnityEngine.Scripting.Preserve]
public partial class ShopData
{

    /// <summary>
    /// 已刷新次数
    /// </summary>
    public int refreshedCount;

    /// <summary>
    /// 下一日零点时间戳
    /// </summary>
    public long nextDailyTime;

    /// <summary>
    /// 过期时间
    /// </summary>
    public long expireTime;
    
    /// <summary>
    /// 当前商品列表
    /// </summary>
    public List<ShopProductData> productDataList = new List<ShopProductData>();

}

/// <summary>
/// 商品数据
/// </summary>
[MemoryPackable,UnityEngine.Scripting.Preserve]
public partial class ShopProductData
{
    /// <summary>
    /// 唯一id
    /// </summary>
    public int serialId;
    
    /// <summary>
    /// 商店表id
    /// </summary>
    public SafeInt configId;

    /// <summary>
    /// 数量
    /// </summary>
    public SafeInt count;

    /// <summary>
    /// 总价
    /// </summary>
    public SafeInt totalPrice;

    /// <summary>
    /// 购买状态
    /// </summary>
    public bool purchased;

    /// <summary>
    /// 宝石id
    /// </summary>
    public SafeInt stoneId;
    
    /// <summary>
    /// 库存
    /// </summary>
    public SafeInt inventory;
    
}
