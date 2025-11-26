using UnityEngine;

/// <summary>
/// 头颅再生子弹：以 itemPos 为起点、目标单位坐标为终点的抛物线/弧形轨迹
/// </summary>
public class TurretBxTlzsEmitItemData : EmitItemData
{
    // 起点缓存
    private Vector2 startPos;
    // 控制点
    private Vector2 controlPoint;
    // 预计飞行总时长
    private float totalMoveTime;
    // 累计飞行时间
    private float currentMoveTime;
    // 弧形高度比例（越大越弯）
    public float arcHeightFactor = 2f;
    // 保底飞行时间，避免被极短距离导致的除零
    private const float minMoveTime = 0.1f;

    public override void createBullet()
    {
        base.createBullet();
        resetCurveData();
    }

    /// <summary>
    /// 构建二次贝塞尔需要的数据
    /// </summary>
    private void resetCurveData()
    {
        startPos = itemPos;
        UpdateTargetPosition();

        var endPos = targetPos;
        var distance = Mathf.Max(Vector2.Distance(startPos, endPos), 0.01f);

        totalMoveTime = Mathf.Max(distance / Mathf.Max(speed, 0.01f), minMoveTime);
        currentMoveTime = 0f;

        controlPoint = CalculateControlPoint(startPos, endPos, distance);
    }

    public override void handleTarget(float delay)
    {
        if (targetUnit == null || targetUnit.isDie)
        {
            base.handleTarget(delay);
            return;
        }

        // 终点实时跟随目标当前位置
        UpdateTargetPosition();
        
        var endPos = targetPos;
        currentMoveTime += delay;

        var progress = Mathf.Clamp01(currentMoveTime / totalMoveTime);
        var nextPos = CalculateBezierPoint(progress, startPos, controlPoint, endPos);
        angle = 0;
        
        updateEmitItemDataPos(nextPos, angle);

        if (progress >= 1f)
        {
            handleArriveTarget();
        }
    }

    private Vector2 CalculateControlPoint(Vector2 start, Vector2 end, float distance)
    {
        var mid = (start + end) * 0.5f;
        var dir = (end - start).normalized;
        var perpendicular = new Vector2(-dir.y, dir.x);

        // 确保抬升方向为屏幕上方
        if (perpendicular.y < 0)
        {
            perpendicular = -perpendicular;
        }

        var arcHeight = distance * arcHeightFactor;
        return mid + perpendicular * arcHeight;
    }

    private Vector2 CalculateBezierPoint(float t, Vector2 p0, Vector2 p1, Vector2 p2)
    {
        var u = 1 - t;
        var tt = t * t;
        var uu = u * u;
        return uu * p0 + 2 * u * t * p1 + tt * p2;
    }

    private Vector2 CalculateBezierTangent(float t, Vector2 p0, Vector2 p1, Vector2 p2)
    {
        // B'(t) = 2(1-t)(P1-P0) + 2t(P2-P1)
        var tangent = 2 * (1 - t) * (p1 - p0) + 2 * t * (p2 - p1);
        return tangent.sqrMagnitude > 0 ? tangent.normalized : Vector2.right;
    }
}