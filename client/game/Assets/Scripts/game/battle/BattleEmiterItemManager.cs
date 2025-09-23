using System.Collections.Generic;
using ShineEngine;
using UnityEngine;

public class BattleEmiterItemManager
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
    public void updateEmitPos1(float delay)
    {
        var removeItemList = new List<EmitItemData>();
        foreach (var kv in emitItemDict)
        {
            var itemData = kv.Value;
            if (itemData.targetUnit == null)
            {
                continue;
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

                var tmpHp = itemData.targetUnit.hp;
                // 产生伤害
                var dhpResultData = BattleDamageUtils.getAttributeDPH(new DPHBattleDamageParam()
                {
                    atkPkg = itemData.sourceUnit.pkg,
                    defPkg = itemData.targetUnit.pkg,
                });

                var damageVal = -(int)dhpResultData.damageVal;
                itemData.targetUnit.changeHp(damageVal);
                
                // 被攻击
                DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                {
                    type = Battle2SceneType.beAtk,
                    serialId = itemData.targetUnit.unitSerialId,
                    curHp = itemData.targetUnit.hp,
                    val = damageVal,
                    isDie = tmpHp > 0 && itemData.targetUnit.isDie,
                });
                
                // 销毁子弹
                DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                {
                    type = Battle2SceneType.destroyBullet,
                    serialId = itemData.itemSerialId,
                });
            }
            else
            {
                var dir = tmpDir.normalized;
                pos += dir * moveDistance;
            }

            itemData.itemPos = pos;
            if (!DYBattleData.shareData().posMap.TryGetValue(itemData.itemSerialId, out var posData))
            {
                posData = new UnitPosData()
                {
                    pos = pos,
                    dir = PathPosDir.NONE
                };
                DYBattleData.shareData().posMap[itemData.itemSerialId] = posData;
            }
            else
            {
                DYBattleData.shareData().posMap[itemData.itemSerialId].pos = pos;    
            }
        }
        
        // 删除
        foreach (var itemData in removeItemList)
        {
            removeEmitItemData(itemData);
        }
    }

    public void updateEmitPos(float delay)
    {
        foreach (var kv in emitItemDict)
        {
            var itemData = kv.Value;

            // 发射物位置
            Vector2 pos = itemData.itemPos;
            pos = pos + itemData.direction * itemData.speed * delay; // 计算距离
            
            itemData.itemPos = pos;
            if (!DYBattleData.shareData().posMap.TryGetValue(itemData.itemSerialId, out var posData))
            {
                posData = new UnitPosData()
                {
                    pos = pos,
                    dir = PathPosDir.NONE
                };
                DYBattleData.shareData().posMap[itemData.itemSerialId] = posData;
            }
            else
            {
                DYBattleData.shareData().posMap[itemData.itemSerialId].pos = pos;    
            }
        }
        
        
    }
    
    /// <summary>
    /// 每帧更新
    /// </summary>
    /// <param name="delay"></param>
    public void onUpdate(float delay)
    {
        updateEmitPos(delay);

        // updateEmitPos1(delay);
    }
    
    /// <summary>
    /// 发射物销毁
    /// </summary>
    public void emitDestroy()
    {
        emitItemDict.Clear();
    }
}