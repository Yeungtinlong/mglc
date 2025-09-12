using System.Collections.Generic;
using ShineEngine;
using SprotoType;
using UnityEngine;
using UnityEngine.Networking;

public class SeedPackage
{
    public uint seed1;
    public uint seed2;
}

public class GKeyboardControl : KeyboardControl
{
    public static bool isUseKeyboard = true;

    public static float testPro = 0.1F;
    
    protected override void onKey(KeyCode code, bool isDown)
    {
        base.onKey(code, isDown);

        if (!isUseKeyboard)
        {
            return;
        }

        if (!isDown)
            return;
#if UNITY_EDITOR
        switch (code)
        {
            case KeyCode.F:
            {
                var shopEvt = EventShopBuyData.create();
                shopEvt.id = 1;
                shopEvt.dispatch();
                break;
            }
            case KeyCode.Q:
            {
                var itemData1 = UserSystemUtils.getShopItemData(1);
                var itemData2 = UserSystemUtils.getShopItemData(2);
                break;
            }
            case KeyCode.Y:
            {
                break;
            }
            case KeyCode.R:
            {
                var assetInfoStr = AssetControl.showLoadInfo();
                Ctrl.log("[资源详情：]: 点击日志查看（引用变化） \n" + assetInfoStr);
                break;
            }
            case KeyCode.D:
            {
                // 删除存档
                GameC.offline.cacheDeletePlayerFlag();
                break;
            }
            case KeyCode.V:
            {
                break;
            }
            case KeyCode.C:
            {
                break;
            }
            case KeyCode.W:
            {
                break;
            }
            case KeyCode.P:
            {
                break;
            }
        }
#endif
    }
}