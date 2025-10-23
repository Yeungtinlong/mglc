using ShineEngine;
using UnityEngine;

public class SingleEmiter : BaseEmiter
{
    // 发射数量
    public int num;

    // 已发射数量
    public int curNum;
    
    public override void update(float delay)
    {
        if (curNum >= num)
        {
            return;
        }
        
        nextFireTime -= delay;
        if (nextFireTime <= 0)
        {
            curNum += 1;
            nextFireTime = fireRate;
            emit();    
        }
    }
    
    public override void emit()
    {
        if (unit == null)
        {
            Ctrl.log("发射器未设置所属对象");
            return;
        }

        if (targetUnitList.Count == 0)
        {
            Ctrl.log("发射器未找到目标对象");
            return;
        }
        
        var targetUnit = targetUnitList[0];
        if (targetUnit == null)
        {
            Ctrl.log("发射器未找到目标对象");
            return;
        }

        var startPos = firePos;
        var itemData = new EmitItemData()
        {
            itemSerialId = BattleManager.instance.getAndIncrSerialId(),
            itemPos = startPos,
            sourceUnit = unit,
            targetUnit = targetUnit,
            speed = moveSpeed,
            damageType = damageType,
            bulletId = bulletId,
        };
        BattleManager.instance.emiterItemManager.addEmitItemData(itemData);
        
        var targetPos = targetUnit.posVec;
        
        // 计算方向向量
        var direction = targetPos - startPos;
        // 计算角度（弧度转角度）
        float angle = Mathf.Atan2(direction.y, direction.x) * Mathf.Rad2Deg;

        var bulletConfig = GBattleBulletConfig.getG(bulletId);
        
        // 子弹发射特效
        if (bulletConfig.effectid > 0)
        {
            DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
            {
                type = Battle2SceneType.fireBulletEffect,
                bulletId = bulletId,
                pos = startPos,
            });
        }
        
        // 创建子弹
        DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
        {
            type = Battle2SceneType.createBullet,
            serialId = itemData.itemSerialId,
            bulletId = bulletId,
            angle = angle,
        });
    }

    /// <summary>
    /// 重置数据
    /// </summary>
    public override void resetData()
    {
        nextFireTime = 0f;
        curNum = 0;
    }
}