using System;
using ShineEngine;

/// <summary>
/// 伤害
/// </summary>
public class BattleDamageManager
{
    // 伤害数据
    private SList<DamageItemData> itemList = new SList<DamageItemData>();
    
    /// <summary>
    /// 帧更新
    /// </summary>
    /// <param name="delay"></param>
    public void onUpdate(float delay)
    {
        int i = 0;
        while (i < itemList.Count)
        {
            var itemData = itemList[i];
            itemData.atkTime -= delay;
            if (itemData.atkTime <= 0)
            {
                doDamage(itemData);
                itemList.remove(0);    
            }
        }
    }

    /// <summary>
    /// 产生伤害
    /// </summary>
    /// <param name="itemData"></param>
    public void doDamage(DamageItemData itemData)
    {
        if (itemData.defUnit == null || itemData.atkUnit == null)
        {
            return;
        }
        
        if (itemData.defUnit.isDie)
        {
            return;
        }
        
        var atkUnit = itemData.atkUnit;
        var defUnit = itemData.defUnit;
        var tmpHp = defUnit.hp;
        var dhpResultData = BattleDamageUtils.getAttributeDPH(new DPHBattleDamageParam()
        {
            atkPkg = atkUnit.pkg,
            defPkg = defUnit.pkg,
            atkVal = atkUnit.damageData.atkVal,
        });
        var baseRate = 1F;
        if (atkUnit.isHero)
        {
            var expData = DYBattleData.shareData().expData;
            var level = expData.level;
            if (level > expData.maxLevel)
            {
                level = expData.maxLevel;
            }
            var levelConfig = GLevelUpConfig.getG(level);
            if (levelConfig != null)
            {
                baseRate = levelConfig.physics;
            }
        }
        var damageVal = -(int)(dhpResultData.damageVal * itemData.atkRate * baseRate * (1 + atkUnit.damageAddVal));
        defUnit.changeHp(damageVal);
        var isDie = tmpHp > 0 && defUnit.isDie;
        DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
        {
            type = Battle2SceneType.beAtk,
            serialId = defUnit.unitSerialId,
            curHp = defUnit.hp,
            val = Math.Abs(damageVal),
            isDie = isDie,
            soulNum = 0,
            isDodge = dhpResultData.isDodge,
            isCrit = dhpResultData.isCrit,
            isParry = dhpResultData.isParry,
        });
        
