using System.Collections.Generic;
using UnityEngine;

/// <summary>
/// 旋转发射器：发射可配置数量的大刀子弹，围绕主角旋转
/// </summary>
public class RotateEmiter : BaseEmiter
{
    // 子弹数
    public int bulletNum;
    
    /// <summary>旋转半径</summary>
    public float range = 2.5f;

    /// <summary>旋转速度（度/秒）</summary>
    public float rotateSpeed = 120f;

    /// <summary>大刀命中一次后的伤害间隔</summary>
    public float damageInterval = 0.25f;

    /// <summary>大刀命中半径</summary>
    public float damageRadius = 1.0f;

    /// <summary>大刀长度（用于可视化/碰撞计算）</summary>
    public float bladeLength = 2.2f;

    /// <summary>大刀宽度</summary>
    public float bladeWidth = 0.6f;

    private readonly List<int> bulletSerialIds = new List<int>();
    private bool isInit;

    // 是否启动
    public bool isStart = false;
    
    public override void update(float delay)
    {
        if (!isStart)
        {
            range = 2.5F;
            resetData();
            isStart = true;
        }
        
        if (isInit)
        {
            return;
        }
        isInit = true;
        
        emit();
    }

    public void emit()
    {
        for (int i = 0; i < bulletNum; i++)
        {
            emitBullet(i);
        }
    }
    
    /// <summary>
    /// 发射子弹
    /// </summary>
    /// <param name="index"></param>
    private void emitBullet(int index)
    {
        float angleStep = 360f / Mathf.Max(1, bulletNum);
        float initialAngle = angleStep * index;
        Vector2 ownerPos = unit.posVec;
        float rad = initialAngle * Mathf.Deg2Rad;
        Vector2 startPos = ownerPos + new Vector2(Mathf.Cos(rad), Mathf.Sin(rad)) * range;

        var itemData = new RotateBladeEmitItemData
        {
            itemSerialId = BattleManager.instance.getAndIncrSerialId(),
            firePos = ownerPos,
            itemPos = startPos,
            sourceUnit = unit,
            speed = 0f,
            damageType = damageType,
            bulletId = bulletId,
            isCreateBullet = false,
            atkRate = atkRate,
            bulletEffectSerialId = bulletEffectSerialId,
            rotateRadius = range,
            rotateSpeed = rotateSpeed,
            initialAngle = initialAngle,
            damageInterval = damageInterval,
            damageRadius = damageRadius,
            bladeLength = bladeLength,
            bladeWidth = bladeWidth
        };

        bulletSerialIds.Add(itemData.itemSerialId);
        BattleManager.instance.emiterItemManager.addEmitItemData(itemData);
        itemData.maxLifeTime = int.MaxValue;
    }

    public override void resetData()
    {
        base.resetData();
        isInit = false;

        // 线销毁原来子弹
        foreach (var bulletSerialId in bulletSerialIds)
        {
            var itemData = BattleManager.instance.emiterItemManager.getEmitItemData(bulletSerialId);
            if (itemData != null)
            {
                itemData.canDestroy = true;
            }
        }
        bulletSerialIds.Clear();
    }
}