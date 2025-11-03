using UnityEngine;
/// <summary>
/// 形状UI
/// </summary>
public class ShapeUI : MonoBehaviour
{
    // 形状
    [Tooltip("形状")]
    [SerializeField]
    public ColliderShapeType shapeType;

    // 半径
    [Tooltip("圆半径")]
    public float radius;

    // 宽高
    [Tooltip("长方形宽")]
    public float width;
    
    [Tooltip("长方形高")]
    public float height;

    public bool isRect()
    {
        return shapeType == ColliderShapeType.RECT;
    }
    
    public bool isCircle()
    {
        return shapeType == ColliderShapeType.CIRCLE;
    }
}