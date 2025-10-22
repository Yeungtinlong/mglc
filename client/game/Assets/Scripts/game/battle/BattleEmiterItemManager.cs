using System;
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
        itemData.maxLifeTime = ConstantUtils.bulletMaxTime;
        itemData.curLifeTime = 0;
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
    /// 帧更新子弹位置
    /// </summary>
    /// <param name="delay"></param>
    public void updateEmitPos(float delay)
    {
        foreach (var kv in emitItemDict)
        {
            kv.Value.curLifeTime += delay;
            
            if (kv.Value.canDestroy)
            {
                continue;
            }
            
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
            
            // 子弹是否超过最大时间
            checkLifeTime(kv.Value);

            // 检测是否超过屏幕
            checkScreenBounds(kv.Value);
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
    /// 检测是否超过最大时间
    /// </summary>
    /// <param name="itemData"></param>
    public void checkLifeTime(EmitItemData itemData)
    {
        if (itemData.curLifeTime > itemData.maxLifeTime)
        {
            itemData.canDestroy = true;
        }
    }

    /// <summary>
    /// 检测是否超出屏幕
    /// </summary>
    /// <param name="itemData"></param>
    public void checkScreenBounds(EmitItemData itemData)
    {
        float screenLeft = BattleManager.instance.screenLeft;
        float screenRight = BattleManager.instance.screenRight;
        float screenTop = BattleManager.instance.screenTop;
        float screenBottom = BattleManager.instance.screenBottom;
        
        Vector2 bulletPos = itemData.itemPos;
        if (bulletPos.x < screenLeft || bulletPos.x > screenRight || 
            bulletPos.y < screenBottom || bulletPos.y > screenTop)
        {
            itemData.canDestroy = true;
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
            if (target == null || target.isDie || !target.isEntry) continue;
            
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
        var isDie = tmpHp > 0 && itemData.targetUnit.isDie;
        DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
        {
            type = Battle2SceneType.beAtk,
            serialId = itemData.targetUnit.unitSerialId,
            curHp = itemData.targetUnit.hp,
            val = damageVal,
            isDie = isDie,
        });
        
        // 伤害来自英雄
        if (itemData.sourceUnit.isHero)
        {
            // 普攻伤害
            if (BattleDamageType.isPg(itemData.damageType))
            {
                var rageVal = (int)(Math.Abs(damageVal) / itemData.sourceUnit.heroData.baseAtkVal * GConstant.Rage);
                if (rageVal > 0)
                {
                    itemData.sourceUnit.heroData.addRageVal(rageVal);
                    
                    DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                    {
                        type = Battle2SceneType.refreshHeroSkill,
                        id = itemData.sourceUnit.unitId,
                        intVal = itemData.sourceUnit.heroData.rageVal,
                    });
                }
            }
        }
        
        // 死亡
        if (isDie)
        {
            handleDie(itemData);
        }

        // 伤害统计
        var tmpDamageVal = MathF.Abs(damageVal);
        if (tmpDamageVal > 0)
        {
            updateDamageStat(itemData.sourceUnit, tmpDamageVal);
        }
    }

    /// <summary>
    /// 死亡
    /// </summary>
    /// <param name="itemData"></param>
    public void handleDie(EmitItemData itemData)
    {
        itemData.targetUnit.isEntry = false;
        itemData.targetUnit.canDestroy = true;

        if (itemData.targetUnit.isMonster)
        {
            DYBattleData.shareData().monsterNum -= 1;
            if (DYBattleData.shareData().monsterNum < 0)
            {
                DYBattleData.shareData().monsterNum = 0;
            }
            
            DYBattleData.shareData().killMonsterNum += 1;
            
            // 刷新经验
            BattleDataUtil.updateBattleExpData(itemData.targetUnit.exp);
            DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
            {
                type = Battle2SceneType.refreshExp,
            });
                
            // 刷新怪物数量
            DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
            {
                type = Battle2SceneType.refreshMonsterNum,
            });

            // 灵魂球
            if (itemData.targetUnit.soulNum > 0)
            {
                DYBattleData.shareData().soulBallNum += itemData.targetUnit.soulNum;
                DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                {
                    type = Battle2SceneType.refreshRes,
                });
            }
        }
    }
    
    /// <summary>
    /// 伤害统计
    /// </summary>
    /// <param name="sourceUnit"></param>
    /// <param name="damageVal"></param>
    public void updateDamageStat(BaseUnit sourceUnit, float damageVal)
    {
        if (sourceUnit == null || sourceUnit.damageNpcId == 0 ||
            (sourceUnit.npcType != NPCType.hero && sourceUnit.npcType != NPCType.turret))
        {
            return;
        }

        var npcId = sourceUnit.damageNpcId;
        if (!DYBattleData.shareData().statMap.tryGetValue(npcId, out var statItem))
        {
            statItem = new BattleDamageStatItem()
            {
                npcId = npcId,
                val = 0
            };
        }
        statItem.val += damageVal;
        DYBattleData.shareData().statMap[npcId] = statItem;
    }
    
    /// <summary>
    /// 发射物销毁
    /// </summary>
    public void emitDestroy()
    {
        emitItemDict.Clear();
    }
}