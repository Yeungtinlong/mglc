using ShineEngine;

/// <summary>
/// 商品
/// </summary>
public partial class UserSystem
{
    /// <summary>
    /// 购买商品
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    public void onShopBuy(EventShopBuyData evt)
    {
        UserSystemUtils.shopBuy(evt.id);
    }
}