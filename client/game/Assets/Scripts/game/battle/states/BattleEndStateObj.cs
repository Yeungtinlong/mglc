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

        var battleData = DYBattleData.shareData();

        // 胜利
        if (battleData.battleResult == 1)
        {
            battleData.rewardList = AdventureSystemUtils.getLevelWinReward(DYBattleData.shareData().level);
            battleData.starCount = AdventureSystemUtils.getLevelBattleStarCount();
            UserSystemUtils.updateAchievementPro(AchievementType.level);
        }
        else if (battleData.battleResult == 2) // 失败
        {
            battleData.rewardList = AdventureSystemUtils.getLevelPauseReward(DYBattleData.shareData().level);
        }
        
        UserSystemUtils.updateAchievementPro(AchievementType.monster, DYBattleData.shareData().killMonsterNum);
    }

    public override void doUpdate(int dt)
    {
        
    }

    public override void doExit()
    {
        base.doExit();
    }
}