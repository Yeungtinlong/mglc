public class BattleDataUtil
{
    /// <summary>
    /// 更新战斗经验值数据
    /// </summary>
    /// <param name="exp"></param>
    public static void updateBattleExpData(float exp)
    {
        var expData = DYBattleData.shareData().expData;
        if (expData.isMaxLevel)
        {
            return;
        }

        var levelUpConfig = GLevelUpConfig.getG(expData.level);
        if (levelUpConfig == null)
        {
            return;
        }

        expData.exp += exp;
        if (expData.exp >= levelUpConfig.exp)
        {
            expData.level += 1;
            expData.exp -= levelUpConfig.exp;
            DYBattleData.shareData().cardData.isReSelect = false;
            BattleManager.instance.battleHandle.stateHelper.alterState(EnumSysBattleState.selectCard);
        }

        if (expData.level > GLevelUpConfigEx.maxLevel)
        {
            expData.isMaxLevel = true;
        }
    }
}