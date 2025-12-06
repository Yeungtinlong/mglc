using System.Collections.Generic;
using ShineEngine;

public partial class BattleUnitUtils
{
    /// <summary>
    /// 创建炮台战斗单位
    /// </summary>
    /// <param name="param"></param>
    /// <returns></returns>
    public static BaseUnit createTurretBattleUnit(CreateTurretParam param)
    {
        if (param.turretType == TurretType.TestGun)
        {
            return createGunBattleUnit(param);
        }
        
        return newTurretBattleUnit(param);
    }
    
    /// <summary>
    /// 创建炮塔战斗单位
    /// </summary>
    /// <param name="param"></param>
    /// <returns></returns>
    public static BaseUnit newTurretBattleUnit(CreateTurretParam param)
    {
        var turretConfig = GTurretConfig.getG(param.turretType);
        var attrKvList = new List<AttributeKVData>();
        foreach (var attrArr in turretConfig.attribute)
        {
            attrKvList.Add(new AttributeKVData() {tag = attrArr[0], value = attrArr[1]});    
        }
        
        var cardConfig = GCardConfig.getG(param.cardId);
        var skillIdList = new List<int>();
        if (cardConfig.skillId > 0)
        {
            skillIdList.Add(cardConfig.skillId);
        }
        
        // 创建一个战斗单位
        var unit = BattleManager.instance.heroUnitManager.createHeroUnit(new CreateBattleUnitParam()
        {
            unitId = param.turretType,
            attrKvList = attrKvList,
            npcType = NPCType.turret,
            skillIdList = skillIdList,
            firePosArr = param.firePosArr,
            bulletPosArr = param.bulletPosArr,
            pos = param.pos,
            atkRange = turretConfig.range,
        });
        
        unit.firePosArr = param.firePosArr;
        unit.bulletPosArr = param.bulletPosArr;
        unit.turretBxgGoldPos = param.turretBxgGoldPos;
        
        // 炮台基座加成
        var level = DYBattleData.shareData().level;
        if (GLevelPresetConfigEx.presetMap.tryGetValue(level, out var presetMap))
        {
            if (presetMap.tryGetValue(param.id, out var presetConfig))
            {
                var addType = presetConfig.buff[0];
                var addVal = presetConfig.buff[2] / 100F;
                if (addType == 1) // 攻速
                {
                    unit.heroData.pedestalSpeedVal = addVal;
                }
                else if (addType == 2) // 射程
                {
                    unit.heroData.pedetalRangeAddVal = addVal;
                }
                else if (addType == 3) // 伤害
                {
                    unit.heroData.pedestalDamageVal = addVal;
                }
            }
        }

        if (unit.heroData.pedetalRangeAddVal > 0)
        {
            unit.dynamicData.atkRange *= (1 + unit.heroData.pedetalRangeAddVal);
        }
        
        // 恐怖机器人
        if (TurretType.isKbjqr(param.turretType))
        {
            unit.kbjqrUnitData = new TurretKbjqrUnitData();
        }
        else if (param.turretType == TurretType.bxg) // 宝箱鬼
        {
            unit.bxgUnitData = new TurretBxgUnitData();
            if (cardConfig.skillId > 0)
            {
                var skillConfig = GBattleSkillConfig.getG(cardConfig.skillId);
                unit.bxgUnitData.eatCd = skillConfig.digestcd;    
                unit.bxgUnitData.eatMaxNum = skillConfig.digestmax;
                unit.bxgUnitData.unit = unit;
            }
        }
        else if (unit.unitId == TurretType.gzcx) // 鬼蛛巢穴
        {
            unit.gzcxUnitData = new TurretGzcxUnitData();
        }
        else if (unit.unitId == TurretType.bx) // 笔仙(思密达修士)
        {
            unit.bxUnitData = new TurretBxUnitData();
        }

        if (DYBattleData.shareData().cardData.turretItemMap.tryGetValue(unit.unitId, out var turretItemData))
        {
            foreach (var cardId in turretItemData.cardIdList)
            {
                cardAddUse(new CardUseParam()
                {
                    cardId = cardId,
                    isUseBs1 = false,
                    isUseBs2 = false,
                    unit = unit,
                });
            }
        }

        // 笔仙(思密达修士)
        if (unit.unitId == TurretType.bx)
        {
            var emiter = unit.skillObjList[0].emiter as RotateEmiter;
            var emiterConfig = GBattleEmiterConfig.getG(emiter.id);
            emiter.bulletNum = emiterConfig.num + unit.bulletNum;
            if (unit.bulletNum > 0)
            {
                emiter.fireRate /= 2;    
            }
        }
        
        // 不能被攻击的单位
        foreach (var tmpUnitId in turretConfig.untargetable)
        {
            unit.heroData.noAtkUnitMap[tmpUnitId] = true;
        }
        
        return unit;
    }
    
