using System;
using ShineEngine;

public partial class BattleUnitUtils
{
    /// <summary>
    /// 炮台使用卡牌能力
    /// </summary>
    /// <param name="cardId"></param>
    public static void turretCardUse(int cardId, BaseUnit targetUnit = null)
    {
        var cardConfig = GCardConfig.getG(cardId);

        foreach (var kv in BattleManager.instance.heroUnitManager.unitMap)
        {
            var unit = kv.Value;

            if (unit.canDestroy || (targetUnit != null && targetUnit.unitSerialId != unit.unitSerialId))
            {
                continue;
            }
            
            // 炮台学习卡牌技能
            if (unit.npcType == NPCType.turret && cardConfig.turret == unit.unitId)
            {
                if (cardConfig.skillId > 0)
                {
                    turretLearnCardSkill(unit, cardConfig);
                }
            }
        }
    }

    /// <summary>
    /// 炮台学习卡牌技能
    /// </summary>
    /// <param name="unit"></param>
    /// <param name="cardConfig"></param>
    public static void turretLearnCardSkill(BaseUnit unit, GCardConfig cardConfig)
    {
        if (TurretType.isKbjqr(cardConfig.turret)) // 恐怖机器人
        {
            turretKbjqrLearnCardSkill(unit, cardConfig.skillId);
        }
        else if (cardConfig.turret == TurretType.bxg) // 宝箱鬼
        {
            turretBxgLearnCardSkill(unit, cardConfig.skillId);
        }
        else if (cardConfig.turret == TurretType.gxn) // 鬼新娘
        {
            turretGxnLearnCardSkill(unit, cardConfig.skillId);
        }
        else if (cardConfig.turret == TurretType.gzcx) // 鬼蛛巢穴
        {
            turretGzcxLearnCardSkill(unit, cardConfig.skillId);
        }
        else if (cardConfig.turret == TurretType.bx) // 笔仙
        {
            turretBxLearnCardSkill(unit, cardConfig.skillId);
        }
    }

    /// <summary>
    /// 恐怖机器人学习技能
    /// </summary>
    /// <param name="unit"></param>
    /// <param name="skillId"></param>
    public static void turretKbjqrLearnCardSkill(BaseUnit unit, int skillId)
    {
        if (skillId != SkillIdType.skill21201 && skillId != SkillIdType.skill21301)
        {
            return;
        }

        // 炮台本身技能
        var skillObj = unit.skillObjList[0];

        var emiterArr = skillObj.emiterArr;
        if (emiterArr == null)
        {
            emiterArr = new [] {skillObj.emiter};
        }

        var cardSkillObjList = new SList<UnitSkillObj>();
        for (int i = 0; i < emiterArr.Length; i++)
        {
            var cardSkillObj = getTurretLearnSkillObj(skillId);
            cardSkillObj.unit = unit;
            cardSkillObj.emiter.unit = unit;
            cardSkillObjList.add(cardSkillObj);
        }
        
        if (skillId == SkillIdType.skill21201)
        {
            unit.kbjqrUnitData.flSkillObjList = cardSkillObjList;
        }
        else
        {
            unit.kbjqrUnitData.kbSkillObjList = cardSkillObjList;
        }
    }

    /// <summary>
    /// 宝箱鬼学习卡牌技能
    /// </summary>
    /// <param name="unit"></param>
    /// <param name="skillId"></param>
    public static void turretBxgLearnCardSkill(BaseUnit unit, int skillId)
    {
        var skillConfig = GBattleSkillConfig.getG(skillId);
        var cardSkillObj = getTurretLearnSkillObj(skillId);
        cardSkillObj.unit = unit;
        cardSkillObj.emiter.firePos = unit.posVec;
        cardSkillObj.emiter.bulletPos = unit.posVec;
        cardSkillObj.emiter.bulletFlyMaxRange = skillConfig.aoehit;
        cardSkillObj.emiter.unit = unit;
        
        if (skillId == SkillIdType.skill20201)
        {
            var emiter = cardSkillObj.emiter as DamageRangeEmiter;
            emiter.range = skillConfig.aoehit;
            cardSkillObj.pgOverCb = () =>
            {
                unit.bxgUnitData.ksydSkillOver(cardSkillObj);
            };
            unit.bxgUnitData.ksydSkillObj = cardSkillObj;
        }
        else if (skillId == SkillIdType.skill20301)
        {
            cardSkillObj.pgOverCb = () =>
            {
                unit.bxgUnitData.egtxCastTime = 0;
                unit.playIdleAni();
            };
            unit.bxgUnitData.egtxSkillObj = cardSkillObj;

            // 恶鬼突袭子弹命中后的发射器
            var emiterConfig = GBattleEmiterConfig.getG(EmiterIdType.emiter2004);
            unit.bxgUnitData.egtxEmiterList = new SList<DamageEmiter>();
            for (int i = 0; i < GBattleEmiterConfig.getG(cardSkillObj.emiter.id).num; i++)
            {
                unit.bxgUnitData.egtxEmiterList.add(new DamageEmiter()
                {
                    id = emiterConfig.id,
                    fireRate = emiterConfig.coolTime,
                    num = emiterConfig.num,
                    curNum = emiterConfig.num,
                    atkRate = cardSkillObj.skillConfig.physics1,
                    unit = unit,
                });
            }
        }
    }

