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
        if (skillConfig.emiter > 0)
        {
            var emiter = EmiterManager.createEmiter(skillConfig.emiter);
            emiter.unit = this;
            emiter.firePos = param.firePosArr[0];
            emiter.bulletId = skillConfig.bullet;
            emiter.moveSpeed = GBattleBulletConfig.getG(skillConfig.bullet).speed;
            emiter.skillObj = skillObj;
            emiter.atkRate = skillConfig.physics;
            skillObj.emiter = emiter;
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
                }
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
    /// 技能帧更新
    /// </summary>
    /// <param name="delay"></param>
    public void skillUpdate(float delay)
    {
        var timePass = delay;
        //技能冷却时间
        foreach (var skillObj in skillObjList)
        {
            if (skillObj.unit.unitId == 1 || skillObj.isPg())
            {
                continue;
            }
            
            // 普攻
            if (skillObj.isPg())
            {
                if (skillObj.cooldown > 0)
                {
                    // 被动/大招释放中，CD不走
                    if (heroData == null || (!heroData.isBdCasting() && !heroData.isDzCasting()))
                    {
                        skillObj.cooldown -= timePass;    
                    }
                }    
                if (skillObj.cooldown <= 0)
                {
                    skillObj.cooldown = skillObj.skillConfig.coolTime;
                    var targetList = findTarget(new BattleFindTargetParam()
                    {
                        findTargetType = skillObj.skillConfig.targeting,
                        emiter = skillObj.emiter,
                    });
                    if (targetList.Count == 0)
                    {
                        continue;
                    }
                    
                    skillObj.emiter.targetUnitList = targetList;
                    skillCast(skillObj);
                }
            }
            else if (skillObj.isBd()) // 被动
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
                        continue;
                    }
                    
                    skillObj.emiter.targetUnitList = targetList;
                    
                    skillCast(skillObj);
                    if (heroData != null)
                    {
                        heroData.bdCastTime = Time.time;
                        heroData.pgAtkCount = 0;
                    }
                    skillObj.isManual = false;
                }
            }
            else if (skillObj.isDz()) // 大招
            {
                // 先检查是否满足释放条件
                if (isHero)
                {
                    // 自动释放
                    if (skillObj.autoCast)
                    {
                        if (heroData != null && heroData.isCanCastDz() && skillObj.isCanCast())
                        {
                            var targeList = findTarget(new BattleFindTargetParam()
                            {
                                findTargetType = skillObj.skillConfig.targeting,
                                emiter = skillObj.emiter,
                            });
                            if (targeList.Count == 0)
                            {
                                continue;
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
                            
                            skillObj.emiter.targetUnitList = targeList;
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

            if (skillObj.emiter != null)
            {
                skillObj.emiter.update(timePass);
            }
        }
        
        if (heroData != null)
        {
            heroData.hitSkillObj?.emiter?.update(timePass);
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
        // 播放技能动画
        DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
        {
            type = Battle2SceneType.playUnitSkillAni,
            serialId = unitSerialId,
            skillType = EnumBattleSkillType.idle,
            npcType = npcType,
        });
    }
}