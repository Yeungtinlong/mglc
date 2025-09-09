using System;
using UnityEngine;
using Random = UnityEngine.Random;

/// <summary>
/// 机枪发射器
/// </summary>
public class GunEmiter : BaseEmiter
{
    private void Awake()
    {
    }

    public override void emit()
    {
        // 创建发射物
        GameObject obj = BattleObjectPool.instance.getFromPool(prefab);
        // 设置发射物位置
        obj.transform.position = firePos.transform.position;
        
        var monsterArr = BattleManager.instance.GetComponentsInChildren<Monster>();
        if (monsterArr.Length <= 0)
        {
            Debug.Log("未找到怪物信息");
            return;
        }
        
        var targetObj = monsterArr[Random.Range(0, monsterArr.Length)].gameObject;
        var monster = targetObj.GetComponent<Monster>();
        
        var itemData = new EmitItemData()
        {
            itemSerialId = BattleManager.instance.getAndIncrSerialId(),
            itemObj = obj,
            itemPos = obj.transform.position,
            targetUnit = targetObj.GetComponent<BaseUnit>(),
            targetPos = targetObj.transform.position,
            speed = 10F,
        };
        BattleManager.instance.battleDataManager.addEmitItemData(itemData);
        
        obj.GetComponent<Bullet>().targetObj = targetObj;
        obj.GetComponent<Bullet>().speed = 10F;
        obj.GetComponent<Bullet>().maxTime = Time.time + 3;
    }
}