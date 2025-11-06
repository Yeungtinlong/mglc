using ShineEngine;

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
        if (cardConfig.turret == TurretType.kbjqr) // 恐怖机器人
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
    }

    /// <summary>
    /// 恐怖机器人学习技能
    /// </summary>
    /// <param name="unit"></param>
    /// <param name="skillId"></param>
    public static void turretKbjqrLearnCardSkill(BaseUnit unit, int skillId)
    {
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
        else if (skillId == SkillIdType.skill21301)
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
                unit.bxgUnitData.ksydSkillOver();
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
}