using UnityEngine;

/// <summary>
/// 发射对象数据
/// </summary>
public class EmitItemData
{
    // 唯一标识
    public int itemSerialId;
    
    // 发射对象
    public GameObject itemObj;

    // 发射对象位置
    public Vector2 itemPos;
    
    // 目标数据
    public BaseUnit targetUnit;
    
    // 目标位置(目标死亡后, 发射物依然往目标位置移动)
    public Vector2 targetPos;

    // 飞行速度
    public float speed;
}