public partial class BattleUnitUtils
{
    /// <summary>
    /// 炮台使用卡牌能力
    /// </summary>
    /// <param name="cardId"></param>
    public static void turretCardUse(int cardId)
    {
        var cardConfig = GCardConfig.getG(cardId);

        foreach (var kv in BattleManager.instance.heroUnitManager.unitMap)
        {
            var unit = kv.Value;
            if (unit.npcType == NPCType.turret && cardConfig.turret == unit.unitId)
            {
                if (cardConfig.skillId > 0)
                {
                    turretLearnSkill(unit, cardConfig);
                }
            }
        }
    }

    /// <summary>
    /// 炮台学习技能
    /// </summary>
    /// <param name="unit"></param>
    /// <param name="cardConfig"></param>
    public static void turretLearnSkill(BaseUnit unit, GCardConfig cardConfig)
    {
        var skillId = cardConfig.skillId;
        var skillObj = getTurretLearnSkillObj(skillId);
        if (skillObj == null)
        {
            return;
        }

        skillObj.unit = unit;
        skillObj.emiter.unit = unit;
        if (cardConfig.turret == TurretType.kbjqr)
        {
            turretKbjqrLearnSkill(unit, skillObj);
        }
    }

    /// <summary>
    /// 恐怖机器人学习技能
    /// </summary>
    /// <param name="unit"></param>
    /// <param name="skillObj"></param>
    public static void turretKbjqrLearnSkill(BaseUnit unit, UnitSkillObj skillObj)
    {
        var skillId = skillObj.skillConfig.id;
        if (skillId == SkillIdType.skill21201)
        {
            unit.kbjqrUnitData.flSkillObj = skillObj;
        }
        else if (skillId == SkillIdType.skill21301)
        {
            unit.kbjqrUnitData.kbSkillObj = skillObj;
        }
    }

    /// <summary>
    /// 炮台学习技能
    /// </summary>
    /// <param name="skillId"></param>
    public static UnitSkillObj getTurretLearnSkillObj(int skillId)
    {
        GBattleSkillConfig skillConfig = GBattleSkillConfig.getG(skillId);
        if (skillConfig == null)
        {
            return null;
        }
    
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
}