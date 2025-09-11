using System.Collections.Generic;
using UnityEngine;

/// <summary>
/// 怪物生成管理器
/// </summary>
public class BattleMonsterSpawnManager
{
    /// <summary>
    /// 帧刷新
    /// </summary>
    /// <param name="delay"></param>
    public void onUpdate(float delay)
    {
        if (Input.GetKeyDown(KeyCode.A))
        {
            spawnMonster();
        }
    }

    /// <summary>
    /// 生成怪物
    /// </summary>
    public void spawnMonster()
    {
        var unitIdArr = new [] {1001, 1002, 1003, 1004};
        var unitId = unitIdArr[Random.Range(0, unitIdArr.Length)];

        var attrKvList = new List<AttributeKVData>();
        attrKvList.Add(new AttributeKVData() {tag = GAttributeType.Def, value = 5});
        attrKvList.Add(new AttributeKVData() {tag = GAttributeType.Hp, value = 100});
        
        var startPosParam = BattleManager.instance.getStartPosParam(0);
        var startPos = new Vector3(startPosParam.pos.x, startPosParam.pos.y, 0);
        var baseUnit = BattleManager.instance.monsterUnitManager.createMonsterUnit(new CreateBattleUnitParam()
        {
            unitId = 1,
            posParam = startPosParam,
            targetPosParam = BattleManager.instance.getNextPosParam(startPosParam),
            attrKvList = attrKvList,
        });
        
        // 创建怪物对象
        BattleManager.instance.battleSceneEventAction?.Invoke(new BattleSceneEventParam()
        {
            eventType = BattleSceneEventType.createMonster,
            unitId = unitId,
            serialId = baseUnit.unitSerialId,
            pos = startPos,
            maxHp = baseUnit.maxHp,
            curHp = baseUnit.hp,
        });
    }
}