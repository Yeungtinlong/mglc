using System;
using UnityEngine;

/// <summary>
/// 场景2战斗逻辑的交互
/// </summary>
public partial class BattleManager
{
    // 场景2战斗
    public Action<Scene2BattleParam> scene2BattleAction => handleScene2Battle;
    
    /// <summary>
    /// 处理场景2战斗
    /// </summary>
    /// <param name="param"></param>
    public void handleScene2Battle(Scene2BattleParam param)
    {
        if (param.type == Scene2BattleType.createTurret) // 建造炮台
        {
            createTurret(param);
        }
        else if (param.type == Scene2BattleType.pathPos) // 设置路径点
        {
            pathPos(param);
        }
        else if (param.type == Scene2BattleType.pauseBattle) // 暂停战斗
        {
            battleHandle.stateHelper.alterState(EnumSysBattleState.pauseBattle);
        }
        else if (param.type == Scene2BattleType.continueBattle) // 继续战斗
        {
            battleHandle.stateHelper.alterState(EnumSysBattleState.inBattle);
        }
        else if (param.type == Scene2BattleType.exitBattle) // 退出战斗
        {
        }
        else if (param.type == Scene2BattleType.startBattle) // 开始战斗
        {
            startBattle(param);
        }
        else if (param.type == Scene2BattleType.helperState) // 状态机状态
        {
            helperState(param);
        }
        else if (param.type == Scene2BattleType.createHero) // 创建英雄
        {
            createHero(param);
        }
        else if (param.type == Scene2BattleType.setUnitShape) // 设置单位形状
        {
            setUnitShape(param);
        }
        else if (param.type == Scene2BattleType.setBulletShape) // 设置子弹形状
        {
            setBulletShape(param);
        }
        else if (param.type == Scene2BattleType.heroCastSkill) // 英雄释放技能
        {
            heroCastSkill(param);
        }
        else if (param.type == Scene2BattleType.rageOver) // 惊吓完成
        {
            rageOver(param);
        }
        else if (param.type == Scene2BattleType.trainStopOver) // 火车完全停下
        {
            trainStopOver(param);
        }
        else if (param.type == Scene2BattleType.monsterSpawnPos) // 怪物生成点
        {
            monsterSpawnPos(param);
        }
        else if (param.type == Scene2BattleType.skillAutoCast) // 技能自动释放
        {
            skillAutoCast(param);
        }
        else if (param.type == Scene2BattleType.selectCardUse) // 使用卡牌buff
        {
            handleSelectCardUse(param);
        }
    }

    /// <summary>
    /// 建造炮台
    /// </summary>
    /// <param name="param"></param>
    public void createTurret(Scene2BattleParam param)
    {
        var baseUnit = BattleUnitUtils.createTurretBattleUnit(new CreateTurretParam()
        {
            id = param.turretId,
            turretType = param.turretType,
            firePosArr = param.firePosArr,
            bulletPosArr = param.bulletPosArr,
            pos = param.pos,
            cardId = param.cardId,
            turretBxgGoldPos = param.turretBxgGoldPos,
        });
        param.unit = baseUnit;
    }
    
    /// <summary>
    /// 设置路径点
    /// </summary>
    /// <param name="param"></param>
    public void pathPos(Scene2BattleParam param)
    {
        instance.battleDataManager.pathList = param.pathList;
    }

    /// <summary>
    /// 开始战斗
    /// </summary>
    /// <param name="param"></param>
    public void startBattle(Scene2BattleParam param)
    {
        battleHandle = new BattleHandle();
        BattleStateHelper stateHelper = new BattleStateHelper(battleHandle);
        stateHelper.addStateEvent(((fromState, toState) =>
        {
            DYBattleData.shareData().sysState = toState;
        }));
        stateHelper.alterState(EnumSysBattleState.init);
    }

    /// <summary>
    /// 切换状态机状态
    /// </summary>
    /// <param name="param"></param>
    public void helperState(Scene2BattleParam param)
    {
        battleHandle.stateHelper.alterState(param.helperState);
    }

