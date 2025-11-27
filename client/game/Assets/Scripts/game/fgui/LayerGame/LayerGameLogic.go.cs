
using System;

public partial class LayerGameLogic : BaseLogic
{
    /// <summary>
    /// 跳转功能是否开启
    /// </summary>
    /// <param name="id"></param>
    /// <returns></returns>
    public static bool isUnlockGoto(int id)
    {
        return true;
    }
    
    /// <summary>
    /// 跳转
    /// </summary>
    /// <param name="id"></param>
    public static void gotoPanel(int id, Action<bool> overCb = null)
    {
        if (id == WayGoType.none)
        {
            TopTextInfoLogic.show("暂未开启");
            overCb?.Invoke( false);
            return;
        }
        
        if (!isUnlockGoto(id))
        {
            TopTextInfoLogic.show("对应玩法未解锁");
            overCb?.Invoke( false);
            return;
        }
        
        switch (id)
        {
            case WayGoType.navShop:// 商店
                UINavigationLogic.logic.changeNav(EnumNavType.shop, () => { });
                break;
            case WayGoType.navBattle:// 战斗
                UINavigationLogic.logic.changeNav(EnumNavType.battle, () => { });
                break;
        }
        
        overCb?.Invoke( true);
    }
}