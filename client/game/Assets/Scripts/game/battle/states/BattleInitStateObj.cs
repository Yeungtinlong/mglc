using ShineEngine;

/// <summary>
/// 初始化状态
/// </summary>
public class BattleInitStateObj : BaseBattleStateObj
{
    public BattleInitStateObj(BaseBattleModelObj obj) : base(obj)
    {
    }

    public override void doEnter()
    {
        base.doEnter();

        UserSystemUtils.initNewHeroData();

        var level = AdventureSystemUtils.nextLevelId;
        foreach (var arr in GConstant.UnlockTurret)
        {
            if (arr[0] <= level)
            {
                DYBattleData.shareData().unlockTurretMap[arr[1]] = true;
            }
        }
        
        DYBattleData dyBattleData = targetObject.dyData();
        dyBattleData.isUIBattleStart = true;
        dyBattleData.battleTime = 0;
        dyBattleData.isSpeed = false;
        dyBattleData.soulBallNum = GConstant.InitialSoul;
        dyBattleData.isMonsterWaveOver = false;
        dyBattleData.rageVal = 0;
        dyBattleData.monsterNum = 0;
        dyBattleData.maxMonsterNum = AdventureSystemUtils.getMaxMonsterNum();
        dyBattleData.warnMonsterNum = (int)(dyBattleData.maxMonsterNum * GConstant.Threshold / 100F);
        dyBattleData.killMonsterNum = 0;
        dyBattleData.totalMonsterNum = AdventureSystemUtils.getLevelTotalMonsterNum(AdventureSystemUtils.curLevelId);
        dyBattleData.newMonsterId = 0;
        dyBattleData.cardData = new BattleCardData();
        dyBattleData.level = AdventureSystemUtils.curLevelId;
        dyBattleData.battleResult = 0;
        dyBattleData.level = AdventureSystemUtils.curLevelId;
        dyBattleData.reliveCount = 0;
        dyBattleData.reliveTime = 0;
        dyBattleData.expData = new BattleExpData();
        dyBattleData.expData.maxLevel = GLevelConfig.getG(dyBattleData.level).levelupmax;
        var platformList = GLevelPlatformConfigEx.levelPlatformMap[dyBattleData.level];
        BattleManager.instance.platformManager.initPlatformData(platformList);
        // dyBattleData.newMonsterIdList = BattleUIManager.instance.getNewMonsterIdList();
    }
}