using UnityEngine;

/// <summary>
/// 发射对象数据
/// </summary>
public class EmitItemData
{
    // 唯一标识
    public int itemSerialId;

    // 发射对象位置
    public Vector2 itemPos;
    
    // 目标数据
    public BaseUnit targetUnit;

    // 飞行速度
    public float speed;
    
    // 发射物预制体
    public GameObject prefab;
}