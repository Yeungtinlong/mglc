using System.Collections.Generic;
using ShineEngine;
using UnityEngine;

/// <summary>
/// 技能
/// </summary>
public partial class BaseUnit
{
    // 技能
    public List<UnitSkillObj> skillObjList = new List<UnitSkillObj>();
    
    /// <summary>
    /// 学习技能
    /// </summary>
    /// <param name="param"></param>
    public void learnHeroSkill(SkillLearnParam param)
    {
        var skillId = param.skillId;
        GBattleSkillConfig skillConfig = GBattleSkillConfig.getG(skillId);
        if (skillConfig == null)
        {
            Ctrl.errorLog("找不到 GBattleSkillConfig 配置 key:" + skillId);
            return;
        }

        var skillObj = new UnitSkillObj();
        skillObj.unit = this;
        skillObj.skillConfig = skillConfig;
        skillObj.cooldown = skillConfig.coolTime;
        
        // 技能发射器
        if (skillConfig.emiter > 0)
        {
            if (param.firePosArr.Length > 1 && isTurret)
            {
                var emiterArr = new BaseEmiter[param.firePosArr.Length];
                for (int i = 0; i < param.firePosArr.Length; i++)
                {
                    var emiter = EmiterManager.createEmiter(skillConfig.emiter);
                    emiter.unit = this;
                    emiter.firePos = param.firePosArr[i];
                    emiter.bulletPos = param.bulletPosArr[i];
                    emiter.bulletId = skillConfig.bullet;
                    emiter.moveSpeed = GBattleBulletConfig.getG(skillConfig.bullet).speed;
                    emiter.skillObj = skillObj;
                    emiter.atkRate = skillConfig.physics;
                    emiter.emitIndex = i;
                    emiterArr[i] = emiter;
                }
                skillObj.emiterArr = emiterArr;
            }
            else
            {
                var emiter = EmiterManager.createEmiter(skillConfig.emiter);
                emiter.unit = this;
                emiter.firePos = param.firePosArr[0];
                emiter.bulletPos = param.bulletPosArr[0];
                emiter.bulletId = skillConfig.bullet;
                emiter.moveSpeed = GBattleBulletConfig.getG(skillConfig.bullet).speed;
                emiter.skillObj = skillObj;
                emiter.atkRate = skillConfig.physics;
                skillObj.emiter = emiter;
            }
        }

        var damageType = BattleDamageType.none;
        
        // 技能类型
        if (skillConfig.skillDescribe.Equals("pugong"))
        {
            skillObj.skillType = EnumBattleSkillType.pg;
            damageType = BattleDamageType.pg;
            skillObj.pgOverCb = () => {
                if (heroData != null)
                {
                    if (!heroData.isBdCasting() && !heroData.isDzCasting())
                    {
                        playIdleAni();    
                    }
                    
                    heroData.pgAtkCount += 1;
                    heroData.pgCastTime = 0;
                }

                pgCastOver();
            };
        }
        else if (skillConfig.skillDescribe.Equals("beidong"))
        {
            skillObj.skillType = EnumBattleSkillType.bd;
            damageType = BattleDamageType.bd;
            if (skillConfig.conditionIdArr.Length >= 2)
            {
                skillObj.bdCastCount = skillConfig.conditionIdArr[1];
            }
            skillObj.bdOverCb = () => {
                if (heroData != null)
                {
                    if (!heroData.isDzCasting())
                    {
                        playIdleAni();    
                    }
                    heroData.bdCastTime = 0;
                }
            };
        }
        else if (skillConfig.skillDescribe.Equals("dazhao"))
        {
            skillObj.skillType = EnumBattleSkillType.dz;
            damageType = BattleDamageType.dz;
            skillObj.dzOverCb = () => {
                if (heroData != null)
                {
                    playIdleAni();
                    heroData.dzCastTime = 0;
                }
            };
        }

        if (skillObj.emiter != null)
        {
            skillObj.emiter.damageType = damageType;
        }
        if (skillObj.emiterArr != null)
        {
            foreach (var emiter in skillObj.emiterArr)
            {
                emiter.damageType = damageType;
            }
        }

        if (isHero && skillObj.emiter != null)
        {
            if (skillObj.isPg())
            {
                skillObj.emiter.firePos = param.firePosArr[0];
                skillObj.emiter.bulletPos = param.bulletPosArr[0];
            }
            else if (skillObj.isBd())
            {
                skillObj.emiter.firePos = param.firePosArr[1];
                skillObj.emiter.bulletPos = param.bulletPosArr[1];
            }
            else if (skillObj.isDz())
            {
                skillObj.emiter.firePos = param.firePosArr[2];
                skillObj.emiter.bulletPos = param.bulletPosArr[2];
            }
        }
        
        // 笔仙
        if (isTurretBx && skillObj.emiter != null)
        {
            var turretConfig = GTurretConfig.getG(unitId);
            var emiter = skillObj.emiter as RotateEmiter;
            var emiterConfig = GBattleEmiterConfig.getG(emiter.id);
            emiter.range = turretConfig.range;
            emiter.rotateSpeed = 360 / emiterConfig.rotational;
        }
        
        skillObjList.Add(skillObj);
    }

