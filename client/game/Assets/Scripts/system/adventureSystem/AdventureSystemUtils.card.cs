using ShineEngine;

/// <summary>
/// 三选一
/// </summary>
public static partial class AdventureSystemUtils
{
    /// <summary>
    /// 可选择卡牌Id
    /// </summary>
    /// <returns></returns>
    public static SList<int> getCardCanSelectList()
    {
        var cardData = DYBattleData.shareData().cardData;
        if (cardData.cardCount < GConstant.TurretRefresh)
        {
            return getCardNewTurretList();
        }

        return null;
    }

    /// <summary>
    /// 返回新建炮台卡牌Id
    /// </summary>
    /// <returns></returns>
    public static SList<int> getCardNewTurretList()
    {
        var idList = new SList<int>();

        var newList = GCardConfigEx.newList;
        var indexList = new SList<int>();
        for (int i = 0; i < newList.Count; i++)
        {
            indexList.add(i);
        }

        for (int i = 0; i < 3; i++)
        {
            var randomIndex = MathUtils.randomRange(0, indexList.length());
            var randomEle = indexList.get(randomIndex);
            idList.add(newList[randomEle]);
            indexList.removeObj(randomEle);
        }
        
        return idList;
    }
}