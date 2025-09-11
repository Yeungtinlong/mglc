using System.Collections.Generic;

/// <summary>
/// 英雄战斗单位
/// </summary>
public class BattleHeroUnitManager : BattleUnitManager
{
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
        unit.unitObj = unitParam.unitObj;
        unit.emiter = unitParam.unitObj.GetComponent<BaseEmiter>();
        
        UnitProperty unitProperty = new UnitProperty();
        unitProperty.npcType = NPCType.hero;
        unitProperty.id = unitParam.unitId;
        unitProperty.pkg = pkg;
        unitProperty.resourece = new UnitResource((int)pkg[GAttributeType.Hp]);
        
        unit.unitProperty = unitProperty;

        unitMap.Add(unit.unitSerialId, unit);
        
        return unit;
    }
}