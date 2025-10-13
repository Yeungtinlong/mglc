using UnityEngine;

/// <summary>
/// 怪物战斗单位
/// </summary>
public partial class BattleMonsterUnitManager : BattleUnitManager
{
    public override void onUpdate(float delay)
    {
        base.onUpdate(delay);

        entryUpdate(delay);
    }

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
        
        BaseUnit unit = BattleManager.instance.unitPoolMgr.getBaseUnit();
        unit.dynamicData = new DynamicUnitData();
        unit.posParam = unitParam.posParam;
        unit.posVec = unitParam.posParam.pos;
        unit.targetParam = unitParam.targetPosParam;
        unit.isEntry = unitParam.posParam.isEntryTrain;
        unit.rageState = 0;
        unit.isCanMove = false;
        unit.monsterData = new MonsterUnitData();
        
        UnitProperty unitProperty = new UnitProperty();
        unitProperty.npcType = NPCType.monster;
        unitProperty.id = unitParam.unitId;
        unitProperty.moveSpeed = unitParam.moveSpeed;
        unitProperty.stationMoveSpeed = unitParam.stationMoveSpeed;
        unitProperty.resourece = new UnitResource((int)pkg[GAttributeType.Hp]);
        unitProperty.pkg = pkg;
        
        unit.unitProperty = unitProperty;

        unitMap.Add(unit.unitSerialId, unit);
        
        return unit;
    }

    /// <summary>
    /// 设置怪物可移动
    /// </summary>
    public void setMonsterCanMove()
    {
        foreach (var kv in unitMap)
        {
            kv.Value.isCanMove = true;
        }
    }

    public override void clear()
    {
        base.clear();

        entryClear();
    }
}