    /// <summary>
    /// 鬼新娘学习卡牌技能
    /// </summary>
    /// <param name="unit"></param>
    /// <param name="skillId"></param>
    public static void turretGxnLearnCardSkill(BaseUnit unit, int skillId)
    {
        if (skillId == SkillIdType.skill22201)
        {
            var skillObj = unit.skillObjList[0];
            unit.learnHeroSkill(new SkillLearnParam()
            {
                skillId = skillId,
                firePosArr = new [] {skillObj.emiter.firePos},
                bulletPosArr = new [] {skillObj.emiter.bulletPos},
            });
            unit.skillObjList.RemoveAt(0);
        }
    }
    
    /// <summary>
    /// 鬼蛛巢穴被动技能(每攻击2次召唤4个蜘蛛)
    /// </summary>
    /// <param name="unit"></param>
    /// <param name="skillId"></param>
    public static void turretGzcxLearnCardSkill(BaseUnit unit, int skillId) 
    {
        var skillConfig = GBattleSkillConfig.getG(skillId);
        if (skillId == SkillIdType.skill23201)
        {
            var skillObj = unit.skillObjList[0];
            unit.learnHeroSkill(new SkillLearnParam()
            {
                skillId = skillId,
                firePosArr = new [] {skillObj.emiter.firePos},
                bulletPosArr = new [] {skillObj.emiter.bulletPos},
            });
            unit.skillObjList.RemoveAt(0);

            if (unit.gzcxUnitData.cqjdSkillObj != null)
            {
                turretGzcxLearnCardSkill(unit, SkillIdType.skill23402);
            }
        }
        else if (skillId == SkillIdType.skill23301 || skillId == SkillIdType.skill23402)
        {
            if (DYBattleData.shareData().cardData.turretItemMap.tryGetValue(unit.unitId, out var turretItemData) && turretItemData.bsCardId > 0)
            {
                skillId = SkillIdType.skill23402;
            }
            var cardSkillObj = getTurretLearnSkillObj(skillId);
            cardSkillObj.unit = unit;
            cardSkillObj.emiter.firePos = unit.posVec;
            cardSkillObj.emiter.bulletPos = unit.posVec;
            cardSkillObj.emiter.bulletFlyMaxRange = skillConfig.aoehit;
            cardSkillObj.emiter.unit = unit;
            unit.gzcxUnitData.cqjdSkillObj = cardSkillObj;
            unit.gzcxUnitData.pgAtkCount = 0;
            unit.gzcxUnitData.maxPgAtkCount = skillConfig.conditionIdArr[1];
        }
    }
    
