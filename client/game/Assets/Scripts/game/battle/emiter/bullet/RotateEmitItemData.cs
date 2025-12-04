using UnityEngine;

/// <summary>
/// 旋转子弹：围绕主角旋转，对范围内敌人造成伤害
/// </summary>
public class RotateEmitItemData : EmitItemData
{
    // 射程
    public float range;
    
    // 距离(防御塔)
    public float distance;
    
    // 旋转速度
    public float rotateSpeed;
    
    // 初始角度
    public float initialAngle;

    // 当前角度
    private float _currentAngle;
    private float _damageTimer;

    public override void createBullet()
    {
        base.createBullet();
        _currentAngle = initialAngle;
        _damageTimer = 0f;
    }

    public override void updatePos(float delay)
    {
        // _currentAngle += rotateSpeed * delay;
        // if (_currentAngle >= 360f) _currentAngle -= 360f;
        // if (_currentAngle < 0f) _currentAngle += 360f;
        //
        // Vector2 center = sourceUnit.posVec;
        // float rad = _currentAngle * Mathf.Deg2Rad;
        // Vector2 offset = new Vector2(Mathf.Cos(rad), Mathf.Sin(rad)) * distance;
        // Vector2 newPos = center + offset;
        //
        // itemPos = newPos;
        // angle = _currentAngle - 90f;
        // updateEmitItemDataPos(newPos, angle);
    }
    
    public override void checkScreenBounds()
    {
    }
}