    /// <summary>
    /// 机枪战斗单位
    /// </summary>
    /// <param name="param"></param>
    /// <returns></returns>
    public static BaseUnit createGunBattleUnit(CreateTurretParam param)
    {
        var attrKvList = new List<AttributeKVData>();
        attrKvList.Add(new AttributeKVData() {tag = GAttributeType.Physics, value = 20});
        attrKvList.Add(new AttributeKVData() {tag = GAttributeType.Hp, value = 100});

        SList<BaseEmiter> emiterList = new SList<BaseEmiter>();
        if (param.firePosArr != null)
        {
            foreach (var firePos in param.firePosArr)
            {
                var emiter = new GunEmiter()
                {
                    fireRate = 0.2F,
                    firePos = firePos,
                    bulletId = 1001,
                };
                emiterList.add(emiter);
            }
        }
        
        // 创建一个战斗单位
        var unit = BattleManager.instance.heroUnitManager.createHeroUnit(new CreateBattleUnitParam()
        {
            unitId = 0,
            attrKvList = attrKvList,
            npcType = NPCType.turret,
        });

        return unit;
    }

    /// <summary>
    /// 创建英雄战斗单位
    /// </summary>
    /// <returns></returns>
    public static BaseUnit createHeroUnit(CreateHeroParam param)
    {
        int heroId = param.heroId;
        var tmpHeroItemData = UserSystemUtils.getTmpHeroItemData(heroId);
        
        // 属性
        var attrKvList = new List<AttributeKVData>();
        attrKvList.Add(new AttributeKVData() {tag = GAttributeType.Physics, value = tmpHeroItemData.damageVal});
        
        // 技能Id
        var skillIdList = new List<int>();
        var heroConfig = GHeroConfig.getG(heroId);
        foreach (var baseSkillId in heroConfig.skillId)
        {
            var skillListConfig = GBattleSkillConfigEx.getSkillConfigList(baseSkillId);
            var skillConfig = skillListConfig[0];
            var skillLevel = 0;
            if (skillConfig.skillDescribe.Equals("pugong"))
            {
                skillLevel = tmpHeroItemData.pgLevel;
            }
            else if (skillConfig.skillDescribe.Equals("beidong"))
            {
                skillLevel = tmpHeroItemData.bdLevel;
            }
            else if (skillConfig.skillDescribe.Equals("dazhao"))
            {
                skillLevel = tmpHeroItemData.dzLevel;
            }

            if (skillLevel == 0)
            {
                Ctrl.errorLog("技能配置错误", baseSkillId, skillLevel);
                break;
            }
            var skillId = UserSystemUtils.getSkillId(baseSkillId, skillLevel);
            skillIdList.Add(skillId);
        }
        
        // 创建一个战斗单位
        var unit = BattleManager.instance.heroUnitManager.createHeroUnit(new CreateBattleUnitParam()
        {
            unitId = heroId,
            attrKvList = attrKvList,
            skillIdList = skillIdList,
            pos = param.pos,
            firePosArr = param.firePosArr,
            bulletPosArr = param.bulletPosArr,
            npcType = NPCType.hero,
            atkRange = heroConfig.range,
        });

        unit.firePosArr = param.firePosArr;
        unit.bulletPosArr = param.bulletPosArr;
        
        if (unit.isHeroGl)
        {
            unit.glUnitData = new HeroGlUnitData();
        }
        
        return unit;
    }
    
    /// <summary>
    /// 销毁子弹命中特效
    /// </summary>
    public static void destoryBulletHitEffect(int bulletHitEffectSerialId)
    {
        if (bulletHitEffectSerialId > 0)
        {
            DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
            {
                type = Battle2SceneType.destroyBulletEffect,
                bulletHitEffectSerialId = bulletHitEffectSerialId,
            });
        }
    }
}