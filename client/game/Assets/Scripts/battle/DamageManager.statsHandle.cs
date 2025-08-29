using System;
using System.Collections.Generic;
using ShineEngine;

///<summary>
///负责处理游戏中所有的DamageInfo
///</summary>
public partial class DamageManager : IManager
{
    public void handleDamageStat(DamageInfo dInfo, double dVal)
    {
        if (dVal <= 0)
        {
            return;
        }

        // 是否治疗
        bool isHeal = dInfo.isHeal();

        ChaState attackerChaState = dInfo.attacker;
        ChaState defenderChaState = dInfo.defender;

        int targetType = defenderChaState.npcType;
        int origin = dInfo.damageOrigin;
        int skillId = dInfo.damageVal.battleSkillId;
        int equipId = dInfo.damageVal.equipId;
        int stoneId = dInfo.damageVal.stoneId;
        int heal = isHeal ? 1 : 0;
        double val = dInfo.dphResultData.isDodge || dInfo.dphResultData.isDodge ? 0 : dVal;
        int battleSkillId = dInfo.damageVal.battleSkillId;
        int buffId = dInfo.damageVal.buffDamageID;
        
        bool isPetTrigger = false;
        int heroId = 0;

        if (heal == 0) // 伤害
        {
            if (targetType == NPCType.hero) // 承伤
            {
                heroId = defenderChaState.property.id;
                isPetTrigger = attackerChaState.npcType == NPCType.pet;
                if (isPetTrigger)
                {
                    if (battleSkillId > 0)
                    {
                        addDamageTypeVal(heroId, EnumBattleDamageStatsType.bePetSkillDamageType, battleSkillId, val);
                    }
                    else
                    {
                        addBePetDamageVal(heroId, val);
                    }
                }
                else if (battleSkillId > 0)
                {
                    addDamageTypeVal(heroId, EnumBattleDamageStatsType.beSkillDamageType, battleSkillId, val);
                }
                else if (buffId > 0)
                {
                    addDamageTypeVal(heroId, EnumBattleDamageStatsType.beBuffDamageType, buffId, val);
                }
                else if (origin == 0 || origin == DamageOrgin.comboDamage)
                {
                    addBeDamageVal(heroId, val);
                }
                else
                {
                    addOtherBeDamageVal(heroId, val);
                }
            }
            else
            {
                heroId = attackerChaState.property.id;
                isPetTrigger = attackerChaState.npcType == NPCType.pet;
                if (isPetTrigger)
                {
                    heroId = attackerChaState.petParentId;
                    if (battleSkillId > 0)
                    {
                        addDamageTypeVal(heroId, EnumBattleDamageStatsType.petSkillDamageType, battleSkillId, val);
                    }
                    else
                    {
                        addPetDamageVal(heroId, val);
                    }
                }
                else if (battleSkillId > 0)
                {
                    addDamageTypeVal(heroId, EnumBattleDamageStatsType.skillDamageType, battleSkillId, val);
                }
                else if (buffId > 0)
                {
                    addDamageTypeVal(heroId, EnumBattleDamageStatsType.buffDamageType, buffId, val);
                }
                else if (origin == 0 || origin == DamageOrgin.comboDamage)
                {
                    addDamageVal(heroId, val);
                }
                else
                {
                    addOtherDamageVal(heroId, val);
                }
            }
        }
        else if (targetType == NPCType.hero)
        {
            heroId = defenderChaState.property.id;
            isPetTrigger = attackerChaState.npcType == NPCType.pet;
            if (isPetTrigger)
            {
                if (battleSkillId > 0)
                {
                    addDamageTypeVal(heroId, EnumBattleDamageStatsType.petSkillHealType, battleSkillId, val);
                }
                else
                {
                    addBePetDamageVal(heroId,val);
                }
            }
            else if (battleSkillId > 0)
            {
                addDamageTypeVal(heroId, EnumBattleDamageStatsType.skillHealType, battleSkillId, val);
            }
            else if (buffId > 0)
            {
                addDamageTypeVal(heroId, EnumBattleDamageStatsType.buffHealType, buffId, val);
            }
            else
            {
                addOtherHealVal(heroId, val);
            }
        }
    }
    
    public void setBattleTime(int time)
    {
        foreach (var damageStatsData in battleDamageStatsDatas)
        {
            damageStatsData.battleTime = time;
        }
    }
    
    
    public void setBattleTime(int roleId, int time)
    {
        BattleDamageStatsData damageStatsData = getStatsData(roleId);

        damageStatsData.battleTime = time;
    }

    public void addDamageVal(int roleId, double val)
    {
        BattleDamageStatsData damageStatsData = getStatsData(roleId);

        damageStatsData.damageVal += val;
    }

    public void addPetDamageVal(int roleId, double val)
    {
        BattleDamageStatsData damageStatsData = getStatsData(roleId);

        damageStatsData.petDamageVal += val;
    }

    public void addOtherDamageVal(int roleId, double val)
    {
        BattleDamageStatsData damageStatsData = getStatsData(roleId);

        damageStatsData.otherDamageVal += val;
    }

    public void addBeDamageVal(int roleId, double val)
    {
        BattleDamageStatsData damageStatsData = getStatsData(roleId);

        damageStatsData.beDamageVal += val;
    }
    
    public void addBePetDamageVal(int roleId, double val)
    {
        BattleDamageStatsData damageStatsData = getStatsData(roleId);

        damageStatsData.bePetDamageVal += val;
    }

    public void addOtherBeDamageVal(int roleId, double val)
    {
        BattleDamageStatsData damageStatsData = getStatsData(roleId);

        damageStatsData.beOtherDamageVal += val;
    }

    public void addOtherHealVal(int roleId, double val)
    {
        BattleDamageStatsData damageStatsData = getStatsData(roleId);

        damageStatsData.otherHealVal += val;
    }

    public void addDamageTypeVal(int roleId, int type, int id, double val)
    {
        BattleDamageStatsData damageStatsData = getStatsData(roleId);

        if (damageStatsData.damageMap == null)
        {
            damageStatsData.damageMap = new Dictionary<int, Dictionary<int, double>>();
        }

        if (!damageStatsData.damageMap.ContainsKey(type))
        {
            damageStatsData.damageMap.Add(type, new());
        }

        if (!damageStatsData.damageMap[type].ContainsKey(id))
        {
            damageStatsData.damageMap[type].Add(id, val);
            return;
        }

        damageStatsData.damageMap[type][id] += val;
    }

    public BattleDamageStatsData getStatsData(int roleId)
    {
        foreach (var statsData in battleDamageStatsDatas)
        {
            if (statsData.heroId == roleId)
            {
                return statsData;
            }
        }

        BattleDamageStatsData damageStatsData = new BattleDamageStatsData()
        {
            heroId = roleId
        };
        battleDamageStatsDatas.Add(damageStatsData);

        return damageStatsData;
    }
}