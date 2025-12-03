using System;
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
        // if (cardData.cardCount == 0)
        // {
        //     return new SList<int>() {1001, 3001, 5001};
        // }
        //
        // if (cardData.cardCount == 1)
        // {
        //     return new SList<int>() {1001, 3005, 5001};
        // }
        //
        // if (cardData.cardCount == 2)
        // {
        //     return new SList<int>() {1001, 2001, 5001};
        // }
        
        // 前4次
        if (cardData.cardCount < GConstant.TurretRefresh)
        {
            return getCardNewTurretList(cardData.isAdRefresh);
        }

        // 是否有基座
        var isHavePedestal = isHaveEmptyPedestal();
        SList<int> cardIdList = new SList<int>();
        if (isHavePedestal) // 有基座
        {
            // 5个防御塔都已建造
            if (cardData.turretIdList.Count >= GConstant.TurretMax)
            {
                var cardConfigList = new SList<GCardConfig>();
                GCardConfig.getGDic().forEachValue(tmpConfig =>
                {
                    cardData.cardSelectCountMap.tryGetValue(tmpConfig.id, out var selectCount);
                    if (isTurretUnlock(tmpConfig.turret) && 
                        cardData.turretIdList.contains(tmpConfig.turret) && selectCount < tmpConfig.nummax)
                    {
                        cardConfigList.add(tmpConfig);
                    }
                });
                
                cardIdList = getWeightedRandomCards(cardConfigList, ConstantUtils.maxCardCount, cardData.isAdRefresh);
            }
            else
            {
                var cardConfigList = new SList<GCardConfig>();
                GCardConfig.getGDic().forEachValue(tmpConfig =>
                {
                    cardData.cardSelectCountMap.tryGetValue(tmpConfig.id, out var selectCount);
                    if (isTurretUnlock(tmpConfig.turret) && 
                        (tmpConfig.build == 0 && cardData.turretIdList.contains(tmpConfig.turret) || tmpConfig.build == 1)
                         && selectCount < tmpConfig.nummax)
                    {
                        cardConfigList.add(tmpConfig);  
                    }
                });
                cardIdList = getWeightedRandomCards(cardConfigList, ConstantUtils.maxCardCount, cardData.isAdRefresh);
            }
        }
        else // 无基座
        {
            var cardConfigList = new SList<GCardConfig>();
            GCardConfig.getGDic().forEachValue(tmpConfig =>
            {
                cardData.cardSelectCountMap.tryGetValue(tmpConfig.id, out var selectCount);
                if (isTurretUnlock(tmpConfig.turret) && tmpConfig.build == 0 && cardData.turretIdList.contains(tmpConfig.turret) && selectCount < tmpConfig.nummax)
                {
                    cardConfigList.add(tmpConfig);
                }
            });

            cardIdList = getWeightedRandomCards(cardConfigList, ConstantUtils.maxCardCount, cardData.isAdRefresh);
        }
        
        return cardIdList;
    }

    /// <summary>
    /// 从卡牌配置列表中按权重随机选取X个不重复的卡牌
    /// </summary>
    /// <param name="cardConfigList">卡牌配置列表</param>
    /// <param name="count">选取几个</param>
    /// <returns>选中的卡牌ID列表</returns>
    public static SList<int> getWeightedRandomCards(SList<GCardConfig> cardConfigList, int count = 0, bool isAdRefresh = false)
    {
        if (count == 0)
        {
            count = ConstantUtils.maxCardCount;
        } 
        
        if (count > cardConfigList.Count)
        {
            count = cardConfigList.Count;
        }
        
        var resultIds = new SList<int>();
        var tempList = new SList<GCardConfig>();
        foreach (var cardConfig in cardConfigList)
        {
            if (isAdRefresh && GConstant.CardAdRefresh[cardConfig.quality - 1][1] > 0)
            {
                tempList.add(cardConfig);
            }    
            else if (!isAdRefresh && GConstant.CardRefresh[cardConfig.quality - 1][1] > 0)
            {
                tempList.add(cardConfig);
            }
        }
        
        // 按权重随机选择3个不重复的卡牌
        for (int i = 0; i < count && tempList.Count > 0; i++)
        {
            // 计算总权重
            int totalWeight = 0;
            for (int j = 0; j < tempList.Count; j++)
            {
                if (isAdRefresh)
                {
                    totalWeight += GConstant.CardAdRefresh[tempList.get(j).quality - 1][1];    
                }
                else
                {
                    totalWeight += GConstant.CardRefresh[tempList.get(j).quality - 1][1];
                }
            }
        
            if (totalWeight <= 0)
            {
                // 如果总权重为0或负数，则随机选择
                int randomIndex = MathUtils.randomRange(0, tempList.Count);
                resultIds.add(tempList.get(randomIndex).id);
                tempList.remove(randomIndex);
            }
            else
            {
                // 按权重随机选择
                int randomValue = MathUtils.randomRange(0, totalWeight);
                int currentWeight = 0;
                bool selected = false;
            
                for (int j = 0; j < tempList.Count; j++)
                {
                    var tmpWeight = GConstant.CardRefresh[tempList.get(j).quality - 1][1];
                    if (isAdRefresh)
                    {
                        tmpWeight = GConstant.CardAdRefresh[tempList.get(j).quality - 1][1];
                    }
                    currentWeight += tmpWeight;
                    if (randomValue < currentWeight)
                    {
                        var selectCardId = tempList.get(j).id;
                        resultIds.add(selectCardId);
                        tempList.remove(j);
                        
                        // 3选一超过xx次数之后，最多只有一个新建防御塔卡牌
                        var selectCardConfig = GCardConfig.getG(selectCardId);
                        if (selectCardConfig.build == 1)
                        {
                            var removeList = new SList<GCardConfig>();
                            foreach (var tmpCardConfig in tempList)
                            {
                                if (tmpCardConfig.build == 1)
                                {
                                    removeList.add(tmpCardConfig);    
                                }
                            }

                            foreach (var tmpCardConfig in removeList)
                            {
                                tempList.removeObj(tmpCardConfig);
                            }
                        }
                        selected = true;
                        break;
                    }
                }
            
                // 防止由于精度问题未能选中
                if (!selected && tempList.Count > 0)
                {
                    var selectCardId = tempList.get(0).id;
                    resultIds.add(selectCardId);
                    tempList.remove(0);
                    
                    // 3选一超过xx次数之后，最多只有一个新建防御塔卡牌
                    var selectCardConfig = GCardConfig.getG(selectCardId);
                    if (selectCardConfig.build == 1)
                    {
                        var removeList = new SList<GCardConfig>();
                        foreach (var tmpCardConfig in tempList)
                        {
                            if (tmpCardConfig.build == 1)
                            {
                                removeList.add(tmpCardConfig);    
                            }
                        }

                        foreach (var tmpCardConfig in removeList)
                        {
                            tempList.removeObj(tmpCardConfig);
                        }
                    }
                }
            }
        }
    
        return resultIds;
    }
    
    /// <summary>
    /// 返回新建炮台卡牌Id
    /// </summary>
    /// <returns></returns>
    public static SList<int> getCardNewTurretList(bool isAdRefresh = false)
    {
        var idList = new SList<int>();
        var newList = GCardConfigEx.newList;
        var availableCards = new SList<GCardConfig>();
        
        // 收集所有已解锁的可建造卡牌
        foreach (var cardId in newList)
        {
            var cardConfig = GCardConfig.getG(cardId);
            if (cardConfig != null && isTurretUnlock(cardConfig.turret))
            {
                if (isAdRefresh && GConstant.CardAdRefresh[cardConfig.quality - 1][1] > 0)
                {
                    availableCards.add(cardConfig);
                }
                else if (!isAdRefresh && GConstant.CardRefresh[cardConfig.quality - 1][1] > 0)
                {
                    availableCards.add(cardConfig);
                }
            }
        }
        
        // 如果可用卡牌数量少于需要的数量，直接返回所有可用卡牌
        if (availableCards.Count <= ConstantUtils.maxCardCount)
        {
            foreach (var cardConfig in availableCards)
            {
                idList.add(cardConfig.id);
            }
            return idList;
        }
        
        // 按品质权重随机选择
        var selectedCards = new SList<GCardConfig>();
        var tempList = availableCards;
        
        for (int i = 0; i < ConstantUtils.maxCardCount && tempList.Count > 0; i++)
        {
            // 计算总权重
            int totalWeight = 0;
            foreach (var cardConfig in tempList)
            {
                if (isAdRefresh)
                {
                    totalWeight += GConstant.CardAdRefresh[cardConfig.quality - 1][1];    
                }
                else
                {
                    totalWeight += GConstant.CardRefresh[cardConfig.quality - 1][1];
                }
            }
            
            // 按权重随机选择一张卡牌
            int randomValue = MathUtils.randomRange(0, totalWeight);
            int currentWeight = 0;
            GCardConfig selectedCard = null;
            int selectedIndex = -1;
            
            for (int j = 0; j < tempList.Count; j++)
            {
                var cardConfig = tempList.get(j);
                var tmpWeight = GConstant.CardRefresh[tempList.get(j).quality - 1][1];
                if (isAdRefresh)
                {
                    tmpWeight = GConstant.CardAdRefresh[tempList.get(j).quality - 1][1];
                }
                
                currentWeight += tmpWeight;
                if (randomValue < currentWeight)
                {
                    selectedCard = cardConfig;
                    selectedIndex = j;
                    break;
                }
            }
            
            // 如果因为精度问题没有选中，则选择第一个
            if (selectedCard == null && tempList.Count > 0)
            {
                selectedCard = tempList.get(0);
                selectedIndex = 0;
            }
            
            if (selectedCard != null)
            {
                idList.add(selectedCard.id);
                selectedCards.add(selectedCard);
                tempList.remove(selectedIndex);
            }
        }
        
        return idList;
    }

    /// <summary>
    /// 卡牌刷新
    /// </summary>
    public static void cardRefresh()
    {
        var cardData = DYBattleData.shareData().cardData;
        cardData.canSelectCardIdList = getCardCanSelectList();
        cardData.refreshCount += 1;
        cardData.isRefresh = true;
    }

    /// <summary>
    /// 选择卡牌
    /// </summary>
    public static void selectCard(int cardId)
    {
        var cardData = DYBattleData.shareData().cardData;
        cardData.selectCardId = 0;
        if (cardId == 0)
        {
            cardData.allCount += 1;
            cardData.selectCardIdList = cardData.canSelectCardIdList;
        }
        else
        {
            cardData.selectCardIdList.clear();
            cardData.selectCardIdList.add(cardId);
        }

        foreach (var tmpCardId in cardData.selectCardIdList)
        {
            var cardConfig = GCardConfig.getG(tmpCardId);
            if (cardConfig.build == 1)
            {
                cardData.selectCardId = tmpCardId;
            }
            else
            {
                updateSelectCardData(tmpCardId);
            }
        }

        if (cardData.selectCardId > 0)
        {
            DYBattleData.shareData().ui2BattleAction.Invoke(new UI2BattleParam()
            {
                type = UI2BattleType.alterHelperState,
                helperState = EnumSysBattleState.selectPedestal,
            });
        }
        else
        {
            DYBattleData.shareData().ui2SceneAction?.Invoke(new UI2SceneParam()
            {
                type = UI2SceneType.selectCardUse,
            });
        }
    }

    /// <summary>
    /// 选择完卡牌更新数据
    /// </summary>
    public static void updateSelectCardData(int cardId)
    {
        var cardData = DYBattleData.shareData().cardData;
        cardData.cardCount += 1;
        var cardConfig = GCardConfig.getG(cardId);
        if (!cardData.turretIdList.contains(cardConfig.turret))
        {
            cardData.turretIdList.Add(cardConfig.turret);
        }

        if (cardConfig.high == 1)
        {
            cardData.selectHighCardCount += 1;
        }

        if (cardConfig.build == 0)
        {
            if (!cardData.turretItemMap.tryGetValue(cardConfig.turret, out var itemData))
            {
                itemData = new BattleTurretItemData()
                {
                    type = cardConfig.turret,
                    selectCount = 0,
                    cardIdList = new SList<int>(),
                    ctAddCount = 0,
                    damageAddVal = 0,
                    digestAddVal = 0,
                    dsVal = 0,
                };
                cardData.turretItemMap[cardConfig.turret] = itemData;
            }

            // 卡牌加成
            handleCardAdd(itemData, cardConfig);
            
            DYBattleData.shareData().ui2BattleAction.Invoke(new UI2BattleParam()
            {
                type = UI2BattleType.updateTurretCardAdd,
                cardId = cardConfig.id,
            });
            
            itemData.selectCount += 1;
            if (itemData.bsCardId == 0 && cardConfig.model > 0)
            {
                itemData.bsCardId = cardConfig.model;
            }
            
            itemData.cardIdList.add(cardConfig.id);
        }

        cardData.cardSelectCountMap.tryGetValue(cardConfig.id, out var count);
        cardData.cardSelectCountMap[cardConfig.id] = count + 1;
    }

    /// <summary>
    /// 处理卡牌加成
    /// </summary>
    /// <param name="itemData"></param>
    /// <param name="cardConfig"></param>
    public static void handleCardAdd(BattleTurretItemData itemData, GCardConfig cardConfig)
    {
        if (cardConfig.attribute.Length == 0)
        {
            return;
        }
        
        for (int i = 0; i < cardConfig.attribute.Length; i++)
        {
            var addType = cardConfig.attribute[i][0];
            if (addType == CardAddType.digest) // 消化速度
            {
                itemData.digestAddVal += cardConfig.attribute[i][1] / 100F;
            }
            else if (addType == CardAddType.damage) // 伤害增加
            {
                itemData.damageAddVal += cardConfig.attribute[i][1] / 100F;
            }
            else if (addType == CardAddType.ct) // 穿透次数
            {
                itemData.ctAddCount += cardConfig.attribute[i][1];
            }
            else if (addType == CardAddType.ds) // 定身
            {
                itemData.dsVal += cardConfig.attribute[i][1];
            }
            else if (addType == CardAddType.digestMax) // 消化上限
            {
                itemData.digestMax += cardConfig.attribute[i][1];
            }
            else if (addType == CardAddType.range) { // 射程
                itemData.rangeVal += cardConfig.attribute[i][1] / 100F;
            }
            else if (addType == CardAddType.bulletNum) // 增加子弹
            {
                itemData.bulletNum += cardConfig.attribute[i][1];
            }
        }
    } 
    
    /// <summary>
    /// 是否显示高级刷新
    /// </summary>
    /// <returns></returns>
    public static bool isCardShowHighRefresh()
    {
        var cardData = DYBattleData.shareData().cardData;
        
        var leftCount = GConstant.RespawnHighOdds[0][0] - cardData.selectHighCardCount;
        var weight = 0;
        foreach (var arr in GConstant.RespawnHighOdds)
        {
            if (leftCount >= arr[0])
            {
                weight = arr[1];
                break;
            }
        }
        return MathUtils.randomRange2(1, 100) < weight;
    }

    /// <summary>
    /// 是否有高级卡
    /// </summary>
    /// <returns></returns>
    public static bool isHaveHighCard()
    {
        var cardData = DYBattleData.shareData().cardData;
        // 有高级卡牌不显示
        foreach (var cardId in cardData.canSelectCardIdList)
        {
            var cardConfig = GCardConfig.getG(cardId);
            if (cardConfig.high == 1)
            {
                return true;
            }
        }
        return false;
    }

    /// <summary>
    /// 防御塔是否解锁
    /// </summary>
    /// <param name="turretType"></param>
    /// <returns></returns>
    public static bool isTurretUnlock(int turretType)
    {
        return DYBattleData.shareData().unlockTurretMap.tryGetValue(turretType, out var unlock);
    }
}