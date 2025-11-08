/// <summary>
/// UI2战斗逻辑的交互
/// </summary>
public partial class BattleManager
{
    /// <summary>
    /// 处理UI2战斗
    /// </summary>
    /// <param name="param"></param>
    public void handleUI2Battle(UI2BattleParam param)
    {
        if (param.type == UI2BattleType.alterHelperState)
        {
            handleHelperState(param);
        }
        else if (param.type == UI2BattleType.selectCardUse)
        {
        }
        else if (param.type == UI2BattleType.updateTurretCardAdd)
        {
            handleUpdateTurretCardAdd(param);
        }
    }
    
    /// <summary>
    /// 切换状态机状态
    /// </summary>
    /// <param name="param"></param>
    public void handleHelperState(UI2BattleParam param)
    {
        if (battleHandle == null || battleHandle.stateHelper == null)
        {
            return;
        }

        if (param.isRelive)
        {
                
        }
        
        battleHandle.stateHelper.alterState(param.helperState);
    }
    
    /// <summary>
    /// 处理炮台加成
    /// </summary>
    /// <param name="param"></param>
    public void handleUpdateTurretCardAdd(UI2BattleParam param)
    {
        var cardConfig = GCardConfig.getG(param.cardId);
        if (cardConfig == null || cardConfig.build == 1)
        {
            return;
        }

        if (cardConfig.skillId > 0)
        {
            BattleUnitUtils.turretCardUse(param.cardId);
        }

        if (cardConfig.attribute.Length > 0)
        {
            foreach (var attr in cardConfig.attribute)
            {
                var cardType = attr[0];
                if (cardType == CardAddType.damage)
                {
                    handleTurretCardDamage(cardConfig.turret);
                }
                else if (cardType == CardAddType.ct)
                {
                    handleTurretCardCt(cardConfig.turret);
                }
                else if (cardType == CardAddType.bs1)
                {
                    handleTurretCardBs1(param.cardId, cardConfig.turret);
                }
            }
        }
    }
    
    /// <summary>
    /// 处理卡牌伤害
    /// </summary>
    public void handleTurretCardDamage(int turretType)
    {
        if (!DYBattleData.shareData().cardData.turretItemMap.tryGetValue(turretType, out var itemData))
        {
            return;
        }

        foreach (var kv in heroUnitManager.unitMap)
        {
            if (kv.Value.isTurret && kv.Value.unitId == turretType)
            {
                kv.Value.heroData.damageAddVal = itemData.damageAddVal;
            }
        }
    }
    
    /// <summary>
    /// 处理卡牌穿透
    /// </summary>
    public void handleTurretCardCt(int turretType)
    {
        if (!DYBattleData.shareData().cardData.turretItemMap.tryGetValue(turretType, out var itemData))
        {
            return;
        }

        foreach (var kv in heroUnitManager.unitMap)
        {
            if (kv.Value.isTurret && kv.Value.unitId == turretType)
            {
                kv.Value.heroData.ctAddCount = itemData.ctAddCount;
            }
        }
    }
    
    /// <summary>
    /// 处理炮台变身
    /// </summary>
    public void handleTurretCardBs1(int cardId, int turretType)
    {
        foreach (var kv in heroUnitManager.unitMap)
        {
            if (kv.Value.isTurret && kv.Value.unitId == turretType)
            {
                DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                {
                    type = Battle2SceneType.turretBs,
                    id = cardId,
                    serialId = kv.Value.unitSerialId 
                });
            }
        }
    }
}