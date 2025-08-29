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
            case KeyCode.Q:
            {
                EventPrayEndData.create(UserSystemUtils.getPrayRuneId()).dispatch();
                break;
            }
            case KeyCode.Y:
            {
                EventBattleStartData.create().dispatch();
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
                if (GPlayer.data?.adventure == null)
                {
                    return;
                }

                if (!GPlayer.data.adventure.isSpeed && GPlayer.data.adventure.speedUpRate > 0)
                {
                    GPlayer.data.adventure.isSpeed = true;
                }
                else
                {
                    GPlayer.data.adventure.speedUpRate += 1;
                    GPlayer.data.adventure.isSpeed = GPlayer.data.adventure.speedUpRate != 0;
                }

                TopTextInfoLogic.show("调试：加速：" + GPlayer.data.adventure.speedUpRate + "倍");
                break;
            }
            case KeyCode.C:
            {
                GPlayer.data.adventure.speedUpRate -= 1;
                if (GPlayer.data.adventure.speedUpRate <= 0)
                {
                    GPlayer.data.adventure.speedUpRate = 0;
                }

                GPlayer.data.adventure.isSpeed = GPlayer.data.adventure.speedUpRate != 0;
                TopTextInfoLogic.show("调试：加速：" + GPlayer.data.adventure.speedUpRate + "倍");
                break;
            }
            case KeyCode.W:
            {
                BoardBattleWinLogic.show(new BoardBattleWinData() { battleSerialId = ConstantUtils.normalBattleSerialId,heroList = AdventureSystemUtils.getHeroIdListNotEmpty()});
                break;
            }
            case KeyCode.F:
            {
                // BoardBattleFailLogic.show(new BoardBattleFailData() { battleSerialId = ConstantUtils.normalBattleSerialId,heroList = AdventureSystemUtils.getHeroIdListNotEmpty()});
                // List<RewardData> rewardDataList = new();
                // for (int i = 0; i < 60; i++)
                // {
                //     rewardDataList.Add(new RewardData()
                //     {
                //         rewardType = EnumRewardType.res,
                //         rewardResId = 101,
                //         rewardNum = 50,
                //     });
                // }
                // BoardCommonRewardLogic.show(new BoardCommonRewardData()
                // {
                //     rewardDataList = rewardDataList,
                // });
                
                // 
                if (GPlayer.data.user.idleData.lastReceiveRewardTime <= 0)
                {
                    GPlayer.data.user.idleData.lastReceiveRewardTime = UserSystemUtils.getCurServerTimeMillis();
                }

                if (GPlayer.data.user.idleData.lastRewardTime <= 0)
                {
                    GPlayer.data.user.idleData.lastRewardTime = UserSystemUtils.getCurServerTimeMillis();
                }
                
                GPlayer.data.user.idleData.lastReceiveRewardTime -= 30 * TimeUtils.minuteTime;
                GPlayer.data.user.idleData.lastRewardTime -= 30 * TimeUtils.minuteTime;
                
                break;
            }
            case KeyCode.P:
            {
                BoardGetSelectCardLogic.show();
                break;
            }
        }
#endif
    }
}