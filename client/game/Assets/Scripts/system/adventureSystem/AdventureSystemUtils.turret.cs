/// <summary>
/// 防御塔
/// </summary>
public static partial class AdventureSystemUtils
{
    /// <summary>
    /// 已建造防御塔数
    /// </summary>
    /// <returns></returns>
    public static int getBuildTurretCount()
    {
        var count = 0;
        DYBattleData.shareData().pedestalMap.forEachValue(itemData =>
        {
            if (itemData.turretType > 0)
            {
                count += 1;
            }
        });
        return count;
    }
    
    /// <summary>
    /// 是否有空基座
    /// </summary>
    /// <returns></returns>
    public static bool isHaveEmptyPedestal() 
    {
        foreach (var itemData in DYBattleData.shareData().pedestalMap)
        {
            if (itemData.turretType == 0)
            {
                return true;
            }
        }
        return false;
    }
}