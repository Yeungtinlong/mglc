/// <summary>
/// 战斗统计
/// </summary>
public static partial class BattleDamageStatsUtils
{
    /// <summary>
    /// 获取最高伤害单位
    /// </summary>
    /// <param name="battleSerialId"></param>
    /// <returns></returns>
    public static int getMaxDamageUnit(long battleSerialId)
    {
        var statDataList = DYBattleData.serialData(battleSerialId).battleDamageStatsDatas;
        double damageVal = 0;
        var unitId = 0;
        foreach (var tmpData in statDataList)
        {
            var tmpVal = getTotalDamageVal(tmpData);
            if (tmpVal > damageVal)
            {
                unitId = tmpData.heroId;
                damageVal = tmpVal;
            }
        }
        return unitId;
    }
}