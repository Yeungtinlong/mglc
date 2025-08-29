using ShineEngine;

/// <summary>
/// 战斗状态
/// </summary>
public class BattleEndStateObj : BaseBattleStateObj
{
    public BattleEndStateObj(BaseBattleModelObj obj) : base(obj)
    {
        
    }

    public override void doEnter()
    {
        base.doEnter();
        if (targetObject.dyData().exit)
        {
            targetObject.dyData().endBattleTime = targetObject.dyData().defaultEndBattleTime - 1;
        }
        else
        {
            targetObject.dyData().endBattleTime = 0;
        }
        
    }

    public override void doUpdate(int dt)
    {
        
    }

    public override void doExit()
    {
        base.doExit();
        if (!targetObject.dyData().exit)
        {
            //播放进度加1
            targetObject.dyData().playIndex++;
            if (targetObject.dyData().playIndex < targetObject.dyData().roundNum && targetObject.dyData().playResult)
            {
                //统计 - 通过波次
                var waveId = targetObject.saveData().placeId * 100 + targetObject.saveData().progress + 1;
                BILevelData.create(targetObject.saveData().placeId, waveId,1).sendAndDispose();
                
                targetObject.saveData().progress = targetObject.dyData().playIndex;
                targetObject.dyData().resetPlayMode();
                BattlePlayerHandleUtils.updateBattleTimeScaleHandle?.Invoke(targetObject.dyData().serialID, BattlePlayerEventData.zero());
                var evt = EventBattleProgressUpdateData.create(targetObject.saveData().serialID);
                if (targetObject.dyData().rewardList != null)
                {
                    var rewardData = targetObject.dyData().rewardList[targetObject.dyData().playIndex - 1];
                    evt.addGoldNum = (int)rewardData.count;
                }
                evt.dispatch();
            }
            else if (targetObject.dyData().playResult)
            {
                //统计 - 通过关卡
                var waveId = targetObject.saveData().placeId * 100 + targetObject.saveData().progress + 1;
                BILevelData.create(targetObject.saveData().placeId, waveId,1).sendAndDispose();
                
                targetObject.saveData().progress = targetObject.dyData().playIndex;
                var evt = EventBattleProgressUpdateData.create(targetObject.saveData().serialID);
                if (targetObject.dyData().rewardList != null)
                {
                    var rewardData = targetObject.dyData().rewardList[targetObject.dyData().playIndex - 1];
                    evt.addGoldNum = (int)rewardData.count;
                }
                evt.dispatch();
            }
            else
            {
                //统计 - 失败
                var waveId = targetObject.saveData().placeId * 100 + targetObject.saveData().progress + 1;
                BILevelData.create(targetObject.saveData().placeId, waveId,2).sendAndDispose();
            }
        }
        else
        {
            //统计 - 主动退出
            var waveId = targetObject.saveData().placeId * 100 + targetObject.saveData().progress + 1;
            BILevelData.create(targetObject.saveData().placeId, waveId,3).sendAndDispose();
        }
        
        targetObject.dyData().endBattleTime = targetObject.dyData().defaultEndBattleTime;
    }
}