    /// <summary>
    /// 子弹命中技能效果
    /// </summary>
    /// <param name="skillId"></param>
    public void learnHeroBulletHitSkill(int skillId)
    {
        GBattleSkillConfig skillConfig = GBattleSkillConfig.getG(skillId);
        if (skillConfig == null)
        {
            Ctrl.errorLog("找不到 GBattleSkillConfig 配置 key:" + skillId);
            return;
        }

        var skillObj = new UnitSkillObj();
        skillObj.skillConfig = skillConfig;
        skillObj.cooldown = skillConfig.coolTime;
        if (skillConfig.emiter > 0)
        {
            var emiter = EmiterManager.createEmiter(skillConfig.emiter);
            emiter.unit = this;
            emiter.atkRate = skillConfig.physics;
            skillObj.emiter = emiter;
        }

        var damageType = BattleDamageType.none;
        
        // 技能类型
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

        if (heroData != null)
        {
            heroData.hitSkillObj = skillObj;
        }
    }

    /// <summary>
    /// 学习一个技能
    /// </summary>
    /// <param name="skillId"></param>
    /// <returns></returns>
    public UnitSkillObj learnBaseSkillObj(int skillId)
    {
        GBattleSkillConfig skillConfig = GBattleSkillConfig.getG(skillId);
        if (skillConfig == null)
        {
            Ctrl.errorLog("找不到 GBattleSkillConfig 配置 key:" + skillId);
            return null;
        }

        var skillObj = new UnitSkillObj();
        skillObj.skillConfig = skillConfig;
        skillObj.cooldown = skillConfig.coolTime;
        if (skillConfig.emiter > 0)
        {
            var emiter = EmiterManager.createEmiter(skillConfig.emiter);
            emiter.unit = this;
            emiter.atkRate = skillConfig.physics;
            emiter.skillObj = skillObj;
            skillObj.emiter = emiter;
        }

        var damageType = BattleDamageType.none;
        
        // 技能类型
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
    /// 技能帧更新
    /// </summary>
    /// <param name="delay"></param>
    public void skillUpdate(float delay)
    {
        var timePass = delay;
        //技能冷却时间
        foreach (var skillObj in skillObjList)
        {
            // if (skillObj.unit.isHero || (skillObj.unit.isTurret && skillObj.unit.unitId != 3))
            // {
            //     continue;
            // }

            // 普攻
            if (skillObj.isPg())
            {
                pgSkillCast(skillObj, timePass);
            }
            else if (skillObj.isBd()) // 被动
            {
                bdSkillCast(skillObj, timePass);
            }
            else if (skillObj.isDz()) // 大招
            {
                dzSkillCast(skillObj, timePass);
            }

            if (skillObj.emiter != null)
            {
                skillObj.emiter.update(timePass);
            }
            else if (skillObj.emiterArr != null)
            {
                foreach (var emiter in skillObj.emiterArr)
                {
                    emiter.update(timePass);
                }
            }
        }
        
        if (heroData != null && heroData.hitSkillObj != null)
        {
            heroData.hitSkillObj.emiter?.update(timePass);
        }

        // 鬼脸
        if (glUnitData != null)
        {
            foreach (var skillObj in glUnitData.hitSkillObjList)
            {
                skillObj?.emiter?.update(timePass);
            }
        }
        
        turretSkillUpdate(delay);
    }

    /// <summary>
    /// 普通技能释放
    /// </summary>
    /// <param name="skillObj"></param>
    /// <param name="delay"></param>
    public void pgSkillCast(UnitSkillObj skillObj, float delay)
    {
        if (skillObj.unit.isTurretBx)
        {
            return;
        }
        
        var timePass = delay;
        if (skillObj.cooldown > 0)
        {
            if (heroData != null && heroData.pedestalSpeedVal > 0)
            {
                timePass *= (1 + heroData.pedestalSpeedVal);
            }
            
            // 被动/大招释放中，CD不走
            var isCd = heroData == null || (!heroData.isBdCasting() && !heroData.isDzCasting());
            
            // 宝箱鬼可以吞噬
            if (isCd && bxgUnitData != null)
            {
                isCd = bxgUnitData.isCanEat() && !bxgUnitData.isEgtxCasting();
            }

            // 鬼蛛巢穴
            if (isCd && gzcxUnitData != null)
            {
                isCd = !gzcxUnitData.isCqjdCasting();
            }
            
            if (isCd)
            {
                skillObj.cooldown -= timePass;    
            }
        }   
        
        if (skillObj.cooldown <= 0)
        {
            // 宝箱鬼不能释放普攻
            if (bxgUnitData != null && (!bxgUnitData.isCanEat() || bxgUnitData.isEgtxCasting() || bxgUnitData.isTuAniing()))
            {
                return;
            }

            // 鬼蛛巢穴成群结队是否释放中
            if (gzcxUnitData != null && gzcxUnitData.isCqjdCasting())
            {
                return;
            }
            
            skillObj.cooldown = skillObj.skillConfig.coolTime;

            if (skillObj.emiter != null)
            {
                var targetList = findTarget(new BattleFindTargetParam()
                {
                    findTargetType = skillObj.skillConfig.targeting,
                    emiter = skillObj.emiter,
                    count = GBattleEmiterConfig.getG(skillObj.emiter.id).num + bulletNum,
                });
                if (targetList.Count == 0)
                {
                    return;
                }
                skillObj.emiter.targetUnitList = targetList;
                heroData.pgCastTime = Time.time;
                skillCast(skillObj);
            }
            else if (skillObj.emiterArr != null)
            {
                var flag = false;
                foreach (var emiter in skillObj.emiterArr)
                {
                    var targetList = findTarget(new BattleFindTargetParam()
                    {
                        findTargetType = skillObj.skillConfig.targeting,
                        emiter = emiter,
                    });
                    if (targetList.Count == 0)
                    {
                        continue;
                    }

                    flag = true;
                    emiter.targetUnitList = targetList;
                }
                if (flag)
                {
                    skillCast(skillObj);
                }
            }
        }
    }

    /// <summary>
    /// 被动技能
    /// </summary>
    /// <param name="skillObj"></param>
    /// <param name="delay"></param>
    public void bdSkillCast(UnitSkillObj skillObj, float delay)
    {
        // 先检查是否满足释放条件
        if (heroData != null && heroData.pgAtkCount >= skillObj.bdCastCount)
        {
            var targetList = findTarget(new BattleFindTargetParam()
            {
                findTargetType = skillObj.skillConfig.targeting,
                emiter = skillObj.emiter,
            });
            
            if (targetList.Count == 0)
            {
                return;
            }
                    
            if (skillObj.emiter != null)
            {
                skillObj.emiter.targetUnitList = targetList;    
            }
            else if (skillObj.emiterArr != null)
            {
                foreach (var emiter in skillObj.emiterArr)
                {
                    emiter.targetUnitList = targetList;
                }
            }
                    
            skillCast(skillObj);
            if (heroData != null)
            {
                heroData.bdCastTime = Time.time;
                heroData.pgAtkCount = 0;
            }
            skillObj.isManual = false;
        }
    }
    
    /// <summary>
    /// 大招技能
    /// </summary>
    /// <param name="skillObj"></param>
    /// <param name="delay"></param>
    public void dzSkillCast(UnitSkillObj skillObj, float delay)
    {
        // 先检查是否满足释放条件
        if (isHero)
        {
            // 自动释放
            if (skillObj.autoCast)
            {
                if (heroData != null && heroData.isCanCastDz() && skillObj.isCanCast())
                {
                    var targetList = findTarget(new BattleFindTargetParam()
                    {
                        findTargetType = skillObj.skillConfig.targeting,
                        emiter = skillObj.emiter,
                    });
                    if (targetList.Count == 0)
                    {
                        return;
                    }
                    
                    heroData.resetRageVal();
                    DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                    {
                        type = Battle2SceneType.refreshHeroSkill,
                        id = unitId,
                        intVal = heroData.rageVal,
                    });
                    
                    // 检查被动
                    checkBdSkill();
                    
                    if (skillObj.emiter != null)
                    {
                        skillObj.emiter.targetUnitList = targetList;    
                    }
                    else if (skillObj.emiterArr != null)
                    {
                        foreach (var emiter in skillObj.emiterArr)
                        {
                            emiter.targetUnitList = targetList;
                        }
                    }
                    
                    skillCast(skillObj);
                    skillObj.isManual = false;
                    if (heroData != null)
                    {
                        heroData.dzCastTime = Time.time;
                    }
                }
            }
            else
            {
                if (skillObj.isCanCast())
                {
                    skillCast(skillObj);
                    skillObj.isManual = false;
                    if (heroData != null)
                    {
                        heroData.dzCastTime = Time.time;
                    }
                }
            }
        }    
    }
    
