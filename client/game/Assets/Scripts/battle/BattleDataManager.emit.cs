using System.Collections.Generic;
using ShineEngine;
using UnityEngine;

/// <summary>
/// 战斗数据
/// </summary>
public partial class BattleDataManager
{
    // 发射数据
    public Dictionary<int, EmitItemData> emitItemDict = new Dictionary<int, EmitItemData>();

    /// <summary>
    /// 添加发射物数据
    /// </summary>
    public void addEmitItemData(EmitItemData itemData)
    {
        emitItemDict.Add(itemData.itemSerialId, itemData);
    }

    /// <summary>
    /// 移除发射物数据
    /// </summary>
    public void removeEmitItemData(EmitItemData itemData)
    {
        if (emitItemDict.ContainsKey(itemData.itemSerialId))
        {
            emitItemDict.Remove(itemData.itemSerialId);    
        }
    }
    
    /// <summary>
    /// 更新发射物位置
    /// </summary>
    /// <param name="delay"></param>
    public void updateEmitPos(float delay)
    {
        foreach (var kv in emitItemDict)
        {
            var itemData = kv.Value;
            if (itemData.itemObj == null || itemData.targetUnit == null || itemData.targetUnit.isDie)
            {
                return;
            }

            if (itemData.targetUnit.unitObj == null)
            {
                return;
            }

            // 发射物位置
            Vector2 pos = itemData.itemPos;
            
            // 目标位置
            var targetPos = itemData.targetUnit.posVec;
            itemData.targetPos = targetPos;
            
            var tmpDir = targetPos - pos;
            var distance = tmpDir.magnitude; // 计算距离
            float moveDistance = itemData.speed * Time.deltaTime;
            if (distance <= moveDistance)
            {
                pos = targetPos;
                Ctrl.log("销毁子弹, 到达攻击目标");
                BattleObjectPool.instance.backToPool(itemData.itemObj);
                
                // 产生伤害
                
            }
            else
            {
                var dir = tmpDir.normalized;
                pos += dir * moveDistance;
            }
            itemData.itemObj.transform.position = pos;
            
            // DYBattleData.shareData().monsterPosMap[itemData.itemSerialId] = pos;
        }
    }
}