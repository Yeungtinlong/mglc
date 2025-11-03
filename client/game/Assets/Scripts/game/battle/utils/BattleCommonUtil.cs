using UnityEngine;

public class BattleCommonUtil
{
    /// <summary>
    /// 计算二次贝塞尔曲线上的点
    /// </summary>
    /// <param name="t">插值参数(0-1)</param>
    /// <param name="p0">起始点</param>
    /// <param name="p1">控制点</param>
    /// <param name="p2">结束点</param>
    /// <returns>曲线上的点</returns>
    public static Vector2 CalculateBezierPoint(float t, Vector2 p0, Vector2 p1, Vector2 p2)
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
    public static Vector2 CalculateBezierTangent(float t, Vector2 p0, Vector2 p1, Vector2 p2)
    {
        // B'(t) = 2(1-t)(P1-P0) + 2t(P2-P1)
        Vector2 tangent = 2 * (1 - t) * (p1 - p0) + 2 * t * (p2 - p1);
        return tangent.normalized;
    }
}