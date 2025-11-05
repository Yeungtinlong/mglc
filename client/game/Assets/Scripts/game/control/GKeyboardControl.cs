using ShineEngine;
using UnityEngine;
using Time = BestHTTP.SecureProtocol.Org.BouncyCastle.Asn1.X509.Time;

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
                // 显示三选一
                DYBattleData.shareData().cardData.isReSelect = false;
                DYBattleData.shareData().cardData.isHighRefresh = false;
                BattleManager.instance.battleHandle.stateHelper.alterState(EnumSysBattleState.move);
                BattleManager.instance.battleHandle.stateHelper.alterState(EnumSysBattleState.selectCard);

                // DYBattleData.shareData().rewardList = AdventureSystemUtils.getLevelPauseReward(AdventureSystemUtils.curLevelId);
                // BoardBattleFailLogic.show();
                break;
            }
            case KeyCode.Q:
            {
                BattleUnitUtils.turretCardUse(1006);
                break;
            }
            case KeyCode.Y:
            {
                BattleUnitUtils.turretCardUse(2006);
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