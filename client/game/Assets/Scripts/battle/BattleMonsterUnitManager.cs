using UnityEngine;

/// <summary>
/// 怪物战斗单位
/// </summary>
public class BattleMonsterUnitManager : BattleUnitManager
{
    /// <summary>
    /// 创建怪物单位
    /// </summary>
    /// <param name="unitParam"></param>
    public BaseUnit createMonsterUnit(CreateBattleUnitParam unitParam)
    { 
        // 属性包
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
        unit.posParam = unitParam.posParam;
        unit.posVec = unitParam.posParam.pos;
        unit.targetParam = unitParam.targetPosParam;
        
        UnitProperty unitProperty = new UnitProperty();
        unitProperty.npcType = NPCType.monster;
        unitProperty.id = unitParam.unitId;
        unitProperty.moveSpeed = 0.1F;
        unitProperty.resourece = new UnitResource((int)pkg[GAttributeType.Hp]);
        unitProperty.pkg = pkg;
        
        unit.unitProperty = unitProperty;

        unitMap.Add(unit.unitSerialId, unit);
        
        return unit;
    }
}