        // 伤害来自英雄
        if (atkUnit.isHero)
        {
            // 普攻伤害
            if (BattleDamageType.isPg(itemData.damageType))
            {
                var rageVal = (int)(Math.Abs(damageVal) / (float)atkUnit.damageData.baseAtkVal * GConstant.Rage);
                if (rageVal > 0)
                {
                    atkUnit.heroData.addRageVal(rageVal);
                    
                    DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                    {
                        type = Battle2SceneType.refreshHeroSkill,
                        id = atkUnit.unitId,
                        intVal = atkUnit.heroData.rageVal,
                    });
                }
            }
        }
        
        // 死亡
        if (isDie)
        {
            handleDie(defUnit);
        }
        else
        {
            if (defUnit.monsterData != null && !defUnit.monsterData.isRageText)
            {
                var hpRate1 = tmpHp / (float)defUnit.maxHp * 100;
                var hpRate2 = defUnit.hp / (float)defUnit.maxHp * 100;
                var isRate = MathUtils.randomRange2(1, 100) <= GConstant.talkProbability;
                if (hpRate1 > GConstant.TalkHp && hpRate2 <= GConstant.TalkHp && isRate)
                {
                    defUnit.monsterData.isRageText = true;
                    
                    DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                    {
                        type = Battle2SceneType.showRageText,
                        serialId = defUnit.unitSerialId, 
                        unitId = defUnit.unitId,
                        isStation = false,
                    });
                }
            }
        }
        // 伤害统计
        var tmpDamageVal = MathF.Abs(damageVal);
        if (tmpDamageVal > 0)
        {
            updateDamageStat(atkUnit, tmpDamageVal);
        }
        
        itemData.atkCb?.Invoke();
    }
    
    /// <summary>
    /// 死亡
    /// </summary>
    /// <param name="defUnit"></param>
    public void handleDie(BaseUnit defUnit)
    {
        defUnit.isEntry = false;
        defUnit.canDestroy = true;

        if (defUnit.isMonster)
        {
            DYBattleData.shareData().monsterNum -= 1;
            if (DYBattleData.shareData().monsterNum < 0)
            {
                DYBattleData.shareData().monsterNum = 0;
            }
            
            DYBattleData.shareData().killMonsterNum += 1;
            
            // 刷新经验
            BattleDataUtil.updateBattleExpData(defUnit.exp);
            DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
            {
                type = Battle2SceneType.refreshExp,
            });
                
            // 刷新怪物数量
            DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
            {
                type = Battle2SceneType.refreshMonsterNum,
            });

            // 灵魂球
            if (defUnit.soulNum > 0)
            {
                DYBattleData.shareData().soulBallNum += defUnit.soulNum;
                DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                {
                    type = Battle2SceneType.refreshRes,
                });
            }

            // 如果怪物身上有命中特效，需要清除
            if (defUnit.monsterData.bulletHitEffectSerialId > 0)
            {
                BattleUnitUtils.destoryBulletHitEffect(defUnit.monsterData.bulletHitEffectSerialId);
                defUnit.monsterData.bulletHitEffectSerialId = 0;
            }
            defUnit.hideBuffEffect(defUnit.monsterData.dizzinessEffectSerialId);
            defUnit.hideBxFireBuff();
        }
    }

    /// <summary>
    /// 复活杀怪
    /// </summary>
    public void handleReliveKillMonster(BaseUnit defUnit)
    {
        defUnit.isEntry = false;
        defUnit.canDestroy = true;

        if (defUnit.isMonster)
        {
            DYBattleData.shareData().monsterNum -= 1;
            if (DYBattleData.shareData().monsterNum < 0)
            {
                DYBattleData.shareData().monsterNum = 0;
            }
            
            DYBattleData.shareData().killMonsterNum += 1;
                
            // 刷新怪物数量
            DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
            {
                type = Battle2SceneType.refreshMonsterNum,
            });
            defUnit.hideBuffEffect(defUnit.monsterData.dizzinessEffectSerialId);
            defUnit.hideBxFireBuff();
        }
    }
    
    /// <summary>
    /// 伤害统计
    /// </summary>
    /// <param name="sourceUnit"></param>
    /// <param name="damageVal"></param>
    public void updateDamageStat(BaseUnit sourceUnit, float damageVal)
    {
        if (sourceUnit == null || sourceUnit.damageNpcId == 0 ||
            (sourceUnit.npcType != NPCType.hero && sourceUnit.npcType != NPCType.turret))
        {
            return;
        }

        var npcId = sourceUnit.damageNpcId;
        if (!DYBattleData.shareData().statMap.tryGetValue(npcId, out var statItem))
        {
            statItem = new BattleDamageStatItem()
            {
                npcId = npcId,
                val = 0
            };
        }
        statItem.val += damageVal;
        DYBattleData.shareData().statMap[npcId] = statItem;
    }

    /// <summary>
    /// 添加伤害
    /// </summary>
    /// <param name="itemData"></param>
    public void addDamage(DamageItemData itemData)
    {
        if (itemData.atkUnit == null || itemData.defUnit == null)
        {
            return;
        }

        if (itemData.atkUnit.isDie || itemData.defUnit.isDie)
        {
            return;
        }
        
        itemList.add(itemData);
    }

    /// <summary>
    /// 吞噬死亡
    /// </summary>
    /// <param name="defUnit"></param>
    public void handleEatDie(BaseUnit defUnit)
    {
        defUnit.isEntry = false;

        if (defUnit.isMonster)
        {
            DYBattleData.shareData().monsterNum -= 1;
            if (DYBattleData.shareData().monsterNum < 0)
            {
                DYBattleData.shareData().monsterNum = 0;
            }
            
            DYBattleData.shareData().killMonsterNum += 1;
            
            // 刷新经验
            BattleDataUtil.updateBattleExpData(defUnit.exp);
            DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
            {
                type = Battle2SceneType.refreshExp,
            });
                
            // 刷新怪物数量
            DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
            {
                type = Battle2SceneType.refreshMonsterNum,
            });
            
            defUnit.hideBuffEffect(defUnit.monsterData.dizzinessEffectSerialId);
            defUnit.hideBxFireBuff();
        }
    }
    
    /// <summary>
    /// 添加吞噬单位
    /// </summary>
    /// <param name="eatUnit"></param>
    public void addEatUnit(BaseUnit unit, BaseUnit eatUnit)
    {
        handleEatDie(eatUnit);
        updateDamageStat(unit, eatUnit.hp);
        eatUnit.canDestroy = false;
    }

    /// <summary>
    /// 吞噬攻击结束
    /// </summary>
    /// <param name="eatUnit"></param>
    public void eatAtkOver(BaseUnit eatUnit)
    {
        DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
        {
            type = Battle2SceneType.beAtk,
            serialId = eatUnit.unitSerialId,
            curHp = 0,
            val = 0,
            isDie = true,
            soulNum = eatUnit.soulNum,
            isEat = true,
        });
    }
    
    /// <summary>
    /// 吞噬结束
    /// </summary>
    /// <param name="eatUnit"></param>
    public void eatOver(BaseUnit unit, BaseUnit eatUnit)
    {
        // 灵魂球
        var soulNum = eatUnit.soulNum + 1;
        
        DYBattleData.shareData().soulBallNum += soulNum;
        DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
        {
            type = Battle2SceneType.refreshRes,
        });
        
        eatUnit.canDestroy = true;
        DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
        {
            type = Battle2SceneType.showSoulNum,
            pos = unit.turretBxgGoldPos,
            soulNum = soulNum,
            serialId = unit.unitSerialId,
        });
    }
}