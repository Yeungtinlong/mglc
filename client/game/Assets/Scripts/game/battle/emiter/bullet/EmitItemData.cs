using System;
using ShineEngine;
using UnityEngine;

/// <summary>
/// 发射对象数据
/// </summary>
public partial class EmitItemData
{
    // 唯一标识
    public int itemSerialId;

    // 发射位置(施法特效位置)
    public Vector2 firePos;
    
    // 发射对象位置
    public Vector2 itemPos;
    
    // 发射单位
    public BaseUnit sourceUnit;
    
    // 目标单位
    public BaseUnit targetUnit;

    // 追踪目标
    public BaseUnit trackTargetUnit;
    
    // 目标位置
    public Vector2 targetPos;

    // 是否优先使用targetPos
    public bool isUseTargetPos;
    
    // 飞行速度
    public float speed;
    
    // 飞行方向（用于扇形发射等）
    public Vector2 direction;
    
    // 形状数据
    public ObjShapeData shapeData;

    // 是否可销毁
    public bool canDestroy;

    // 子弹的最大存活时间
    public float maxLifeTime;
    // 已存活时间
    public float curLifeTime;
    
    // 伤害类型 1普攻 2被动 3大招
    public int damageType = BattleDamageType.none;

    // 子弹Id
    public int bulletId;

    // 子弹发射时间(施法时间)
    public float bulletTime;
    
    // 角度
    public float angle;

    // 是否创建了子弹
    public bool isCreateBullet;

    // 施法特效Id
    public int bulletEffectSerialId;

    // 技能对象
    public UnitSkillObj skillObj;

    // 伤害比例
    public float atkRate = 1F;

    // 穿透次数
    public int ctCount = 0;

    // 发射器索引
    public int emiterIndex;
    
    // 伤害单位
    public SMap<int, bool> damageUnitMap = new ();
    
    // 子弹飞行最大范围
    public float bulletFlyMaxRange;
    
    // 子弹飞行范围
    public float bulletFlyRange;
    
    // 第几发子弹
    public int bulletNum;

    // 子弹完成回调
    public Action overCb;
    
    // 子弹命中特效Id
    public int bulletHitEffectSerialId;

    // 单个方向子弹最大命中目标数
    public int maxDirHitNum;
    public int dirHitNum;
    
    public void onUpdate(float delay)
    {
        checkCreateBullet();
            
        curLifeTime += delay;
            
        if (canDestroy)
        {
            return;
        }
            
        updatePos(delay);
            
        // 子弹是否超过最大时间
        checkLifeTime();

        // 检测是否超过屏幕
        checkScreenBounds();

        // 检查飞行范围
        checkFlyRange();
    }
    
    public virtual void updatePos(float delay)
    {
        if (targetUnit != null)
        {
            handleTarget(delay);
        }
        else
        {
            // 当前位置
            Vector2 pos = itemPos;
            // 直线飞行
            var dir = direction;

            var distance = speed * delay;
            pos += dir * distance;
            bulletFlyRange += distance;
            
            // 根据direction算出angle 
            if (angle == 0)
            {
                angle = Mathf.Atan2(dir.y, dir.x) * Mathf.Rad2Deg;    
            }
            updateEmitItemDataPos(pos, angle);

            // 处理子弹运行方向是否发生碰撞
            handleDirection();
        }
    }

    /// <summary>
    /// 检查是否创建子弹
    /// </summary>
    public virtual void checkCreateBullet()
    {
        // 创建子弹
        if (!isCreateBullet)
        {
            isCreateBullet = true;
            createBullet();
        }
    }

