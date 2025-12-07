using UnityEngine;

/// <summary>
/// 怪物战斗单位
/// </summary>
public partial class BattleMonsterUnitManager : BattleUnitManager
{
    // 修正怪物数量
    public float nextFixMonsterTime;
    
    public override void onUpdate(float delay)
    {
        base.onUpdate(delay);

        entryUpdate(delay);

        fixMonsterNum();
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
        
        BaseUnit unit = new BaseUnit();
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

    /// <summary>
    /// 修正怪物数量
    /// </summary>
    /// <param name="isForce">是否强制修正，忽略修正时间</param>
    public void fixMonsterNum(bool isForce = false)
    {
        if (nextFixMonsterTime == 0)
        {
            nextFixMonsterTime = Time.time + 1;
        }

        if (nextFixMonsterTime > Time.time && !isForce)
        {
            return;
        }
        
        nextFixMonsterTime = Time.time + 1;
        var tmpMonsterNum = 0;
        foreach (var kv in unitMap)
        {
            if (kv.Value.isMonsterCanSelect())
            {
                tmpMonsterNum += 1;
            }
        }

        if (tmpMonsterNum != DYBattleData.shareData().monsterNum)
        {
            DYBattleData.shareData().monsterNum = tmpMonsterNum;
            DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
            {
                type = Battle2SceneType.refreshMonsterNum,
            });
        }
    }
    
    public override void clear()
    {
        base.clear();

        entryClear();
    }
}