    /// <summary>
    /// 释放大招需要检查被动是否释放中，如果释放中需要中断
    /// </summary>
    public void checkBdSkill()
    {
    }
    
    /// <summary>
    /// 技能释放
    /// </summary>
    /// <param name="skillObj"></param>
    public void skillCast(UnitSkillObj skillObj)
    { 
        if (skillObj.emiter != null)
        {
            skillObj.emiter.resetData();
            
            // 播放技能动画
            DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
            {
                type = Battle2SceneType.playUnitSkillAni,
                serialId = unitSerialId,
                skillType = skillObj.skillType,
                npcType = npcType,
            });
        }
        else if (skillObj.emiterArr != null)
        {
            for (int i = 0; i < skillObj.emiterArr.Length; i++)
            {
                skillObj.emiterArr[i].resetData();
                
                if (i == 0)
                {
                    DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                    {
                        type = Battle2SceneType.playUnitSkillAni,
                        serialId = unitSerialId,
                        skillType = skillObj.skillType,
                        npcType = npcType,
                    });
                }
            }
        }
    }

    /// <summary>
    /// 手动释放大招技能
    /// </summary>
    /// <param name="param"></param>
    public void manualDzSkillCast(Scene2BattleParam param)
    {
        foreach (var skillObj in skillObjList)
        {
            if (skillObj.isDz())
            {
                skillObj.isManual = true;
                break;
            }
        }
    }

    /// <summary>
    /// 设置技能大招是否自动释放
    /// </summary>
    /// <param name="autoCast"></param>
    public void setSkillDzAutoCast(bool autoCast)
    {
        foreach (var skillObj in skillObjList)
        {
            if (skillObj.isDz())
            {
                skillObj.autoCast = autoCast;
            }
        }
    }
    
    /// <summary>
    /// 播放休闲动作
    /// </summary>
    public void playIdleAni()
    {
        if (isTurretBxg && !bxgUnitData.isCanEat())
        {
            DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
            {
                type = Battle2SceneType.turretPlayIdleRedAni,
                serialId = unitSerialId,
            });
            return;
        }
        
        // 播放技能动画
        DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
        {
            type = Battle2SceneType.playUnitSkillAni,
            serialId = unitSerialId,
            skillType = EnumBattleSkillType.idle,
            npcType = npcType,
        });
    }

    /// <summary>
    /// 播放普攻技能
    /// </summary>
    public void playPgAtkAni()
    {
        DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
        {
            type = Battle2SceneType.playUnitSkillAni,
            serialId = unitSerialId,
            skillType = EnumBattleSkillType.pg,
            npcType = npcType,
        });
    }
    
    /// <summary>
    /// 普攻释放完成
    /// </summary>
    public void pgCastOver()
    {
        if (isTurretGxn) 
        {
            var bulletEffectSerialId = skillObjList[0].emiter.bulletEffectSerialId;
            if (bulletEffectSerialId > 0)
            {
                DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                {
                    type = Battle2SceneType.destroyBulletEffect,
                    bulletEffectSerialId = bulletEffectSerialId,
                });
            }
        }
    }

    /// <summary>
    /// 普攻技能
    /// </summary>
    /// <returns></returns>
    public UnitSkillObj getPgSkillObj()
    {
        foreach (var skillObj in skillObjList)
        {
            if (skillObj.isPg())
            {
                return skillObj;
            }
        }
        return null;
    }
}