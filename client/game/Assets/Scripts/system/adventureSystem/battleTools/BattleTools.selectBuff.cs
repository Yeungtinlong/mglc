using System;
using System.Collections.Generic;
using ShineEngine;
using ShineEngine.LitJson;
using SprotoType;

public partial class BattleTools
{
    /// <summary>
    /// 创建卡牌库
    /// </summary>
    /// <returns></returns>
    public static List<BattleSelectCarData> createCardDeckList()
    {
        List<BattleSelectCarData> cardDeckList = new();
        var cardIdList = GBattleCardConfigEx.cardIdList;
        foreach (var cardId in cardIdList)
        {
            cardDeckList.Add(new BattleSelectCarData()
            {
                cardConfig = GBattleCardConfig.getG(cardId),
                curLevel = 0,//默认等级为0,被选一次等级+1
                count = -1
            });
        }

        return cardDeckList;
    }

    /// <summary>
    /// 随机一组卡牌
    /// </summary>
    /// <returns></returns>
    public static List<BattleSelectCarData> randomCardList(List<BattleSelectCarData> cardDeckList,
        ref LGCRandom lgcRandom)
    {
        List<BattleSelectCarData> randomCardList = new();
        var tempCardList = new List<BattleSelectCarData>();
        cardDeckList.ForEach(tmpData =>
        {
            if (tmpData.curLevel <= tmpData.cardConfig.buffArr.Length - 1)
            {
                tempCardList.Add(tmpData);
            }
        });
        
        int cardLen = tempCardList.Count;
        for (int c = 0; c < 3; c++)
        {
            int[] weightArr = new int[cardLen];
            for (int i = 0; i < cardLen; i++)
            {
                var data = tempCardList[i];
                if (data.curLevel == 0)
                {
                    weightArr[i] = tempCardList[i].cardConfig.weight1;
                }
                else if (data.curLevel == 1)
                {
                    weightArr[i] = tempCardList[i].cardConfig.weight2;
                }
                else if (data.curLevel >= 2)
                {
                    weightArr[i] = tempCardList[i].cardConfig.weight3;
                }
            }

            var index = CommonUtils.gRandomWeight(weightArr, ref lgcRandom);
            randomCardList.Add(tempCardList[index]);
            tempCardList.RemoveAt(index);
            cardLen--;
        }

        return randomCardList;
    }
}