    /// <summary>
    /// 创建子弹
    /// </summary>
    public virtual void createBullet()
    {
        DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
        {
            type = Battle2SceneType.createBullet,
            serialId = itemSerialId,
            bulletId = bulletId,
            angle = angle,
            bulletEffectSerialId = bulletEffectSerialId,
        });
    }
    
    /// <summary>
    /// 处理有目标的子弹
    /// </summary>
    /// <param name="delay"></param>
    public virtual void handleTarget(float delay)
    {
        // 子弹位置
        Vector2 pos = itemPos;
        // 目标位置
        var targetPos = this.targetPos;
        if (trackTargetUnit != null && !trackTargetUnit.isDie && !isUseTargetPos)
        {
            if (trackTargetUnit.monsterData != null && !trackTargetUnit.monsterData.isEat)
            {
                targetPos = trackTargetUnit.posVec;
                this.targetPos = targetPos;
            }
        }
        if (targetUnit.shapeData != null)
        {
            if (targetUnit.shapeData.isCircle())
            {
                targetPos.y += targetUnit.shapeData.radius;    
            }
            else if (targetUnit.shapeData.isRect())
            {
                targetPos.y += targetUnit.shapeData.size.y / 2;  
            }
        }
        
        var toTarget = targetPos - pos;
        var distance = toTarget.magnitude;
        var moveDistance = speed * delay;
        
        // 计算角度（弧度转角度）
        float angle = Mathf.Atan2(toTarget.y, toTarget.x) * Mathf.Rad2Deg;
        
        if (distance <= moveDistance)
        {
            handleArriveTarget();

            if (ctCount > 0)
            {
                // 子弹延当前继续飞行
                targetUnit = null;
                direction = (targetPos - pos).normalized;
                this.angle = 0;
            }
            
            pos = targetPos;
            itemPos = pos;
        }
        else
        {
            pos += toTarget.normalized * moveDistance;
        }
        updateEmitItemDataPos(pos, angle);
    }
    
    /// <summary>
    /// 处理子弹达到目标
    /// </summary>
    public virtual void handleArriveTarget()
    {
        // 伤害
        createDamage();
        
        // 设置为可销毁
        if (ctCount > 0)
        {
            ctCount -= 1;
            canDestroy = ctCount <= 0;
        }
        else
        {
            canDestroy = true;    
        }

        // 子弹命中特效
        var bulletConfig = GBattleBulletConfig.getG(bulletId);
        if (bulletConfig.effectid2 > 0)
        {
            DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
            {
                type = Battle2SceneType.bulletHitEffect,
                bulletId = bulletId,
                pos = itemPos,
            });
        }
        
        checkSkillCastOver();
    }

    /// <summary>
    /// 处理方向子弹达到目标
    /// </summary>
    /// <param name="target"></param>
    public virtual void handleDirectionArriveTarget(BaseUnit target)
    {
        // 伤害
        createDamage(target);
                
        // 设置为可销毁
        if (ctCount > 0)
        {
            ctCount -= 1;
            canDestroy = ctCount <= 0;
        }
        else
        {
            canDestroy = true;    
        }
                
        // 命中特效
        playHitEffectWithTarget(target);
    }
    
    /// <summary>
    /// 检查技能是否施法完成
    /// </summary>
    public virtual void checkSkillCastOver()
    {
        if (skillObj != null && BattleSkillCastOverType.isBulletArrive(skillObj.skillConfig.castOverType))
        {
            skillObj.castOver();
        }
    }
    
    /// <summary>
    /// 处理带方向的
    /// </summary>
    /// <param name="itemData"></param>
    public void handleDirection()
    {
        // 遍历怪物单位
        var unitMap = BattleManager.instance.getAllMonsterUnit();
        foreach (var pair in unitMap)
        {
            var target = pair.Value;
            if (target == null || target.isDie || !target.isEntry) continue;
            
            // 自身源单位不判定
            if (sourceUnit != null && target.unitSerialId == sourceUnit.unitSerialId || 
                damageUnitMap.tryGetValue(target.unitSerialId, out var tmpFlag))
            {
                continue;
            }

            // 是否发生碰撞
            if (isCollider(target))
            {
                if (maxDirHitNum == 0 || dirHitNum < maxDirHitNum)
                {
                    handleDirectionArriveTarget(target);
                    dirHitNum += 1;
                }
            }
        }
    }
    
    /// <summary>
    /// 创建伤害
    /// </summary>
    /// <param name="itemData"></param>
    public void createDamage()
    {
        createDamage(targetUnit);
    }
    
    /// <summary>
    /// 创建伤害
    /// </summary>
    /// <param name="itemData"></param>
    public void createDamage(BaseUnit targetUnit)
    {
        // 子弹命中特效
        var bulletConfig = GBattleBulletConfig.getG(bulletId);
        BattleManager.instance.damageManager.addDamage(new DamageItemData()
        {
            atkUnit = sourceUnit,
            defUnit = targetUnit,
            damageType = damageType,
            atkTime = bulletConfig.hitime,
            atkRate = atkRate,
        });
        damageUnitMap[targetUnit.unitSerialId] = true;
    }
    
    /// <summary>
    /// 更新发射物位置
    /// </summary>
    /// <param name="pos"></param>
    public void updateEmitItemDataPos(Vector2 pos, float angle)
    {
        itemPos = pos;
        if (!DYBattleData.shareData().posMap.TryGetValue(itemSerialId, out var posData))
        {
            posData = new UnitPosData()
            {
                pos = pos,
                dir = PathPosDir.NONE
            };
            DYBattleData.shareData().posMap[itemSerialId] = posData;
        }
        else
        {
            posData.pos = pos;
            posData.angle = angle;
        }
    }
    
    /// <summary>
    /// 更新目标位置
    /// </summary>
    public void UpdateTargetPosition()
    {
        if (targetUnit != null && !targetUnit.isDie && targetUnit.monsterData != null && !targetUnit.monsterData.isEat)
        {
            targetPos = targetUnit.posVec;
            
            // 考虑目标形状偏移
            if (targetUnit.shapeData != null)
            {
                if (targetUnit.shapeData.isCircle())
                {
                    targetPos.y += targetUnit.shapeData.radius;
                }
                else if (targetUnit.shapeData.isRect())
                {
                    targetPos.y += targetUnit.shapeData.size.y / 2;
                }
            }
        }
    }
    
    /// <summary>
    /// 检测是否超过最大时间
    /// </summary>
    /// <param name="itemData"></param>
    public void checkLifeTime()
    {
        if (curLifeTime > maxLifeTime)
        {
            canDestroy = true;
        }
    }
    
    /// <summary>
    /// 检测是否超出屏幕
    /// </summary>
    /// <param name="itemData"></param>
    public virtual void checkScreenBounds()
    {
        if (canDestroy)
        {
            return;
        }
        float screenLeft = BattleManager.instance.screenLeft;
        float screenRight = BattleManager.instance.screenRight;
        float screenTop = BattleManager.instance.screenTop;
        float screenBottom = BattleManager.instance.screenBottom;
        
        Vector2 bulletPos = itemPos;
        if (bulletPos.x < screenLeft || bulletPos.x > screenRight || 
            bulletPos.y < screenBottom || bulletPos.y > screenTop)
        {
            canDestroy = true;
        }
    }

    /// <summary>
    /// 检查子弹飞行范围
    /// </summary>
    public virtual void checkFlyRange()
    {
        if (canDestroy)
        {
            return;
        }
        
        if (bulletFlyMaxRange > 0)
        {
            canDestroy = bulletFlyRange >= bulletFlyMaxRange;
        }
    }

    /// <summary>
    /// 播放命中特效
    /// </summary>
    public virtual void playHitEffect()
    {
       // 子弹命中特效
        var bulletConfig = GBattleBulletConfig.getG(bulletId);
        if (bulletConfig.effectid2 > 0)
        {
            bulletHitEffectSerialId = BattleManager.instance.getAndIncrSerialId();
            DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
            {
                type = Battle2SceneType.bulletHitEffect,
                bulletId = bulletId,
                pos = itemPos,
            });
        }
    }

    /// <summary>
    /// 带目标的命中特效
    /// </summary>
    /// <param name="target"></param>
    public virtual void playHitEffectWithTarget(BaseUnit target)
    {
        // 命中特效
        var bulletConfig = GBattleBulletConfig.getG(bulletId);
        if (bulletConfig.effectid2 > 0)
        {
            bulletHitEffectSerialId = BattleManager.instance.getAndIncrSerialId();
            DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
            {
                type = Battle2SceneType.bulletHitEffect,
                bulletId = bulletId,
                pos = target.posVec,
                serialId = target.unitSerialId,
                bulletHitEffectSerialId = bulletHitEffectSerialId,
            });
        }
    }
    
    /// <summary>
    /// 是否笔仙(思密达修士)子弹
    /// </summary>
    /// <returns></returns>
    public bool isTurretBxBullet()
    {
        return bulletId == BulletIdType.bullet2403;
    }
    
    public virtual void destory()
    {
        // 销毁子弹
        DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
        {
            type = Battle2SceneType.destroyBullet,
            serialId = itemSerialId,
        });
    }
}