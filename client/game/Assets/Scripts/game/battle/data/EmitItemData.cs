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
    
    // 发射单位
    public BaseUnit sourceUnit;
    
    // 目标单位
    public BaseUnit targetUnit;

    // 目标位置
    public Vector2 targetPos;
    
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
}