    /// <summary>
    /// 笔仙
    /// </summary>
    /// <param name="unit"></param>
    /// <param name="skillId"></param>
    public static void turretBxLearnCardSkill(BaseUnit unit, int skillId) 
    {
        if (skillId == SkillIdType.skill24201)
        {
            var skillObj = unit.skillObjList[0];
            unit.learnHeroSkill(new SkillLearnParam()
            {
                skillId = skillId,
                firePosArr = new [] {skillObj.emiter.firePos},
                bulletPosArr = new [] {skillObj.emiter.bulletPos},
            }); 
            unit.skillObjList.RemoveAt(0);
            var emiter = unit.skillObjList[0].emiter as RotateEmiter;
            var emiterConfig = GBattleEmiterConfig.getG(emiter.id);
            emiter.bulletNum = emiterConfig.num + unit.bulletNum;
            if (unit.bulletNum > 0)
            {
                emiter.fireRate /= 2;    
            }
            skillObj.emiter.resetData();
        }
        else if (skillId == SkillIdType.skill24301)
        {
            var cardSkillObj = getTurretLearnSkillObj(skillId);
            cardSkillObj.unit = unit;
            cardSkillObj.emiter.firePos = unit.bulletPosArr[0];
            cardSkillObj.emiter.bulletPos = unit.bulletPosArr[0];
            cardSkillObj.emiter.unit = unit;
            cardSkillObj.pgOverCb = () => {};
            unit.bxUnitData.unit = unit;
            unit.bxUnitData.tlzsSkillObj = cardSkillObj;

            var aoeEmiter = EmiterManager.createDamageRangeEmiter(EmiterIdType.emiter2411);
            aoeEmiter.unit = unit;
            aoeEmiter.range = cardSkillObj.skillConfig.aoehit;
            unit.bxUnitData.tlzsAoeEmiter = aoeEmiter;
            
            DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
            {
                type = Battle2SceneType.bxHeadShow,
                serialId = unit.unitSerialId,
            });
        }
    }
    
    /// <summary>
    /// 炮台学习技能
    /// </summary>
    /// <param name="skillId"></param>
    public static UnitSkillObj getTurretLearnSkillObj(int skillId)
    {
        GBattleSkillConfig skillConfig = GBattleSkillConfig.getG(skillId);
    
        var skillObj = new UnitSkillObj();
        skillObj.skillConfig = skillConfig;
        skillObj.cooldown = skillConfig.coolTime;
        if (skillConfig.emiter > 0)
        {
            var emiter = EmiterManager.createEmiter(skillConfig.emiter);
            emiter.atkRate = skillConfig.physics;
            emiter.bulletId = skillConfig.bullet;
            emiter.skillObj = skillObj;
            emiter.moveSpeed = GBattleBulletConfig.getG(skillConfig.bullet).speed;
            skillObj.emiter = emiter;
        }
            
        // 技能类型
        var damageType = BattleDamageType.none;
        if (skillConfig.skillDescribe.Equals("pugong"))
        {
            skillObj.skillType = EnumBattleSkillType.pg;
            damageType = BattleDamageType.pg;
        }
        else if (skillConfig.skillDescribe.Equals("beidong"))
        {
            skillObj.skillType = EnumBattleSkillType.bd;
            damageType = BattleDamageType.bd;
        }
        else if (skillConfig.skillDescribe.Equals("dazhao"))
        {
            skillObj.skillType = EnumBattleSkillType.dz;
            damageType = BattleDamageType.dz;
        }
    
        if (skillObj.emiter != null)
        {
            skillObj.emiter.damageType = damageType;
            if (skillObj.emiter is DamageRangeEmiter emiter)
            {
                emiter.range = skillConfig.aoehit;
            }
        }

        return skillObj;
    }

    /// <summary>
    /// 卡牌加成
    /// </summary>
    /// <param name="param"></param>
    public static void cardAddUse(CardUseParam param)
    {
        var cardId = param.cardId;
        var cardConfig = GCardConfig.getG(cardId);
        if (cardConfig == null || cardConfig.build == 1)
        {
            return;
        }

        if (cardConfig.skillId > 0)
        {
            turretCardUse(cardId, param.unit);
        }

        if (cardConfig.attribute.Length > 0)
        {
            foreach (var attr in cardConfig.attribute)
            {
                var cardType = attr[0];
                if (cardType == CardAddType.digest)
                {
                    handleTurretDigest(cardConfig.turret, param.unit);
                }
                else if (cardType == CardAddType.damage)
                {
                    handleTurretCardDamage(cardConfig.turret, param.unit);
                }
                else if (cardType == CardAddType.ct)
                {
                    handleTurretCardCt(cardConfig.turret, param.unit);
                }
                else if (cardType == CardAddType.ds)
                {
                    handleTurretDs(cardConfig.turret, param.unit);
                }
                else if (cardType == CardAddType.digestMax)
                {
                    handleTurretDigestMax(cardConfig.turret, param.unit);
                }
                else if (cardType == CardAddType.bs1 && param.isUseBs1)
                {
                    handleTurretCardBs1(cardId, cardConfig.turret, param.unit);
                }
                else if (cardType == CardAddType.bs2 && param.isUseBs2)
                {
                    handleTurretCardBs2(cardId, cardConfig.turret, param.unit);
                }
                else if (cardType == CardAddType.range) // 射程
                {
                    handleTurretRange(cardConfig.turret, param.unit);
                }
                else if (cardType == CardAddType.bulletNum) // 子弹数
                {
                    handleTurretBulletNum(cardConfig.turret, param.unit);
                }
            }
        }
    }

    /// <summary>
    /// 消化加速
    /// </summary>
    /// <param name="turretType"></param>
    public static void handleTurretDigest(int turretType, BaseUnit targetUnit = null)
    {
        if (!DYBattleData.shareData().cardData.turretItemMap.tryGetValue(turretType, out var itemData))
        {
            return;
        }
        
        foreach (var kv in BattleManager.instance.heroUnitManager.unitMap)
        {
            if (targetUnit != null)
            {
                if (kv.Value.unitId == targetUnit.unitId && kv.Value.bxgUnitData != null)
                {
                    kv.Value.bxgUnitData.digestAddSpeed = itemData.digestAddVal;
                }
            }
            else if (kv.Value.isTurret && kv.Value.unitId == turretType && kv.Value.bxgUnitData != null)
            {
                kv.Value.bxgUnitData.digestAddSpeed = itemData.digestAddVal;
            }
        }
    }
    
    /// <summary>
    /// 消化上限
    /// </summary>
    /// <param name="turretType"></param>
    public static void handleTurretDigestMax(int turretType, BaseUnit targetUnit = null)
    {
        if (!DYBattleData.shareData().cardData.turretItemMap.tryGetValue(turretType, out var itemData))
        {
            return;
        }
        
        foreach (var kv in BattleManager.instance.heroUnitManager.unitMap)
        {
            if (targetUnit != null)
            {
                if (kv.Value.unitId == targetUnit.unitId && kv.Value.bxgUnitData != null)
                {
                    kv.Value.bxgUnitData.digestAddMax = itemData.digestMax;
                }
            }
            else if (kv.Value.isTurret && kv.Value.unitId == turretType && kv.Value.bxgUnitData != null)
            {
                kv.Value.bxgUnitData.digestAddMax = itemData.digestMax;
            }
        }
    }
    
    /// <summary>
    /// 处理卡牌伤害
    /// </summary>
    public static void handleTurretCardDamage(int turretType, BaseUnit targetUnit = null)
    {
        if (!DYBattleData.shareData().cardData.turretItemMap.tryGetValue(turretType, out var itemData))
        {
            return;
        }

        foreach (var kv in BattleManager.instance.heroUnitManager.unitMap)
        {
            if (targetUnit != null)
            {
                if (kv.Value.unitId == targetUnit.unitId)
                {
                    kv.Value.heroData.damageAddVal = itemData.damageAddVal;
                }
            }
            else if (kv.Value.isTurret && kv.Value.unitId == turretType)
            {
                kv.Value.heroData.damageAddVal = itemData.damageAddVal;
            }
        }
    }
    
    /// <summary>
    /// 处理卡牌穿透
    /// </summary>
    public static void handleTurretCardCt(int turretType, BaseUnit targetUnit = null)
    {
        if (!DYBattleData.shareData().cardData.turretItemMap.tryGetValue(turretType, out var itemData))
        {
            return;
        }

        foreach (var kv in BattleManager.instance.heroUnitManager.unitMap)
        {
            if (targetUnit != null)
            {
                if (kv.Value.unitId == targetUnit.unitId)
                {
                    kv.Value.heroData.ctAddCount = itemData.ctAddCount;
                }
            }
            else if (kv.Value.isTurret && kv.Value.unitId == turretType)
            {
                kv.Value.heroData.ctAddCount = itemData.ctAddCount;
            }
        }
    }

    /// <summary>
    /// 定身
    /// </summary>
    /// <param name="turretType"></param>
    /// <param name="targetUnit"></param>
    public static void handleTurretDs(int turretType, BaseUnit targetUnit = null)
    {
        if (!DYBattleData.shareData().cardData.turretItemMap.tryGetValue(turretType, out var itemData))
        {
            return;
        }
        
        foreach (var kv in BattleManager.instance.heroUnitManager.unitMap)
        {
            if (targetUnit != null)
            {
                if (kv.Value.unitId == targetUnit.unitId)
                {
                    kv.Value.heroData.dsVal = itemData.dsVal;
                }
            }
            else if (kv.Value.isTurret && kv.Value.unitId == turretType)
            {
                kv.Value.heroData.dsVal = itemData.dsVal;
            }
        }
    }
    
    /// <summary>
    /// 处理炮台变身
    /// </summary>
    public static void handleTurretCardBs1(int cardId, int turretType, BaseUnit targetUnit = null)
    {
        Action<BaseUnit> cb = unit =>
        {
            DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
            {
                type = Battle2SceneType.turretBs,
                id = cardId,
                serialId = unit.unitSerialId 
            });
        };
        foreach (var kv in BattleManager.instance.heroUnitManager.unitMap)
        {
            if (targetUnit != null)
            {
                if (kv.Value.unitId == targetUnit.unitId)
                {
                    cb(kv.Value);
                }
            }
            else if (kv.Value.isTurret && kv.Value.unitId == turretType)
            {
                cb(kv.Value);
            }
        }
    }
    
    /// <summary>
    /// 处理炮台变身2
    /// </summary>
    public static void handleTurretCardBs2(int cardId, int turretType, BaseUnit targetUnit = null)
    {
        var serialIdList = new SList<int>();
        foreach (var kv in BattleManager.instance.heroUnitManager.unitMap)
        {
            if (targetUnit != null)
            {
                if (kv.Value.unitId == targetUnit.unitId)
                {
                    serialIdList.add(kv.Value.unitSerialId);
                }
            }
            else if (kv.Value.isTurret && kv.Value.unitId == turretType)
            {
                serialIdList.add(kv.Value.unitSerialId);
            }
        }

        foreach (var unitSerialId in serialIdList)
        {
            if (BattleManager.instance.heroUnitManager.unitMap.TryGetValue(unitSerialId, out var unit))
            {
                unit.canDestroy = true;
                DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                {
                    type = Battle2SceneType.turretBs2,
                    id = cardId,
                    serialId = unitSerialId 
                });
            }
        }
    }

    /// <summary>
    /// 射程增加
    /// </summary>
    /// <param name="turretType"></param>
    public static void handleTurretRange(int turretType, BaseUnit targetUnit = null)
    {
        if (!DYBattleData.shareData().cardData.turretItemMap.tryGetValue(turretType, out var itemData))
        {
            return;
        }
        
        foreach (var kv in BattleManager.instance.heroUnitManager.unitMap)
        {
            if (targetUnit != null)
            {
                if (kv.Value.unitId == targetUnit.unitId)
                {
                    kv.Value.heroData.rangeAddVal = itemData.rangeVal;
                    kv.Value.dynamicData.atkRange *= (1 + kv.Value.heroData.rangeAddVal);
                }
            }
            else if (kv.Value.isTurret && kv.Value.unitId == turretType)
            {
                kv.Value.heroData.rangeAddVal = itemData.rangeVal;
                kv.Value.dynamicData.atkRange *= (1 + kv.Value.heroData.rangeAddVal);
            }
        }
    }
    
    /// <summary>
    /// 处理增加子弹数据
    /// </summary>
    public static void handleTurretBulletNum(int turretType, BaseUnit targetUnit = null)
    {
        if (!DYBattleData.shareData().cardData.turretItemMap.tryGetValue(turretType, out var itemData))
        {
            return;
        }

        Action<BaseUnit> cb = unit =>
        {
            unit.heroData.bulletNum = itemData.bulletNum;
            if (unit.isTurretBx)
            {
                var rotateEmiter = unit.skillObjList[0].emiter as RotateEmiter;
                if (rotateEmiter != null)
                {
                    rotateEmiter.bulletNum = GBattleEmiterConfig.getG(rotateEmiter.id).num + itemData.bulletNum;
                    rotateEmiter.fireRate /= 2;
                    rotateEmiter.resetData();
                }
            }
        };
        
        foreach (var kv in BattleManager.instance.heroUnitManager.unitMap)
        {
            if (targetUnit != null)
            {
                if (kv.Value.unitId == targetUnit.unitId)
                {
                    cb.Invoke(kv.Value);
                }
            }
            else if (kv.Value.isTurret && kv.Value.unitId == turretType)
            {
                cb.Invoke(kv.Value);
            }
        }
    }
}