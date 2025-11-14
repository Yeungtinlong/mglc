using System.Collections.Generic;
using ShineEngine;
using UnityEngine;

/// <summary>
/// 旋转发射器：发射可配置数量的大刀子弹，围绕主角旋转
/// </summary>
public class RotateEmiter : BaseEmiter
{
    // 子弹数
    public int bulletNum;
    
    // 射程
    public float range;

    /// 旋转速度（度/秒）
    public float rotateSpeed;
    
    // 离防御塔的距离
    public float distance = 0.25f;
    
    public float damageRadius = 1.0f;

    public float bladeLength = 2.2f;

    public float bladeWidth = 0.6f;

    private readonly List<int> bulletSerialIds = new List<int>();
    private bool isInit;

    // 是否启动
    public bool isStart = false;

    // 下次检查怪物时间
    public float nextCheckTime;
    
    public override void update(float delay)
    {
        if (!isStart)
        {
            resetData();
            isStart = true;
        }
        
        if (isInit)
        {
            checkMonster();
            return;
        }

        var targetList = getTargetList();
        if (targetList.Count > 0)
        {
            isInit = true;
            emit();    
        }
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
        Vector2 startPos = ownerPos + new Vector2(Mathf.Cos(rad), Mathf.Sin(rad)) * distance;

        var itemData = new RotateEmitItemData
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
            range = range,
            distance = distance,
            rotateSpeed = rotateSpeed,
            initialAngle = initialAngle,
            damageInterval = 1F,
            damageRadius = damageRadius,
            bladeLength = bladeLength,
            bladeWidth = bladeWidth
        };

        bulletSerialIds.Add(itemData.itemSerialId);
        BattleManager.instance.emiterItemManager.addEmitItemData(itemData);
        itemData.maxLifeTime = int.MaxValue;
    }

    /// <summary>
    /// 检查怪物
    /// </summary>
    public void checkMonster()
    {
        if (Time.time >= nextCheckTime)
        {
            nextCheckTime = Time.time + 0.2F;
            var targetList = getTargetList();
            
            if (targetList.Count == 0)
            {
                destoryBullet();
            }
            else if (bulletSerialIds.Count == 0)
            {
                resetData();
            }
        }
    }

    public void destoryBullet()
    {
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

    /// <summary>
    /// 获取目标
    /// </summary>
    /// <returns></returns>
    public SList<BaseUnit> getTargetList()
    {
        return unit.findTarget(new BattleFindTargetParam()
        {
            findTargetType = skillObj.skillConfig.targeting,
            emiter = skillObj.emiter,
            count = 1,
        });
    }
    
    public override void resetData()
    {
        base.resetData();
        isInit = false;

        destoryBullet();
    }
}