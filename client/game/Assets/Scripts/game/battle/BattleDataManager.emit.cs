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
        var removeItemList = new List<EmitItemData>();
        foreach (var kv in emitItemDict)
        {
            var itemData = kv.Value;
            if (itemData.targetUnit == null || itemData.targetUnit.isDie)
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
            
            var tmpDir = targetPos - pos;
            var distance = tmpDir.magnitude; // 计算距离
            float moveDistance = itemData.speed * Time.deltaTime;
            if (distance <= moveDistance)
            {
                if (BattleManager.instance.isShowLog)
                {
                    Ctrl.log("销毁发射物, 到达攻击目标");    
                }
                
                pos = targetPos;
                removeItemList.Add(itemData);

                // 产生伤害
                var dhpResultData = BattleDamageUtils.getAttributeDPH(new DPHBattleDamageParam()
                {
                    atkPkg = itemData.sourceUnit.pkg,
                    defPkg = itemData.targetUnit.pkg,
                });

                var damageVal = -(int)dhpResultData.damageVal;
                itemData.targetUnit.changeHp(damageVal);
                BattleManager.instance.battleSceneEventAction?.Invoke(new BattleSceneEventParam()
                {
                    eventType = BattleSceneEventType.hpChange,
                    serialId = itemData.targetUnit.unitSerialId,
                    curHp = itemData.targetUnit.hp,
                    val = damageVal,
                });
                
                // 销毁子弹
                BattleManager.instance.battleSceneEventAction?.Invoke(new BattleSceneEventParam()
                {
                    eventType = BattleSceneEventType.destroyBullet,
                    serialId = itemData.itemSerialId,
                });
            }
            else
            {
                var dir = tmpDir.normalized;
                pos += dir * moveDistance;
            }

            itemData.itemPos = pos;
            BattleManager.instance.battleDataManager.posMap[itemData.itemSerialId] = pos;
        }
        
        // 删除
        foreach (var itemData in removeItemList)
        {
            removeEmitItemData(itemData);
        }
    }

    /// <summary>
    /// 发射物销毁
    /// </summary>
    public void emitDestroy()
    {
        emitItemDict.Clear();
    }
}