    /// <summary>
    /// 创建英雄
    /// </summary>
    /// <param name="param"></param>
    public void createHero(Scene2BattleParam param)
    {
        var unit = BattleUnitUtils.createHeroUnit(new CreateHeroParam()
        {
            heroId = param.heroId,
            pos = param.pos,
            firePosArr = param.firePosArr,
            bulletPosArr = param.bulletPosArr,
        });
        param.unit = unit;
    }

    /// <summary>
    /// 设置怪物形状
    /// </summary>
    /// <param name="param"></param>
    public void setUnitShape(Scene2BattleParam param)
    {
        BaseUnit unit = null;
        if (param.npcType == NPCType.hero)
        {
            unit = instance.heroUnitManager.getUnitBySerialId(param.serialId);
        }
        else if (param.npcType == NPCType.monster)
        {
            unit = instance.monsterUnitManager.getUnitBySerialId(param.serialId);
        }

        if (unit == null)
        {
            return;
        }

        unit.shapeData = param.shapeData;
    }

    /// <summary>
    /// 设置子弹形状
    /// </summary>
    /// <param name="param"></param>
    public void setBulletShape(Scene2BattleParam param)
    {
        if (instance.emiterItemManager.emitItemDict.TryGetValue(param.serialId, out var itemData))
        {
            itemData.shapeData = param.shapeData;
        }
    }
    
    /// <summary>
    /// 英雄技能释放
    /// </summary>
    /// <param name="param"></param>
    public void heroCastSkill(Scene2BattleParam param)
    {
        if (instance.heroUnitManager.heroUnitSerialIdMap.TryGetValue(param.heroId, out var serialId))
        {
            if (instance.heroUnitManager.unitMap.TryGetValue(serialId, out var unit) && unit.heroData != null)
            {
                if (!unit.heroData.isCanCastDz())
                {
                    param.isCanCastSkill = false;
                    param.castSkillTips = "nuqibuzu";
                    return;
                }

                foreach (var skillObj in unit.skillObjList)
                {
                    if (skillObj.isDz())
                    {
                        var targeList = unit.findTarget(new BattleFindTargetParam()
                        {
                            findTargetType = skillObj.skillConfig.targeting,
                            emiter = skillObj.emiter,
                        });
                        if (targeList.Count == 0)
                        {
                            param.isCanCastSkill = false;
                            param.castSkillTips = ConstantUtils.noAtkTargetTxt;;
                            return;
                        }
                        
                        skillObj.emiter.targetUnitList = targeList;
                    }
                }
                
                unit.heroData.resetRageVal();
                DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                {
                    type = Battle2SceneType.refreshHeroSkill,
                    id = unit.unitId,
                    intVal = unit.heroData.rageVal,
                });
                unit.manualDzSkillCast(param);
            }
        }
    }

    /// <summary>
    /// 惊吓完成
    /// </summary>
    /// <param name="param"></param>
    public void rageOver(Scene2BattleParam param)
    {
        if (instance.monsterUnitManager.unitMap.TryGetValue(param.serialId, out var unit))
        {
            unit.rageState = 2;
        }
    }
    
    /// <summary>
    /// 火车完全停下
    /// </summary>
    /// <param name="param"></param>
    public void trainStopOver(Scene2BattleParam param)
    {
    }
    
    /// <summary>
    /// 怪物生成点
    /// </summary>
    /// <param name="param"></param>
    public void monsterSpawnPos(Scene2BattleParam param)
    {
        instance.battleDataManager.preMonsterSpawnPosMap = param.preMonsterSpawnMap;
        instance.battleDataManager.monsterSpawnPosMap = param.monsterSpawnMap;
    }

    /// <summary>
    /// 英雄技能自动释放
    /// </summary>
    /// <param name="param"></param>
    public void skillAutoCast(Scene2BattleParam param)
    {
        foreach (var kv in instance.heroUnitManager.unitMap)
        {
            if (kv.Value.isHero)
            {
                kv.Value.setSkillDzAutoCast(param.isSkillAutoCast);
            }
        }
    }
    
    /// <summary>
    /// 使用卡牌buff
    /// </summary>
    public void handleSelectCardUse(Scene2BattleParam param)
    {
        battleHandle.stateHelper.alterState(EnumSysBattleState.inBattle);
    }
}