using ShineEngine;
using UnityEngine;

/// <summary>
/// 鬼脸大招子弹
/// </summary>
public class GldzEmitItemData : EmitItemData
{
	// 曲线幅度配置参数
    public float curveArc = 5F;
    
    // 起始位置缓存
    private Vector2 startPosition;
    
    // 控制点
    private Vector2 controlPoint;
    
    // 总移动时间估算
    private float totalMoveTime;
    
    // 当前移动时间
    private float currentMoveTime = 0f;

    // 弧度是否向左
    public bool isArcLeft;
    
    // 是否去
    public bool isGo;
    
    public override void createBullet()
    {
        base.createBullet();
        
        // 初始化起始位置
        startPosition = itemPos;
        
        // 估算总移动时间
        float distance = Vector2.Distance(startPosition, targetPos);
        totalMoveTime = distance / speed;
        currentMoveTime = 0f;

        curveArc = distance / 3;
        var tmpArc = (int)(curveArc * 100);
        curveArc += MathUtils.randomRange2(-tmpArc, tmpArc) / 100F;
        if (isArcLeft)
        {
            curveArc = -curveArc;
        }
        
        // 计算控制点
        CalculateControlPoint();

        damageUnitMap.clear();
        isGo = true;
    }

    public override void handleTarget(float delay)
    {
        if (!isGo)
        {
            base.handleTarget(delay);
            checkDamage();
            return;
        }
        
        // 更新目标位置
        UpdateTargetPosition();
        
        Vector2 currentPos = itemPos;
        Vector2 targetPosition = targetPos;
        
        // 计算到目标的向量
        Vector2 toTarget = targetPosition - currentPos;
        float distanceToTarget = toTarget.magnitude;
        
        // 计算移动距离
        float moveDistance = speed * delay;
        
        if (distanceToTarget <= moveDistance)
        {
            // 到达目标
            currentPos = targetPosition;
            itemPos = currentPos;
            handleArriveTarget();
        }
        else
        {
            // 更新移动时间
            currentMoveTime += delay;
            float progress = Mathf.Clamp01(currentMoveTime / totalMoveTime);
            
            // 使用贝塞尔曲线计算新位置
            currentPos = BattleCommonUtil.CalculateBezierPoint(progress, startPosition, controlPoint, targetPosition);
            
            // 计算切线向量用于角度
            Vector2 tangent = BattleCommonUtil.CalculateBezierTangent(progress, startPosition, controlPoint, targetPosition);
            angle = Mathf.Atan2(tangent.y, tangent.x) * Mathf.Rad2Deg;
        }
        
        updateEmitItemDataPos(currentPos, angle);
        
        checkDamage();
    }

    /// <summary>
    /// 对沿途怪造成伤害
    /// </summary>
    public void checkDamage()
    {
        // 对经过的怪造成伤害
        var unitMap = BattleManager.instance.getAllMonsterUnit();
        foreach (var pair in unitMap)
        {
            var target = pair.Value;
            if (target == null || target.isDie || !target.isEntry || damageUnitMap.tryGetValue(target.unitSerialId, out var tmpFlag)) continue;
            
            // 自身源单位不判定
            if (sourceUnit != null && target.unitSerialId == sourceUnit.unitSerialId)
            {
                continue;
            }

            // 是否发生碰撞
            if (isCollider(target))
            {
                damageUnitMap[target.unitSerialId] = true;
                
                // 伤害
                createDamage(target);
                
                // 命中特效
                var bulletConfig = GBattleBulletConfig.getG(bulletId);
                if (bulletConfig.effectid > 0)
                {
                    DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                    {
                        type = Battle2SceneType.bulletHitEffect,
                        bulletId = bulletId,
                        pos = itemPos,
                        serialId = target.unitSerialId,
                    });
                }
            }
        }
    }
    
    /// <summary>
    /// 更新目标位置
    /// </summary>
    private void UpdateTargetPosition()
    {
        if (targetUnit != null && !targetUnit.isDie)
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
    /// 计算贝塞尔控制点
    /// </summary>
    private void CalculateControlPoint()
    {
        Vector2 startToEnd = targetPos - startPosition;
        // 将控制点位置向起点方向偏移，增大前段弧度
        Vector2 midPoint = startPosition + (targetPos - startPosition) * 0.1f;
    
        // 计算垂直向量
        Vector2 perpendicular = new Vector2(-startToEnd.y, startToEnd.x).normalized;
    
        // 根据曲线幅度设置控制点
        controlPoint = midPoint + perpendicular * curveArc;
    }

    public override void handleArriveTarget()
    {
        if (!isGo)
        {
            canDestroy = true;
            
            sourceUnit.heroData.glDzBulletCount += 1;
            if (sourceUnit.heroData.glDzBulletCount >= sourceUnit.heroData.glDzMaxBulletCount)
            {
                checkSkillCastOver();
                        
                DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                {
                    type = Battle2SceneType.destroyBulletEffect,
                    bulletEffectSerialId = bulletEffectSerialId,
                });    
            }

            return;
        }
        
        trackTargetUnit = sourceUnit;
        targetPos = sourceUnit.posVec;
        speed = GBattleBulletConfig.getG(bulletId).speed1;
        isGo = false;

        sourceUnit.heroData.glDzBulletCount = 0;
    }
    
    /// <summary>
    /// 检查技能是否施法完成
    /// </summary>
    public override void checkSkillCastOver()
    {
        if (skillObj != null && BattleSkillCastOverType.isHxBulletArrive(skillObj.skillConfig.castOverType))
        {
            skillObj.castOver();
        }
    }

    public override void checkScreenBounds()
    {
    }
}