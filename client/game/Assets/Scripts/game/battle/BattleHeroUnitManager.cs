using System.Collections.Generic;

/// <summary>
/// 英雄战斗单位
/// </summary>
public class BattleHeroUnitManager : BattleUnitManager
{
    // 英雄Id 和 唯一标识
    public Dictionary<int, int> heroUnitSerialIdMap = new ();
    
    /// <summary>
    /// 创建一个英雄单位
    /// </summary>
    public BaseUnit createHeroUnit(CreateBattleUnitParam unitParam)
    {
        AttributePackage pkg = new AttributePackage();
        if (unitParam.attrKvList != null)
        {
            foreach (var attributeKvData in unitParam.attrKvList)
            {
                pkg.addAttribute(attributeKvData.tag, attributeKvData.value);
            }
        }
        
        BaseUnit unit = new BaseUnit();
        unit.dynamicData = new DynamicUnitData();
        unit.dynamicData.atkRange = unitParam.atkRange;
        
        // 发射器
        unit.emiterArr = unitParam.emiterArr;
        if (unit.emiterArr != null)
        {
            foreach (var emiter in unit.emiterArr)
            {
                emiter.unit = unit;  
            }    
        }
        
        UnitProperty unitProperty = new UnitProperty();
        unitProperty.npcType = unitParam.npcType;
        unitProperty.id = unitParam.unitId;
        unitProperty.pkg = pkg;
        unitProperty.resourece = new UnitResource((int)pkg[GAttributeType.Hp]);
        unitProperty.npcId = unitParam.npcType * 10000 + unitParam.unitId;
        
        unit.unitProperty = unitProperty;
        unit.posVec = unitParam.pos;
        
        // 技能
        if (unitParam.skillIdList != null)
        {
            foreach (var skillId in unitParam.skillIdList)
            {
                unit.learnHeroSkill(new SkillLearnParam()
                {
                    skillId = skillId,
                    unit = unit,
                    firePosArr = unitParam.firePosArr,
                });
            }
        }
        
        unitMap.Add(unit.unitSerialId, unit);

        // 英雄Id和唯一标识对应关系
        if (NPCType.hero == unitParam.npcType)
        {
            heroUnitSerialIdMap.Add(unitParam.unitId, unit.unitSerialId);
        }
        
        unit.heroData = new HeroUnitData();

        unit.damageData = new UnitDamageData();
        unit.damageData.baseAtkVal = (int)pkg[GAttributeType.Physics];
        unit.damageData.atkVal = unit.damageData.baseAtkVal;
        return unit;
    }

    public override void clear()
    {
        base.clear();
        heroUnitSerialIdMap.Clear();
    }
}