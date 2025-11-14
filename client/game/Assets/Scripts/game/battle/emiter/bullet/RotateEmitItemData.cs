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
    public float damageInterval = 0.25f;
    public float damageRadius = 1.0f;
    public float bladeLength = 2.2f;
    public float bladeWidth = 0.6f;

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
        _currentAngle += rotateSpeed * delay;
        if (_currentAngle >= 360f) _currentAngle -= 360f;
        if (_currentAngle < 0f) _currentAngle += 360f;

        Vector2 center = sourceUnit.posVec;
        float rad = _currentAngle * Mathf.Deg2Rad;
        Vector2 offset = new Vector2(Mathf.Cos(rad), Mathf.Sin(rad)) * distance;
        Vector2 newPos = center + offset;

        itemPos = newPos;
        angle = _currentAngle - 90f;
        updateEmitItemDataPos(newPos, angle);

        // _damageTimer -= delay;
        // if (_damageTimer <= 0f)
        // {
        //     _damageTimer = Mathf.Max(0.05f, damageInterval);
        //     applyDamageInRange();
        // }
    }

    private void applyDamageInRange()
    {
        var unitMap = BattleManager.instance.getAllMonsterUnit();
        foreach (var kv in unitMap)
        {
            var target = kv.Value;
            if (target == null || target.isDie || !target.isEntry)
                continue;

            float distance = Vector2.Distance(target.posVec, itemPos);
            if (distance > damageRadius)
                continue;

            createDamage(target);

            var bulletConfig = GBattleBulletConfig.getG(bulletId);
            if (bulletConfig.effectid2 > 0)
            {
                DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam
                {
                    type = Battle2SceneType.bulletHitEffect,
                    bulletId = bulletId,
                    pos = itemPos,
                    serialId = target.unitSerialId
                });
            }
        }
    }

    public override void checkScreenBounds()
    {
    }
}


