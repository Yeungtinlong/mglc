using ShineEngine;
using UnityEngine;

/// <summary>
/// 炮台高射炮子弹：正弦曲线轨迹
/// itemPos是起始位置，targetPos是变化的结束位置
/// </summary>
public class TurretGxnEmitItemData : EmitItemData
{
    // 正弦波振幅（垂直偏移量）
    public float amplitude = 0.3f;
    
    // 正弦波频率（波数）
    public float frequency = 2.0f;
    
    // 起始位置（发射时的位置）
    private Vector2 startPos;
    
    // 飞行时间累计
    private float flightTime;

    public override void createBullet()
    {
        base.createBullet();
        
        startPos = itemPos;
        flightTime = 0f;
        amplitude = Random.Range(0.1F, 0.35F);
    }

    /// <summary>
    /// 更新位置
    /// </summary>
    /// <param name="delay"></param>
    public override void updatePos(float delay)
    {
        // 更新目标位置（如果目标移动了）
        Vector2 currentTargetPos = targetPos;
        if (trackTargetUnit != null && !trackTargetUnit.isDie && !isUseTargetPos)
        {
            currentTargetPos = trackTargetUnit.posVec;
            // 考虑目标形状偏移
            if (trackTargetUnit.shapeData != null)
            {
                if (trackTargetUnit.shapeData.isCircle())
                {
                    currentTargetPos.y += trackTargetUnit.shapeData.radius;
                }
                else if (trackTargetUnit.shapeData.isRect())
                {
                    currentTargetPos.y += trackTargetUnit.shapeData.size.y / 2;
                }
            }
        }

        // 计算从起始位置到目标位置的直线方向
        Vector2 toTarget = currentTargetPos - startPos;
        float totalDistance = toTarget.magnitude;
        
        if (totalDistance < 0.05f)
        {
            // 起始和目标位置相同，直接到达
            handleArriveTarget();
            itemPos = currentTargetPos;
            updateEmitItemDataPos(currentTargetPos, angle);
            return;
        }

        // 计算直线方向的单位向量
        Vector2 straightDir = toTarget.normalized;
        
        // 计算垂直于直线方向的向量（用于正弦波偏移）
        Vector2 perpendicularDir = new Vector2(-straightDir.y, straightDir.x);
        
        // 增加飞行时间
        flightTime += delay;
        
        // 计算沿直线方向移动的距离
        float moveDistance = speed * delay;
        
        // 计算当前位置沿直线方向的进度（0到1）
        float currentStraightDistance = Mathf.Min(
            Vector2.Dot(itemPos - startPos, straightDir),
            totalDistance
        );
        currentStraightDistance += moveDistance;
        float progress = currentStraightDistance / totalDistance;
        
        // 计算沿直线的位置
        Vector2 straightPos = startPos + straightDir * currentStraightDistance;
        
        // 计算正弦波偏移（基于飞行时间）
        float sineValue = Mathf.Sin(flightTime * frequency * Mathf.PI * 2f);
        Vector2 offset = perpendicularDir * (sineValue * amplitude);
        
        // 最终位置 = 直线位置 + 正弦波偏移
        Vector2 finalPos = straightPos + offset;
        
        // 检查是否到达目标
        float distanceToTarget = (currentTargetPos - finalPos).magnitude;
        if (progress >= 1.0f || distanceToTarget <= moveDistance)
        {
            handleArriveTarget();
            finalPos = currentTargetPos;
        }
        
        // 计算角度（基于移动方向）
        Vector2 prevPos = itemPos;
        Vector2 moveDir = (finalPos - prevPos).normalized;
        if (moveDir.magnitude > 0.001f)
        {
            angle = Mathf.Atan2(moveDir.y, moveDir.x) * Mathf.Rad2Deg;
        }
        
        // 更新位置
        itemPos = finalPos;
        updateEmitItemDataPos(finalPos, angle);
    }

    public override void handleArriveTarget()
    {
        // 如果有定身效果，则加个眩晕buff
        if (sourceUnit.heroData.dsVal > 0)
        {
            targetUnit.setDizzinessTime(sourceUnit.heroData.dsVal);
        }
        
        // 伤害
        createDamage();
        
        // 设置为可销毁
        if (ctCount > 0)
        {
            ctCount -= 1;
            canDestroy = true;
            
            var targetList = sourceUnit.findTarget(new BattleFindTargetParam()
            {
                findTargetType = BattleFindTargetType.random,
                emiter = sourceUnit.skillObjList[0].emiter,
                count = 1,
                isMaxRange = true,
            });
            if (targetList.Count == 0)
            {
                return;
            }

            TimeDriver.instance.setTimeOut(() =>
            {
                var tmpTargetUnit = targetList[0];
                BattleManager.instance.emiterItemManager.emitItemData(new BattleEmitItemDataCreateParam()
                {
                    firePos = firePos,
                    bulletPos = targetUnit.posVec,
                    unit = sourceUnit,
                    targetUnit = tmpTargetUnit,
                    bulletId = bulletId,
                    moveSpeed = speed,
                    damageType = damageType,
                    skillObj = skillObj,
                    atkRate = skillObj.skillConfig.physics1,
                    bulletEffectSerialId = bulletEffectSerialId,
                    isArcLeft = false,
                    emiterIndex = 0,
                    ctCount = ctCount,
                    isCt = true,
                });
            }, 1);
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
}