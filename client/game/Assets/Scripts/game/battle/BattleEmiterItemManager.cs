using System.Collections.Generic;
using ShineEngine;
using UnityEngine;

public partial class BattleEmiterItemManager
{
    // 发射数据
    public Dictionary<int, EmitItemData> emitItemDict = new Dictionary<int, EmitItemData>();

    /// <summary>
    /// 添加发射物数据
    /// </summary>
    public void addEmitItemData(EmitItemData itemData)
    {
        if (itemData.targetUnit != null)
        {
            itemData.targetPos = itemData.targetUnit.posVec;
        }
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

    /// <summary>
    /// 帧更新子弹位置
    /// </summary>
    /// <param name="delay"></param>
    public void updateEmitPos(float delay)
    {
        foreach (var kv in emitItemDict)
        {
            var itemData = kv.Value;
            if (itemData.targetUnit != null)
            {
                handleTarget(itemData, delay);
            }
            else
            {
                // 当前位置
                Vector2 pos = itemData.itemPos;
                // 直线飞行
                var dir = itemData.direction;
                pos += dir * (itemData.speed * delay);
                updateEmitItemDataPos(itemData, pos);

                // 处理子弹运行方向是否发生碰撞
                handleDirection(itemData);
            }
        }
        
        // 是否有可销毁的子弹
        var removeList = new SList<EmitItemData>();
        foreach (var kv in emitItemDict)
        {
            var itemData = kv.Value;
            if (itemData.canDestroy)
            {
                // 销毁子弹
                DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                {
                    type = Battle2SceneType.destroyBullet,
                    serialId = itemData.itemSerialId,
                });
                removeList.Add(itemData);
            }
        }
        foreach (var tmpData in removeList)
        {
            removeEmitItemData(tmpData);
        }
    }
    
    /// <summary>
    /// 每帧更新
    /// </summary>
    /// <param name="delay"></param>
    public void onUpdate(float delay)
    {
        updateEmitPos(delay);
    }

    /// <summary>
    /// 处理有目标的子弹
    /// </summary>
    /// <param name="itemData"></param>
    /// <param name="delay"></param>
    /// <param name="pos"></param>
    /// <param name="removeItemList"></param>
    public void handleTarget(EmitItemData itemData, float delay)
    {
        // 子弹位置
        Vector2 pos = itemData.itemPos;
        // 目标位置
        var targetPos = itemData.targetPos;
        var toTarget = targetPos - pos;
        var distance = toTarget.magnitude;
        var moveDistance = itemData.speed * delay;
        if (distance <= moveDistance)
        {
            // 直接命中目标
            pos = targetPos;
            // 伤害
            createDamage(itemData);
            // 设置为可销毁
            itemData.canDestroy = true;
        }
        else
        {
            pos += toTarget.normalized * moveDistance;
        }
        updateEmitItemDataPos(itemData, pos);
    }

    /// <summary>
    /// 处理带方向的
    /// </summary>
    /// <param name="itemData"></param>
    public void handleDirection(EmitItemData itemData)
    {
        // 遍历怪物单位
        var unitMap = BattleManager.instance.getAllMonsterUnit();
        foreach (var pair in unitMap)
        {
            var target = pair.Value;
            if (target == null || target.isDie) continue;
            
            // 自身源单位不判定
            if (itemData.sourceUnit != null && target.unitSerialId == itemData.sourceUnit.unitSerialId)
            {
                continue;
            }

            // 是否发生碰撞
            if (isCollider(itemData, target))
            {
                itemData.targetUnit = target;
                // 伤害
                createDamage(itemData);
                // 设置为可销毁
                itemData.canDestroy = true;
            }
        }
    }
    
    /// <summary>
    /// 更新发射物位置
    /// </summary>
    /// <param name="itemData"></param>
    /// <param name="pos"></param>
    public void updateEmitItemDataPos(EmitItemData itemData, Vector2 pos)
    {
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

    /// <summary>
    /// 创建伤害
    /// </summary>
    /// <param name="itemData"></param>
    public void createDamage(EmitItemData itemData)
    {
        var tmpHp = itemData.targetUnit.hp;
        var dhpResultData = BattleDamageUtils.getAttributeDPH(new DPHBattleDamageParam()
        {
            atkPkg = itemData.sourceUnit.pkg,
            defPkg = itemData.targetUnit.pkg,
        });
        var damageVal = -(int)dhpResultData.damageVal;
        itemData.targetUnit.changeHp(damageVal);
        DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
        {
            type = Battle2SceneType.beAtk,
            serialId = itemData.targetUnit.unitSerialId,
            curHp = itemData.targetUnit.hp,
            val = damageVal,
            isDie = tmpHp > 0 && itemData.targetUnit.isDie,
        });
    }
    
    /// <summary>
    /// 发射物销毁
    /// </summary>
    public void emitDestroy()
    {
        emitItemDict.Clear();
    }
}