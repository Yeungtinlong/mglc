using ShineEngine;
using UnityEngine;

/// <summary>
/// 聂小倩大招子弹
/// </summary>
public class NxqdzEmitItemData : EmitItemData
{
	// 曲线幅度配置参数
    public float curveArc = 5f;
    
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
    }

    public override void handleTarget(float delay)
    {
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
            currentPos = CalculateBezierPoint(progress, startPosition, controlPoint, targetPosition);
            
            // 计算切线向量用于角度
            Vector2 tangent = CalculateBezierTangent(progress, startPosition, controlPoint, targetPosition);
            angle = Mathf.Atan2(tangent.y, tangent.x) * Mathf.Rad2Deg;
        }
        
        updateEmitItemDataPos(currentPos, angle);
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

    /// <summary>
    /// 计算二次贝塞尔曲线上的点
    /// </summary>
    /// <param name="t">插值参数(0-1)</param>
    /// <param name="p0">起始点</param>
    /// <param name="p1">控制点</param>
    /// <param name="p2">结束点</param>
    /// <returns>曲线上的点</returns>
    private Vector2 CalculateBezierPoint(float t, Vector2 p0, Vector2 p1, Vector2 p2)
    {
        float u = 1 - t;
        float tt = t * t;
        float uu = u * u;
        
        Vector2 p = uu * p0;           // (1-t)² * P0
        p += 2 * u * t * p1;           // 2 * (1-t) * t * P1
        p += tt * p2;                  // t² * P2
        
        return p;
    }

    /// <summary>
    /// 计算二次贝塞尔曲线的切线向量
    /// </summary>
    /// <param name="t">插值参数(0-1)</param>
    /// <param name="p0">起始点</param>
    /// <param name="p1">控制点</param>
    /// <param name="p2">结束点</param>
    /// <returns>切线向量</returns>
    private Vector2 CalculateBezierTangent(float t, Vector2 p0, Vector2 p1, Vector2 p2)
    {
        // B'(t) = 2(1-t)(P1-P0) + 2t(P2-P1)
        Vector2 tangent = 2 * (1 - t) * (p1 - p0) + 2 * t * (p2 - p1);
        return tangent.normalized;
    }
}