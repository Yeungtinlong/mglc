using System.Collections.Generic;
using ShineEngine;
using UnityEngine;

public partial class BattleEmiterItemManager
{
    // 发射数据
    public Dictionary<int, EmitItemData> emitItemDict = new ();

    /// <summary>
    /// 添加发射物数据
    /// </summary>
    public void addEmitItemData(EmitItemData itemData)
    {
        if (itemData.targetUnit != null)
        {
            itemData.targetPos = itemData.targetUnit.posVec;
        }

        var bulletConfig = GBattleBulletConfig.getG(itemData.bulletId);
        itemData.bulletTime = bulletConfig.bullettime;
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
            var itemData = kv.Value;
            
            itemData.bulletTime -= delay;
            if (itemData.bulletTime > 0)
            {
                continue;
            }

            // 创建子弹
            if (!itemData.isCreateBullet)
            {
                itemData.isCreateBullet = true;
                DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                {
                    type = Battle2SceneType.createBullet,
                    serialId = itemData.itemSerialId,
                    bulletId = itemData.bulletId,
                    angle = itemData.angle,
                });
            }
            
            itemData.curLifeTime += delay;
            
            if (itemData.canDestroy)
            {
                continue;
            }
            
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
                // 0F是暂时先这么传的，具体需要改
                updateEmitItemDataPos(itemData, pos, 0F);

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
    public void handleTarget(EmitItemData itemData, float delay)
    {
        // 子弹位置
        Vector2 pos = itemData.itemPos;
        // 目标位置
        var targetPos = itemData.targetPos;
        if (itemData.targetUnit != null && !itemData.targetUnit.isDie)
        {
            targetPos = itemData.targetUnit.posVec;
        }
        if (itemData.targetUnit.shapeData != null)
        {
            if (itemData.targetUnit.shapeData.isCircle())
            {
                targetPos.y += itemData.targetUnit.shapeData.radius;    
            }
            else if (itemData.targetUnit.shapeData.isRect())
            {
                targetPos.y += itemData.targetUnit.shapeData.size.y / 2;    
            }
        }
        
        var toTarget = targetPos - pos;
        var distance = toTarget.magnitude;
        var moveDistance = itemData.speed * delay;
        
        // 计算角度（弧度转角度）
        float angle = Mathf.Atan2(toTarget.y, toTarget.x) * Mathf.Rad2Deg;
        
        if (distance <= moveDistance)
        {
            // 直接命中目标
            pos = targetPos;
            // 伤害
            createDamage(itemData);
            // 设置为可销毁
            itemData.canDestroy = true;
            
            // 子弹命中特效
            var bulletConfig = GBattleBulletConfig.getG(itemData.bulletId);
            if (bulletConfig.effectid > 0)
            {
                DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                {
                    type = Battle2SceneType.bulletHitEffect,
                    bulletId = itemData.bulletId,
                    pos = pos,
                });
            }
        }
        else
        {
            pos += toTarget.normalized * moveDistance;
        }
        updateEmitItemDataPos(itemData, pos, angle);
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
    public void updateEmitItemDataPos(EmitItemData itemData, Vector2 pos, float angle)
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
            posData.pos = pos;
            posData.angle = angle;
        }
    }

    /// <summary>
    /// 创建伤害
    /// </summary>
    /// <param name="itemData"></param>
    public void createDamage(EmitItemData itemData)
    {
        // 子弹命中特效
        var bulletConfig = GBattleBulletConfig.getG(itemData.bulletId);
        BattleManager.instance.damageManager.addDamage(new DamageItemData()
        {
            atkUnit = itemData.sourceUnit,
            defUnit = itemData.targetUnit,
            damageType = itemData.damageType,
            atkTime = bulletConfig.hitime,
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